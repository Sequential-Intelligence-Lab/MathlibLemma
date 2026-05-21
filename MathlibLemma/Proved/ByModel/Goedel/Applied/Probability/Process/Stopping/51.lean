import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma stoppedValue_det
  {Ω ι β : Type*} [Nonempty ι]
  (u : ι → Ω → β) (t : ι) :
  MeasureTheory.stoppedValue u (fun _ => (t : WithTop ι)) =
    fun ω => u t ω := by
  have h_main : MeasureTheory.stoppedValue u (fun _ => (t : WithTop ι)) = fun ω => u t ω := by
    funext ω
    have h₁ : (fun _ : Ω => (t : WithTop ι)) ω = (t : WithTop ι) := rfl
    have h₂ : (t : WithTop ι) ≠ ⊤ := by simp [WithTop.coe_ne_top]
    have h₃ : (fun _ : Ω => (t : WithTop ι)) ω ≠ ⊤ := by simpa [h₁] using h₂
    -- Unfold the definition of MeasureTheory.stoppedValue
    dsimp [MeasureTheory.stoppedValue]
    -- Use the fact that (t : WithTop ι) ≠ ⊤ to simplify the by_cases
    <;> simp_all [h₁, WithTop.coe_inj, Option.isSome]
    <;>
    (try simp_all [WithTop.coe_ne_top]) <;>
    (try aesop) <;>
    (try {
      cases t <;> simp_all [WithTop.coe_inj]
      <;>
      aesop
    })
    <;>
    (try {
      simp_all [Option.get_some]
    })
    <;>
    (try {
      rfl
    })
  exact h_main