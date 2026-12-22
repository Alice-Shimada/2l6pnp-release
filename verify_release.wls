#!/usr/bin/env wolframscript
(* Standalone verification script for 2l6pnp-release.
   Run from the repository root: wolframscript -file verify_release.wls *)

$HistoryLength = 0;
repoRoot = DirectoryName[$InputFileName];
If[repoRoot === "", repoRoot = Directory[]];
SetDirectory[repoRoot];

failures = 0;
check[label_String, cond_] := If[TrueQ[cond],
  Print["[PASS] ", label],
  Print["[FAIL] ", label]; failures++
];

loadFile[relPath_String] := If[StringEndsQ[relPath, ".m.gz"],
  Import[relPath, "Package"],
  Get[relPath]
];

(* ========================================================= *)
(* 1. Kinematics checks                                      *)
(* ========================================================= *)
Print["=== 1. Kinematics ==="];
twData = loadFile["kinematics/twistor_Z.m"];
paData = loadFile["kinematics/PA_point.m"];
check["kinematics/twistor_Z.m FreeQ Association", FreeQ[twData, _Association]];
check["kinematics/PA_point.m FreeQ Association", FreeQ[paData, _Association]];

pPA = "Momenta" /. paData;
xPA = "TwistorCoordinates" /. paData;
zMat = "Z" /. twData;
zPA = "TwistorZ" /. paData;
invRules = "Invariants" /. twData;
eta = DiagonalMatrix[{1, -1, -1, -1}];
gramPA = 2 pPA.eta.Transpose[pPA];

