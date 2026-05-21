import Mathlib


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
  intro g y hy
  -- Membership in the comap means the image under ρW g lies in the range.
  change ρW g y ∈ LinearMap.range f
  -- Use that y is in the range of f.
  rcases hy with ⟨v, rfl⟩
  -- Now we need to show ρW g (f v) ∈ range f.
  have h := LinearMap.congr_fun (hf g) v
  have h' : ρW g (f v) = f (ρV g v) := by
    simpa [LinearMap.comp_apply] using h
  -- f (ρV g v) is clearly in the range of f.
  have : f (ρV g v) ∈ LinearMap.range f := ⟨ρV g v, rfl⟩
  -- Transport this membership along the equality h'.
  simpa [h'] using this