import Mathlib

/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/

-- 44. Lipschitz regularity of distance function to a closed set in a pseudometric space
lemma lipschitzWith_dist_toSet
    {E : Type*}
    [PseudoMetricSpace E]
    (s : Set E) (hs : IsClosed s) :
    LipschitzWith 1 (fun x => sInf (Set.image (fun y : E => dist x y) s)) := by
  let f := fun x => sInf (Set.image (fun y : E => dist x y) s)
  apply LipschitzWith.of_dist_le_mul
  intro x y
  simp only [NNReal.coe_one, one_mul]
  rcases s.eq_empty_or_nonempty with rfl | hne
  · simp only [Set.image_empty, Real.sInf_empty, dist_self, dist_nonneg]
  · apply abs_sub_le_iff.mpr
    constructor
    · rw [sub_le_iff_le_add]
      rw [add_comm, ← sub_le_iff_le_add]
      apply le_csInf
      · exact hne.image _
      · intro r hr
        rcases hr with ⟨z, hz, rfl⟩
        rw [sub_le_iff_le_add, add_comm]
        apply le_trans (b := dist x z)
        · apply csInf_le
          · use 0; rintro _ ⟨_, _, rfl⟩; exact dist_nonneg
          · exact ⟨z, hz, rfl⟩
        · exact dist_triangle x y z
    · rw [sub_le_iff_le_add, add_comm, ← sub_le_iff_le_add]
      apply le_csInf
      · exact hne.image _
      · intro r hr
        rcases hr with ⟨z, hz, rfl⟩
        rw [sub_le_iff_le_add, add_comm]
        apply le_trans (b := dist y z)
        · apply csInf_le
          · use 0; rintro _ ⟨_, _, rfl⟩; exact dist_nonneg
          · exact ⟨z, hz, rfl⟩
        · rw [← dist_comm y x]
          exact dist_triangle y x z
