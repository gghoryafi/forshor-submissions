import ForShor.ShorVerification.Framework.ToomCookTable
import ForShor.ShorVerification.Framework.Policy
import ForShor.ShorVerification.Submission.Decide

namespace TreePolicySubmission

open Shor Operations

abbrev band0K : ℕ := 8

def band0Pts : List Point :=
  [Point.int 0, Point.frac 0, Point.int 1, Point.int (-1), Point.frac 3, Point.frac (-3), Point.frac 2, Point.frac (-2), Point.frac (-4), Point.int 2, Point.int (-2), Point.int 3, Point.int (-3), Point.int 4, Point.int (-4)]

def band0Ops : Prog band0K :=
  [ valid_ops.phaseProduct 0
  , valid_ops.phaseProduct 7
  , valid_ops.addScaled 6 4 false 0
  , valid_ops.addScaled 2 0 false 0
  , valid_ops.addScaled 6 2 false 0
  , valid_ops.addScaled 7 5 false 0
  , valid_ops.addScaled 3 1 false 0
  , valid_ops.addScaled 7 3 false 0
  , valid_ops.addScaled 6 7 false 0
  , valid_ops.phaseProduct 6
  , valid_ops.addScaled 6 7 true 1
  , valid_ops.phaseProduct 6
  , valid_ops.addScaled 6 7 false 0
  , valid_ops.addScaled 6 4 false 3
  , valid_ops.addScaled 6 0 false 3
  , valid_ops.addScaled 2 0 false 3
  , valid_ops.addScaled 6 2 false 4
  , valid_ops.addScaled 6 2 false 6
  , valid_ops.addScaled 7 5 false 3
  , valid_ops.addScaled 7 1 false 3
  , valid_ops.addScaled 3 1 false 3
  , valid_ops.addScaled 7 3 false 4
  , valid_ops.addScaled 7 3 false 6
  , valid_ops.addScaled 7 6 false 0
  , valid_ops.addScaled 7 6 false 1
  , valid_ops.phaseProduct 7
  , valid_ops.addScaled 7 6 true 1
  , valid_ops.addScaled 7 6 true 2
  , valid_ops.phaseProduct 7
  , valid_ops.addScaled 7 6 false 1
  , valid_ops.addScaled 7 6 false 0
  , valid_ops.addScaled 6 2 true 0
  , valid_ops.addScaled 6 2 true 6
  , valid_ops.addScaled 4 0 false 4
  , valid_ops.addScaled 6 4 true 0
  , valid_ops.addScaled 6 4 true 2
  , valid_ops.addScaled 7 3 true 0
  , valid_ops.addScaled 7 3 true 6
  , valid_ops.addScaled 5 1 false 4
  , valid_ops.addScaled 7 5 true 0
  , valid_ops.addScaled 7 5 true 2
  , valid_ops.addScaled 7 6 false 1
  , valid_ops.phaseProduct 7
  , valid_ops.addScaled 7 6 true 2
  , valid_ops.phaseProduct 7
  , valid_ops.addScaled 7 6 false 1
  , valid_ops.addScaled 6 4 true 2
  , valid_ops.addScaled 2 0 true 0
  , valid_ops.addScaled 6 4 false 4
  , valid_ops.addScaled 2 0 false 3
  , valid_ops.addScaled 6 2 true 4
  , valid_ops.addScaled 6 2 false 8
  , valid_ops.addScaled 7 5 true 2
  , valid_ops.addScaled 3 1 true 0
  , valid_ops.addScaled 7 5 false 4
  , valid_ops.addScaled 3 1 false 3
  , valid_ops.addScaled 7 3 true 4
  , valid_ops.addScaled 7 3 false 8
  , valid_ops.addScaled 7 6 true 2
  , valid_ops.phaseProduct 7
  , valid_ops.addScaled 7 6 false 2
  , valid_ops.addScaled 4 0 true 4
  , valid_ops.addScaled 6 4 true 4
  , valid_ops.addScaled 6 2 true 8
  , valid_ops.addScaled 2 0 true 4
  , valid_ops.addScaled 0 4 false 4
  , valid_ops.addScaled 2 6 false 4
  , valid_ops.addScaled 0 2 false 2
  , valid_ops.addScaled 5 1 true 4
  , valid_ops.addScaled 7 5 true 4
  , valid_ops.addScaled 7 3 true 8
  , valid_ops.addScaled 3 1 true 4
  , valid_ops.addScaled 1 5 false 4
  , valid_ops.addScaled 3 7 false 4
  , valid_ops.addScaled 1 3 false 2
  , valid_ops.addScaled 0 1 false 1
  , valid_ops.phaseProduct 0
  , valid_ops.addScaled 0 1 true 2
  , valid_ops.phaseProduct 0
  , valid_ops.addScaled 0 1 false 1
  , valid_ops.addScaled 0 2 false 0
  , valid_ops.addScaled 4 6 false 0
  , valid_ops.addScaled 4 6 false 3
  , valid_ops.addScaled 0 4 false 0
  , valid_ops.addScaled 2 4 false 4
  , valid_ops.addScaled 0 2 false 2
  , valid_ops.addScaled 1 3 false 0
  , valid_ops.addScaled 5 7 false 0
  , valid_ops.addScaled 5 7 false 3
  , valid_ops.addScaled 1 5 false 0
  , valid_ops.addScaled 3 5 false 4
  , valid_ops.addScaled 1 3 false 2
  , valid_ops.addScaled 0 1 false 0
  , valid_ops.addScaled 0 1 false 1
  , valid_ops.phaseProduct 0
  , valid_ops.addScaled 0 1 true 1
  , valid_ops.addScaled 0 1 true 2
  , valid_ops.phaseProduct 0
  , valid_ops.addScaled 0 1 false 1
  , valid_ops.addScaled 0 1 false 0
  , valid_ops.addScaled 0 4 true 0
  , valid_ops.addScaled 0 4 false 6
  , valid_ops.addScaled 2 6 true 4
  , valid_ops.addScaled 2 6 false 8
  , valid_ops.addScaled 0 2 true 0
  , valid_ops.addScaled 0 2 false 3
  , valid_ops.addScaled 1 5 true 0
  , valid_ops.addScaled 1 5 false 6
  , valid_ops.addScaled 3 7 true 4
  , valid_ops.addScaled 3 7 false 8
  , valid_ops.addScaled 1 3 true 0
  , valid_ops.addScaled 1 3 false 3
  , valid_ops.addScaled 0 1 false 2
  , valid_ops.phaseProduct 0
  , valid_ops.addScaled 0 1 true 3
  , valid_ops.phaseProduct 0
  , valid_ops.addScaled 0 1 false 2
  , valid_ops.addScaled 2 4 true 4
  , valid_ops.addScaled 4 6 true 0
  , valid_ops.addScaled 4 6 true 3
  , valid_ops.addScaled 0 2 true 4
  , valid_ops.addScaled 0 4 true 8
  , valid_ops.addScaled 2 6 true 8
  , valid_ops.addScaled 3 5 true 4
  , valid_ops.addScaled 5 7 true 0
  , valid_ops.addScaled 5 7 true 3
  , valid_ops.addScaled 1 3 true 4
  , valid_ops.addScaled 1 5 true 8
  , valid_ops.addScaled 3 7 true 8
  ]

