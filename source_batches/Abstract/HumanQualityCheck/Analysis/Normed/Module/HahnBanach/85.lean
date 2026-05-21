import Mathlib

/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/

/-- 86. Boundedness of `StrongDual` on bounded sets. -/
lemma StrongDual.bounded_on_bounded_set
    {𝕜 E : Type*}
    [NormedField 𝕜]
    [SeminormedAddCommGroup E] [NormedSpace 𝕜 E]
    (f : StrongDual 𝕜 E) :
    ∀ s : Set E, Bornology.IsBounded s → Bornology.IsBounded (f '' s) := by
    classical
    intro s hs
    by_cases hnt : ∃ x : 𝕜, 1 < ‖x‖
    ·
        letI : NontriviallyNormedField 𝕜 :=
            { (inferInstance : NormedField 𝕜) with non_trivial := hnt }
        have hf : IsBoundedLinearMap 𝕜 f := ContinuousLinearMap.isBoundedLinearMap (f := f)
        rcases hf.bound with ⟨M, hM, hM_bound⟩
        rcases hs.exists_norm_le with ⟨C, hC⟩
        refine (isBounded_iff_forall_norm_le).2 ?_
        refine ⟨M * C, ?_⟩
        rintro y ⟨x, hx, rfl⟩
        have hxC : ‖x‖ ≤ C := hC x hx
        have h0 : 0 ≤ M := le_of_lt hM
        exact (hM_bound x).trans (mul_le_mul_of_nonneg_left hxC h0)
    ·
        have hle : ∀ x : 𝕜, ‖x‖ ≤ 1 := by
            intro x
            by_contra hx
            exact hnt ⟨x, lt_of_not_ge hx⟩
        refine (isBounded_iff_forall_norm_le).2 ?_
        refine ⟨1, ?_⟩
        rintro y ⟨x, -, rfl⟩
        exact hle (f x)
