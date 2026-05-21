import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma comp_surjective (f : β → γ) (g : α → β)
    (hf : Function.Surjective f) (hg : Function.Surjective g) :
    Function.Surjective (fun x => f (g x)) := by
  intro c
  have h1 : ∃ b : β, f b = c := hf c
  rcases h1 with ⟨b, hb⟩
  have h2 : ∃ a : α, g a = b := hg b
  rcases h2 with ⟨a, ha⟩
  refine' ⟨a, ?_⟩
  have h3 : f (g a) = c := by
    calc
      f (g a) = f b := by rw [show g a = b by exact ha]
      _ = c := hb
  exact h3