theorem band0Hpts : band0Pts.length = q band0K := rfl

def band0 : ShorLoweringSetup where
  k := band0K
  hk := by decide
  pts := band0Pts
  hpts := band0Hpts
  good := goodToomCookPoints_of_distinct band0Hpts (by decide +kernel)
  ops := band0Ops
  consumes := by decide +kernel
  returns := by decide +kernel

abbrev band1K : ℕ := 5

def band1Pts : List Point :=
  [Point.int 0, Point.frac 0, Point.int (-2), Point.int 2, Point.int 1, Point.int (-1), Point.frac 3, Point.frac (-2), Point.frac 2]

def band1Ops : Prog band1K :=
  [ valid_ops.phaseProduct 0
  , valid_ops.phaseProduct 4
  , valid_ops.shiftL 2 2
  , valid_ops.addScaled 2 0 false 0
  , valid_ops.addScaled 1 3 false 2
  , valid_ops.addScaled 2 1 true 1
  , valid_ops.addScaled 2 4 false 4
  , valid_ops.phaseProduct 2
  , valid_ops.addScaled 2 1 false 2
  , valid_ops.phaseProduct 2
  , valid_ops.addScaled 2 0 true 0
  , valid_ops.shiftR 2 1
  , valid_ops.addScaled 1 3 true 2
  , valid_ops.shiftL 0 1
  , valid_ops.addScaled 0 1 false 0
  , valid_ops.addScaled 2 4 true 3
  , valid_ops.addScaled 2 0 false 0
  , valid_ops.shiftR 2 1
  , valid_ops.addScaled 2 3 true 0
  , valid_ops.addScaled 4 2 false 0
  , valid_ops.phaseProduct 4
  , valid_ops.addScaled 4 3 true 1
  , valid_ops.addScaled 4 1 true 1
  , valid_ops.phaseProduct 4
  , valid_ops.addScaled 4 3 true 2
  , valid_ops.addScaled 4 0 false 2
  , valid_ops.addScaled 4 1 true 4
  , valid_ops.addScaled 4 0 false 5
  , valid_ops.addScaled 4 2 false 3
  , valid_ops.phaseProduct 4
  , valid_ops.addScaled 4 2 true 0
  , valid_ops.shiftL 2 1
  , valid_ops.addScaled 2 0 true 0
  , valid_ops.addScaled 4 2 true 1
  , valid_ops.addScaled 4 0 true 5
  , valid_ops.phaseProduct 4
  , valid_ops.addScaled 2 3 true 0
  , valid_ops.addScaled 4 1 false 4
  , valid_ops.addScaled 2 1 true 0
  , valid_ops.addScaled 4 3 false 2
  , valid_ops.phaseProduct 4
  , valid_ops.addScaled 4 0 true 3
  , valid_ops.addScaled 4 2 true 1
  , valid_ops.addScaled 0 1 true 0
  , valid_ops.shiftR 0 1
  , valid_ops.addScaled 2 3 true 0
  , valid_ops.shiftR 2 1
  ]

