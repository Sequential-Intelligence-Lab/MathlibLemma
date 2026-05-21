import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open Submodule


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 18. Quotient representation from invariant kernel
lemma Representation.quotient_of_range
    {k G V W : Type*} [CommRing k] [Monoid G]
    [AddCommGroup V] [Module k V]
    [AddCommGroup W] [Module k W]
    (ρV : Representation k G V) (ρW : Representation k G W)
    (f : V →ₗ[k] W)
    (hf : ∀ g, ρW g ∘ₗ f = f ∘ₗ ρV g) :
    ∀ g, LinearMap.range f ≤ (LinearMap.range f).comap (ρW g) := by
  intro g
  intro w hw
  rcases hw with ⟨v, hv⟩
  have h1 : (ρW g) w ∈ LinearMap.range f := by
    have h2 : (ρW g) w = f (ρV g v) := by
      have h3 : w = f v := by 
        rw [eq_comm]
        exact hv
      calc
        (ρW g) w = (ρW g) (f v) := by rw [h3]
        _ = (ρW g ∘ₗ f) v := by 
          simp [LinearMap.comp_apply]
        _ = (f ∘ₗ ρV g) v := by 
          rw [hf g]
        _ = f (ρV g v) := by 
          simp [LinearMap.comp_apply]
    rw [h2]
    exact ⟨ρV g v, by simp⟩
  show w ∈ (LinearMap.range f).comap (ρW g)
  exact h1