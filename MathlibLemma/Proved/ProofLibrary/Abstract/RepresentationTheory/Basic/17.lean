import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Representation.quotient_of_range
    {k G V W : Type*} [CommRing k] [Monoid G]
    [AddCommGroup V] [Module k V]
    [AddCommGroup W] [Module k W]
    (ρV : Representation k G V) (ρW : Representation k G W)
    (f : V →ₗ[k] W)
    (hf : ∀ g, ρW g ∘ₗ f = f ∘ₗ ρV g) :
    ∀ g, LinearMap.range f ≤ (LinearMap.range f).comap (ρW g) := by
  intro g
  have h_main : LinearMap.range f ≤ (LinearMap.range f).comap (ρW g) := by
    intro y hy
    -- We need to show that if y is in the range of f, then ρW g y is also in the range of f.
    -- This is equivalent to showing that y is in the preimage of the range of f under ρW g.
    rw [Submodule.mem_comap]
    -- Since y is in the range of f, there exists an x in V such that y = f x.
    rcases hy with ⟨x, rfl⟩
    -- Compute ρW g (f x) and show it is in the range of f.
    have h1 : (ρW g) (f x) = f (ρV g x) := by
      have h2 : (ρW g ∘ₗ f) x = (f ∘ₗ ρV g) x := by
        rw [hf g]
      -- Simplify the equation using the definition of composition.
      simp [LinearMap.comp_apply] at h2 ⊢
      <;> simp_all [LinearMap.map_smul]
      <;> try aesop
      <;> try simp_all [LinearMap.map_smul]
      <;> try aesop
    -- Since ρW g (f x) = f (ρV g x), and f (ρV g x) is in the range of f, we have ρW g (f x) is in the range of f.
    have h2 : (ρW g) (f x) ∈ LinearMap.range f := by
      rw [h1]
      -- f (ρV g x) is in the range of f by definition.
      exact ⟨ρV g x, by simp [LinearMap.map_smul]⟩
    -- Therefore, f x is in the preimage of the range of f under ρW g.
    exact h2
  exact h_main
