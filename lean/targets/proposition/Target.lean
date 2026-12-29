import Mathlib

def exampleThreeTwoDistance (x y : Fin 4) : ℝ :=
  if x = y then 0 else if y.val = (x.val + 1) % 4 then 2 else 1

def wishpool_target_prop : Prop :=
  (∀ x y, 0 ≤ exampleThreeTwoDistance x y) ∧
  (∀ x, exampleThreeTwoDistance x x = 0) ∧
  (∀ x y z, exampleThreeTwoDistance x z ≤
    exampleThreeTwoDistance x y + exampleThreeTwoDistance y z) ∧
  (∀ x y, exampleThreeTwoDistance x y = 0 →
    exampleThreeTwoDistance y x = 0 → x = y) ∧
  (∀ x, (∑ y : Fin 4, (exampleThreeTwoDistance x y - exampleThreeTwoDistance y x)) = 0) ∧
  (∃ x y, exampleThreeTwoDistance x y ≠ exampleThreeTwoDistance y x)