theorem band1Hpts : band1Pts.length = q band1K := rfl

def band1 : ShorLoweringSetup where
  k := band1K
  hk := by decide
  pts := band1Pts
  hpts := band1Hpts
  good := goodToomCookPoints_of_distinct band1Hpts (by decide +kernel)
  ops := band1Ops
  consumes := by decide +kernel
  returns := by decide +kernel

abbrev band2K : ℕ := 4

def band2Pts : List Point :=
  [Point.frac 0, Point.int 0, Point.int 2, Point.int (-2), Point.int (-1), Point.int 1, Point.frac 2]

def band2Ops : Prog band2K :=
  [ valid_ops.phaseProduct 3
  , valid_ops.phaseProduct 0
  , valid_ops.shiftL 2 2
  , valid_ops.addScaled 2 0 false 0
  , valid_ops.addScaled 2 1 false 1
  , valid_ops.addScaled 2 3 false 3
  , valid_ops.phaseProduct 2
  , valid_ops.addScaled 2 1 true 2
  , valid_ops.addScaled 2 3 true 4
  , valid_ops.phaseProduct 2
  , valid_ops.addScaled 2 0 true 0
  , valid_ops.addScaled 2 0 false 2
  , valid_ops.addScaled 2 1 true 1
  , valid_ops.addScaled 2 3 false 2
  , valid_ops.shiftR 2 2
  , valid_ops.phaseProduct 2
  , valid_ops.addScaled 2 1 false 1
  , valid_ops.addScaled 2 3 false 1
  , valid_ops.phaseProduct 2
  , valid_ops.shiftL 2 1
  , valid_ops.addScaled 2 0 true 1
  , valid_ops.addScaled 2 0 false 3
  , valid_ops.addScaled 2 1 false 1
  , valid_ops.addScaled 2 3 true 0
  , valid_ops.phaseProduct 2
  , valid_ops.addScaled 2 0 true 3
  , valid_ops.addScaled 2 1 true 2
  , valid_ops.addScaled 2 3 true 0
  , valid_ops.shiftR 2 1
  ]

theorem band2Hpts : band2Pts.length = q band2K := rfl

def band2 : ShorLoweringSetup where
  k := band2K
  hk := by decide
  pts := band2Pts
  hpts := band2Hpts
  good := goodToomCookPoints_of_distinct band2Hpts (by decide +kernel)
  ops := band2Ops
  consumes := by decide +kernel
  returns := by decide +kernel

abbrev band3K : ℕ := 3

def band3Pts : List Point :=
  [Point.int 0, Point.frac 0, Point.int 1, Point.int (-1), Point.int (-2)]

def band3Ops : Prog band3K :=
  [ valid_ops.phaseProduct 0
  , valid_ops.phaseProduct 2
  , valid_ops.addScaled 0 1 false 0
  , valid_ops.addScaled 0 2 false 0
  , valid_ops.phaseProduct 0
  , valid_ops.addScaled 0 1 true 1
  , valid_ops.phaseProduct 0
  , valid_ops.addScaled 0 1 true 0
  , valid_ops.addScaled 0 2 true 0
  , valid_ops.addScaled 0 2 false 2
  , valid_ops.phaseProduct 0
  , valid_ops.addScaled 0 1 false 1
  , valid_ops.addScaled 0 2 true 2
  ]

