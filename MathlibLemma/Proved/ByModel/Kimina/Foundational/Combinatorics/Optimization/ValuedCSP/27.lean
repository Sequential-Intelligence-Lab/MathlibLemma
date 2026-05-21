import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat



variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
theorem comp_injective (f : β → γ) (g : α → β)
    (hf : Function.Injective f) (hg : Function.Injective g) :
    Function.Injective (fun x => f (g x)) := by 
  intro x y h
  have h1 : g x = g y := by
    apply hf
    exact h
  have h2 : x = y := by
    apply hg
    exact h1
  exact h2