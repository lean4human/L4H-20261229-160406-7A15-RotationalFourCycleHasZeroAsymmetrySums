import Target

theorem wishpool_solution : wishpool_target_prop := by
  refine ⟨?_, ?_, ?_, ?_, ?_, 0, 1, ?_⟩
  · intro x y
    unfold exampleThreeTwoDistance
    split_ifs <;> norm_num
  · intro x
    simp [exampleThreeTwoDistance]
  · intro x y z
    by_cases hxy : x = y
    · subst y
      simp [exampleThreeTwoDistance]
    by_cases hyz : y = z
    · subst z
      simp [exampleThreeTwoDistance]
    simp only [exampleThreeTwoDistance, ite_eq_right hxy, ite_eq_right hyz]
    split_ifs <;> norm_num
  · intro x y hzero _
    by_contra hne
    simp only [exampleThreeTwoDistance, ite_eq_right hne] at hzero
    split at hzero <;> norm_num at hzero
  · intro x
    have cases4 : ∀ i : Fin 4, i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by decide
    rw [Fin.sum_univ_four]
    rcases cases4 x with rfl | rfl | rfl | rfl <;>
      norm_num [exampleThreeTwoDistance, Fin.ext_iff]
  · norm_num [exampleThreeTwoDistance, Fin.ext_iff]
