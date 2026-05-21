import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat Function

variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma comp_surjective (f : β → γ) (g : α → β)
    (hf : Function.Surjective f) (hg : Function.Surjective g) :
    Function.Surjective (fun x => f (g x)) := by
  intro z
  obtain ⟨y, hy⟩ := hf z
  obtain ⟨x, hx⟩ := hg y
  use x
  simp
  rw [hx]
  exact hy