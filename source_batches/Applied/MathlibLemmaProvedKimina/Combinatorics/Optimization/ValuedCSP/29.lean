import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]


/-! ### Order / lattice related lemmas -/
lemma comp_bijective (f : β → γ) (g : α → β)
    (hf : Function.Bijective f) (hg : Function.Bijective g) :
    Function.Bijective (fun x => f (g x)) := by
  constructor
  · -- Show the composition is injective
    intro x y h
    have h1 : g x = g y := by
      apply hf.1
      exact h
    have h2 : x = y := by
      apply hg.1
      exact h1
    exact h2
  · -- Show the composition is surjective
    intro c
    rcases hf.2 c with ⟨b, hb⟩
    rcases hg.2 b with ⟨a, ha⟩
    refine ⟨a, ?_⟩
    calc
      f (g a) = f b := by rw [show g a = b by exact_mod_cast ha]
      _ = c := hb