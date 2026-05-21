import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open MeasureTheory

variable {α E : Type*}
variable {m : MeasurableSpace α}
variable {μ : Measure α}
variable [NormedAddCommGroup E]
variable [NormedSpace ℝ E]

/-! ### Scaling and linear maps with eLpNorm -/

theorem eLpNormEssSup_eq_eLpNormEssSup_of_ae_eq
    {f g : α → E}
    (hfg : f =ᵐ[μ] g) :
    MeasureTheory.eLpNormEssSup f μ = MeasureTheory.eLpNormEssSup g μ := by
  have h1 : f =ᵐ[μ] g := hfg
  have h2 : (fun x : α => ‖f x‖ₑ) =ᵐ[μ] (fun x : α => ‖g x‖ₑ) := by
    apply h1.mono
    intro x hx
    simp [hx]
  have h3 : essSup (fun x : α => ‖f x‖ₑ) μ = essSup (fun x : α => ‖g x‖ₑ) μ := by
    exact essSup_congr_ae h2
  have h4 : eLpNormEssSup f μ = eLpNormEssSup g μ := by
    have h5 : eLpNormEssSup f μ = ↑(essSup (fun x : α => ‖f x‖ₑ) μ) := by
      simp [eLpNormEssSup]
    have h6 : eLpNormEssSup g μ = ↑(essSup (fun x : α => ‖g x‖ₑ) μ) := by
      simp [eLpNormEssSup]
    rw [h5, h6]
    exact_mod_cast h3
  exact h4