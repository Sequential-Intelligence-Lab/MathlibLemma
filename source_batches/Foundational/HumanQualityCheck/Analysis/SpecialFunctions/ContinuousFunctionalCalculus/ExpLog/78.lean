import Mathlib

lemma CFC.log_inv_selfAdjoint_real
  {A : Type*} [NormedRing A] [StarRing A]
  [GroupWithZero A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (a : A) (ha : IsSelfAdjoint a)
  (hz : ∀ x ∈ spectrum ℝ a, x ≠ 0) :
  CFC.log (Ring.inverse a) = -CFC.log a := by
  classical
  have h0 : (0 : ℝ) ∉ spectrum ℝ a := by
    intro hmem
    exact (hz 0 hmem) rfl
  have ha_unit : IsUnit a := (spectrum.isUnit_of_zero_notMem (R := ℝ) (a := a) h0)
  rcases ha_unit with ⟨u, rfl⟩
  -- now `a` is a unit
  simp [CFC.log]
  calc
    cfc Real.log (↑u⁻¹ : A) = cfc (fun x : ℝ ↦ Real.log x⁻¹) (u : A) := by
      simpa using
        (cfc_comp_inv (R := ℝ) (A := A) (p := IsSelfAdjoint) (f := Real.log) u
              (ha := (show IsSelfAdjoint (u : A) from ha))).symm
    _ = cfc (fun x : ℝ ↦ -(Real.log x)) (u : A) := by
      refine cfc_congr ?_
      intro x hx
      simp [Real.log_inv]
    _ = -(cfc Real.log (u : A)) := by
      simpa using
        (cfc_neg (R := ℝ) (A := A) (p := IsSelfAdjoint) (f := Real.log) (a := (u : A)))
