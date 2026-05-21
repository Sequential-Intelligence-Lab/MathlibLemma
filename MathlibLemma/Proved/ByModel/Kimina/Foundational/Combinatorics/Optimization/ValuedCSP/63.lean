import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat



variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma Fin.forall_iff_univ {n} (p : Fin n → Prop) :
    (∀ i, p i) ↔ ∀ i ∈ (Finset.univ : Finset (Fin n)), p i := by
  apply Iff.intro
  · -- Assume ∀ i, p i; prove ∀ i ∈ (Finset.univ : Finset (Fin n)), p i
    intro h
    intro i hi
    apply h
  · -- Assume ∀ i ∈ (Finset.univ : Finset (Fin n)), p i; prove ∀ i, p i
    intro h
    intro i
    have h1 : i ∈ (Finset.univ : Finset (Fin n)) := by
      simp
    apply h i h1