check["PA momentum conservation", Total[pPA] === {0, 0, 0, 0}];
check["PA lightlike momenta", Diagonal[gramPA] === ConstantArray[0, 6]];
check["PA Z(xPA) === TwistorZ", Simplify[(zMat /. xPA) - zPA] === ConstantArray[0, {4, 6}]];
check["PA eps4[1,2,3,4] === 144000 I", (eps4[1, 2, 3, 4] /. ("Eps4" /. paData)) === 144000 I];
check["PA TwistorRules match Mandelstam2",
  AllTrue["Mandelstam2" /. paData, Simplify[(First[#] /. invRules /. xPA) - Last[#]] === 0 &]];
check["PA TwistorRules match Mandelstam3",
  AllTrue["Mandelstam3" /. paData, Simplify[(First[#] /. invRules /. xPA) - Last[#]] === 0 &]];
check["PA TwistorRules match eps4[1,2,3,4]",
  Simplify[(eps4[1, 2, 3, 4] /. invRules /. xPA) - 144000 I] === 0];

(* ========================================================= *)
(* 2. Alphabet checks (438 fixed, 115 roots, 4599 S6)        *)
(* ========================================================= *)
Print["\n=== 2. Alphabet ==="];
letsFixed = loadFile["alphabet/letters_fixed.m"];
defsFixed = loadFile["alphabet/definitions_fixed.m"];
parFixed = loadFile["alphabet/parity_fixed.m"];
roots115 = loadFile["alphabet/roots.m"];
letsS6 = loadFile["alphabet/letters_S6.m"];
defsS6 = loadFile["alphabet/definitions_S6.m"];
parS6 = loadFile["alphabet/parity_S6.m"];
genS6 = loadFile["alphabet/S6_generators.m"];
seedMap = loadFile["alphabet/S6_seed_map.m"];

check["alphabet/letters_fixed.m len 438 & Association-free",
  ListQ[letsFixed] && Length[letsFixed] === 438 && FreeQ[letsFixed, _Association]];
check["alphabet/definitions_fixed.m Association-free",
  ListQ[defsFixed] && FreeQ[defsFixed, _Association]];
check["alphabet/parity_fixed.m counts (313 even, 125 odd) & Association-free",
  Length[parFixed] === 438 && FreeQ[parFixed, _Association] &&
  Count[Last /@ parFixed, 1] === 313 && Count[Last /@ parFixed, -1] === 125];
check["alphabet/roots.m counts (15 Kallen, 10 F4, 90 Sigma) & Association-free",
  Length[roots115] === 115 && FreeQ[roots115, _Association] &&
  Count[First /@ roots115, _rKallen] === 15 &&
  Count[First /@ roots115, _rF4] === 10 &&
  Count[First /@ roots115, _rSigma] === 90];
check["alphabet/letters_S6.m len 4599 & Association-free",
  Length[letsS6] === 4599 && FreeQ[letsS6, _Association]];
check["alphabet/definitions_S6.m Association-free",
  ListQ[defsS6] && FreeQ[defsS6, _Association]];
check["alphabet/parity_S6.m counts (3285 even, 1314 odd) & Association-free",
  Length[parS6] === 4599 && FreeQ[parS6, _Association] &&
  Count[Last /@ parS6, 1] === 3285 && Count[Last /@ parS6, -1] === 1314];
check["alphabet/S6_generators.m 5 sparse 4599x4599 & Association-free",
  Length[genS6] === 5 && FreeQ[genS6, _Association] &&
  AllTrue[genS6, Head[#] === SparseArray && Dimensions[#] === {4599, 4599} &]];
check["alphabet/S6_seed_map.m sparse 438x4599 & Association-free",
  Head[seedMap] === SparseArray && Dimensions[seedMap] === {438, 4599} && FreeQ[seedMap, _Association]];

id4599 = IdentityMatrix[4599, SparseArray];
sparseZeroQ[m_] := Length[SparseArray[m]["NonzeroValues"]] === 0;
check["S6 Coxeter: sigma_i^2 = I",
  AllTrue[Range[5], sparseZeroQ[genS6[[#]].genS6[[#]] - id4599] &]];
check["S6 Coxeter: (sigma_i sigma_{i+1})^3 = I",
  AllTrue[Range[4], With[{p = genS6[[#]].genS6[[# + 1]]}, sparseZeroQ[p.p.p - id4599]] &]];
check["S6 Coxeter: (sigma_i sigma_j)^2 = I for |i-j| >= 2",
  AllTrue[Flatten[Table[{i, j}, {i, 1, 5}, {j, i + 2, 5}], 1],
    sparseZeroQ[genS6[[#[[1]]]].genS6[[#[[2]]]] - genS6[[#[[2]]]].genS6[[#[[1]]]]] &]];

(* Map fixed-order letter labels to 1..438 *)
fixedLabels = First /@ letsFixed;
labelToIdx = Dispatch[Thread[fixedLabels -> Range[438]]];

(* ========================================================= *)
(* 3. Three families: HB, HP, DH                             *)
(* ========================================================= *)
nplPath = Environment["NUMPOLYLOG_PATH"];
hasNPL = False;
If[StringQ[nplPath] && nplPath =!= "" && FileExistsQ[nplPath],
  Get[nplPath]; hasNPL = True,
  If[FindFile["NumPolyLog.m"] =!= $Failed, Get["NumPolyLog.m"]; hasNPL = True]
];
Print["\nNumPolyLog.m loaded: ", hasNPL];

familySpecs = {
  {"HB", 223, 144, "PAHB`ToNPL", {{158, 2}, {160, 3}, {18, 4}}},
  {"HP", 426, 221, "PAHP`ToNPL", {{1, 1}, {2, 2}, {19, 4}}},
  {"DH", 569, 273, "PADH`ToNPL", {{2, 1}, {51, 2}, {39, 4}}}
};

Do[
  {fam, nM, nL, toNPLName, spotChecks} = spec;
  Print["\n=== 3. Family ", fam, " ==="];
  props = loadFile[fam <> "/propagators.m"];
  ut = loadFile[fam <> "/UT_basis.m"];
  deL = loadFile[fam <> "/DE_letters.m"];
  deM = loadFile[fam <> "/DE_matrices.m"];
  s1 = loadFile[fam <> "/symbols_w1.m"];
  s2 = loadFile[fam <> "/symbols_w2.m"];
  s3 = loadFile[fam <> "/symbols_w3.m"];
  bnum = loadFile[fam <> "/boundary_PA_numeric_50.m"];
  bana = loadFile[fam <> "/boundary_PA_analytic.m.gz"];

  check[fam <> "/propagators.m len 11 & Association-free",
    ListQ[props] && Length[props] === 11 && FreeQ[props, _Association]];
  check[fam <> "/UT_basis.m len " <> ToString[nM] <> " & Association-free",
    ListQ[ut] && Length[ut] === nM && FreeQ[ut, _Association]];
  check[fam <> "/DE_letters.m len " <> ToString[nL] <> " & Association-free",
    ListQ[deL] && Length[deL] === nL && FreeQ[deL, _Association]];
  check[fam <> "/DE_matrices.m len " <> ToString[nL] <> " sparse " <> ToString[nM] <> "x" <> ToString[nM] <> " & Association-free",
    ListQ[deM] && Length[deM] === nL && FreeQ[deM, _Association] &&
    AllTrue[deM, Head[#] === SparseArray && Dimensions[#] === {nM, nM} &]];
  check[fam <> "/symbols_w1..w3 len " <> ToString[nM] <> " & Association-free",
    Length[s1] === nM && Length[s2] === nM && Length[s3] === nM &&
    FreeQ[{s1, s2, s3}, _Association]];
  check[fam <> "/boundary_PA_numeric_50.m dims {" <> ToString[nM] <> ",5} & Association-free",
    Dimensions[bnum] === {nM, 5} && FreeQ[bnum, _Association]];
  check[fam <> "/boundary_PA_analytic.m.gz dims {" <> ToString[nM] <> ",5} & Association-free",
    Dimensions[bana] === {nM, 5} && FreeQ[bana, _Association]];

  (* Weight 0 exactness and match with numeric table *)
  w0 = bana[[All, 1]];
  check[fam <> " weight-0 analytic matches numeric_50 exactly",
    AllTrue[w0, ExactNumberQ] && Max[Abs[N[w0 - bnum[[All, 1]], 45]]] == 0];

  (* DE recurrence check for weight 1 and weight 2 symbols *)
  deIdx = deL /. labelToIdx;
  s1Rec = Total[MapThread[(#1.w0) S[#2] &, {deM, deIdx}]];
  check[fam <> " DE recurrence exact match for symbols_w1", Expand[s1 - s1Rec] === ConstantArray[0, nM]];

  appendSlot[expr_, idx_Integer] := Expand[expr] /. S[a__] :> S[a, idx];
  s2Rec = Total[MapThread[appendSlot[#1.s1, #2] &, {deM, deIdx}]];
  check[fam <> " DE recurrence exact match for symbols_w2", Expand[s2 - s2Rec] === ConstantArray[0, nM]];

  (* Weight 4 symbol load & Association-free check *)
  s4 = loadFile[fam <> "/symbols_w4.m.gz"];
  check[fam <> "/symbols_w4.m.gz len " <> ToString[nM] <> " & Association-free",
    ListQ[s4] && Length[s4] === nM && FreeQ[s4, _Association]];
  Clear[s4];

  (* Optional NumPolyLog evaluation spot checks *)
  If[hasNPL,
    toNPL = Symbol[toNPLName];
    Do[
      {rowI, wt} = sc;
      v = bana[[rowI, wt + 1]] /. toNPL[55];
      ref = bnum[[rowI, wt + 1]];
      relErr = Abs[v - ref]/Max[1, Abs[ref]];
      check[fam <> " NumPolyLog eval (" <> ToString[rowI] <> ", w=" <> ToString[wt] <> ") relErr=" <> ToString[N[relErr, 4]],
        NumberQ[v] && relErr < 10^-48];
    , {sc, spotChecks}];
  ];
  Clear[bana];
, {spec, familySpecs}];

Print["\n=== SUMMARY: ", failures, " failures ==="];
If[failures > 0, Exit[1], Exit[0]];
