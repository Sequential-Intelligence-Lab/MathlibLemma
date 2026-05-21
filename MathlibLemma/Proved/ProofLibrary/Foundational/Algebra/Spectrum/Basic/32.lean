import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma spectrum.eq_of_isUnit_sub_iff
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    {a b : A}
    (h : ∀ r : R, IsUnit (algebraMap R A r - a) ↔ IsUnit (algebraMap R A r - b)) :
    spectrum R a = spectrum R b := by
  have h_main : ∀ (r : R), r ∈ spectrum R a ↔ r ∈ spectrum R b := by
    intro r
    simp only [spectrum, Set.mem_setOf_eq]
    have h₁ : IsUnit (algebraMap R A r - a) ↔ IsUnit (algebraMap R A r - b) := h r
    have h₂ : ¬IsUnit (algebraMap R A r - a) ↔ ¬IsUnit (algebraMap R A r - b) := by
      constructor <;> intro h₃ <;>
      (try { contradiction }) <;>
      (try { simp_all }) <;>
      (try {
        have h₄ := h₁
        simp_all [not_iff]
        <;> tauto
      }) <;>
      (try {
        have h₄ := h₁
        simp_all [not_iff]
        <;> tauto
      })
      <;>
      tauto
    tauto
  
  have h_final : spectrum R a = spectrum R b := by
    apply Set.ext
    intro r
    exact h_main r
  
  exact h_final
