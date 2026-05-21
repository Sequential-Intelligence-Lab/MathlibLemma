import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/

-- 16. Image of equivariant map is invariant
lemma Representation.subrepresentation_range
    {k G V W : Type*} [CommSemiring k] [Monoid G]
    [AddCommMonoid V] [Module k V]
    [AddCommMonoid W] [Module k W]
    (ρV : Representation k G V) (ρW : Representation k G W)
    (f : V →ₗ[k] W)
    (hf : ∀ g, ρW g ∘ₗ f = f ∘ₗ ρV g) :
    ∀ g, LinearMap.range f ≤ (LinearMap.range f).comap (ρW g) := by
  intro g
  intro w hw
  rcases hw with ⟨v, rfl⟩
  have h1 : (ρW g) (f v) ∈ LinearMap.range f := by
    have h2 : (ρW g ∘ₗ f) v = (f ∘ₗ ρV g) v := by
      apply LinearMap.congr_fun
      exact hf g
    have h3 : (ρW g ∘ₗ f) v = (ρW g) (f v) := by
      simp [LinearMap.comp_apply]
    have h4 : (f ∘ₗ ρV g) v = f ((ρV g) v) := by
      simp [LinearMap.comp_apply]
    rw [h3, h4] at h2
    have h5 : (ρW g) (f v) = f ((ρV g) v) := by
      exact h2
    rw [h5]
    exact ⟨(ρV g) v, by simp⟩
  show f v ∈ (LinearMap.range f).comap (ρW g)
  exact h1