theorem band3Hpts : band3Pts.length = q band3K := rfl

def band3 : ShorLoweringSetup where
  k := band3K
  hk := by decide
  pts := band3Pts
  hpts := band3Hpts
  good := goodToomCookPoints_of_distinct band3Hpts (by decide +kernel)
  ops := band3Ops
  consumes := by decide +kernel
  returns := by decide +kernel

abbrev band4K : ℕ := 3

def band4Pts : List Point :=
  [Point.frac 0, Point.frac (-2), Point.int (-1), Point.int 1, Point.int 0]

def band4Ops : Prog band4K :=
  [ valid_ops.phaseProduct 2
  , valid_ops.addScaled 2 1 true 1
  , valid_ops.addScaled 2 0 false 2
  , valid_ops.phaseProduct 2
  , valid_ops.addScaled 2 1 false 0
  , valid_ops.addScaled 2 0 true 2
  , valid_ops.addScaled 2 0 false 0
  , valid_ops.phaseProduct 2
  , valid_ops.addScaled 2 1 false 1
  , valid_ops.phaseProduct 2
  , valid_ops.addScaled 2 1 true 0
  , valid_ops.addScaled 2 0 true 0
  , valid_ops.phaseProduct 0
  ]

theorem band4Hpts : band4Pts.length = q band4K := rfl

def band4 : ShorLoweringSetup where
  k := band4K
  hk := by decide
  pts := band4Pts
  hpts := band4Hpts
  good := goodToomCookPoints_of_distinct band4Hpts (by decide +kernel)
  ops := band4Ops
  consumes := by decide +kernel
  returns := by decide +kernel

abbrev band5K : ℕ := 2

def band5Pts : List Point :=
  [Point.int 0, Point.frac 0, Point.int 1]

def band5Ops : Prog band5K :=
  [ valid_ops.phaseProduct 0
  , valid_ops.phaseProduct 1
  , valid_ops.addScaled 0 1 false 0
  , valid_ops.phaseProduct 0
  , valid_ops.addScaled 0 1 true 0
  ]

theorem band5Hpts : band5Pts.length = q band5K := rfl

def band5 : ShorLoweringSetup where
  k := band5K
  hk := by decide
  pts := band5Pts
  hpts := band5Hpts
  good := goodToomCookPoints_of_distinct band5Hpts (by decide +kernel)
  ops := band5Ops
  consumes := by decide +kernel
  returns := by decide +kernel

def bands : ShorPolicySubmission where
  bands := [(10000, band0), (9999, band1), (268, band2), (72, band3), (62, band4), (61, band5), (60, band3), (58, band5), (57, band3), (55, band5), (54, band3), (53, band5)]
  sorted := by decide
  widthRule := .exact

def tree : ShorLoweringTree :=
  .node 0 15 ![.node 1 9 ![.leaf, .bands, .node 3 5 ![.leaf, .leaf, .leaf, .leaf, .leaf], .node 3 5 ![.leaf, .leaf, .leaf, .leaf, .leaf], .bands, .bands, .bands, .bands, .bands], .node 1 9 ![.leaf, .leaf, .bands, .bands, .bands, .bands, .bands, .bands, .bands], .node 1 9 ![.bands, .leaf, .bands, .bands, .bands, .bands, .bands, .bands, .bands], .node 1 9 ![.bands, .leaf, .bands, .bands, .bands, .bands, .bands, .bands, .bands], .bands, .bands, .node 1 9 ![.bands, .bands, .bands, .bands, .bands, .bands, .bands, .bands, .bands], .node 1 9 ![.bands, .bands, .bands, .bands, .bands, .bands, .bands, .bands, .bands], .node 1 9 ![.bands, .bands, .bands, .bands, .node 3 5 ![.leaf, .leaf, .leaf, .leaf, .leaf], .bands, .bands, .bands, .bands], .node 1 9 ![.bands, .bands, .bands, .bands, .bands, .bands, .bands, .bands, .bands], .node 1 9 ![.bands, .bands, .bands, .bands, .bands, .bands, .bands, .bands, .bands], .bands, .bands, .node 1 9 ![.bands, .bands, .bands, .bands, .bands, .bands, .bands, .bands, .bands], .node 1 9 ![.bands, .bands, .bands, .bands, .bands, .bands, .bands, .bands, .bands]]

def policy : ShorTreeSubmission where
  bands := bands
  tree := tree
  wellFormed := by decide +kernel

end TreePolicySubmission
