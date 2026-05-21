import Mathlib

/-- If the `dslope` of a function is constant on a nonempty open set, then the function is affine
on that set. -/
lemma eqOn_affine_of_dslope_const {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
    {f : ℂ → E} {c : ℂ} {U : Set ℂ} (hU : IsOpen U) (hU_nonempty : U.Nonempty)
    (hU' : c ∈ U)
    (hconst : ∃ C : E, Set.EqOn (dslope f c) (fun _ => C) U) :
    ∃ C : E, Set.EqOn f (fun z => f c + (z - c) • C) U := by
  -- Extract the constant value of `dslope f c` on `U`
  rcases hconst with ⟨C, hC⟩
  refine ⟨C, ?_⟩
  -- Prove the equality pointwise on `U`
  intro z hzU
  by_cases hz : z = c
  · -- Case `z = c`
    subst hz
    simp
  · -- Case `z ≠ c`
    have hz0 : z - c ≠ 0 := sub_ne_zero.mpr hz
    -- dslope equals C on U at z
    have hds : dslope f c z = C := hC hzU
    -- Multiply both sides by (z - c) and simplify
    have hEq : (z - c) • dslope f c z = (z - c) • C :=
      congrArg (fun w => (z - c) • w) hds
    have hEq' : f z - f c = (z - c) • C := by
      -- Simplify the left-hand side using the definition of dslope away from c
      simpa [dslope, hz, smul_smul, hz0] using hEq
    -- Rearrange to the desired affine form
    have hEq'' : f z = f c + (z - c) • C := by
      have := congrArg (fun v => v + f c) hEq'
      -- Simplify both sides after adding `f c`
      simpa [sub_eq_add_neg, add_comm, add_left_comm, add_assoc] using this
    exact hEq''
