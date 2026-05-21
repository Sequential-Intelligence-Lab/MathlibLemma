import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Representation.subrepresentation_ker
    {k G V W : Type*} [CommSemiring k] [Monoid G]
    [AddCommMonoid V] [Module k V]
    [AddCommMonoid W] [Module k W]
    (ρV : Representation k G V) (ρW : Representation k G W)
    (f : V →ₗ[k] W)
    (hf : ∀ g, ρW g ∘ₗ f = f ∘ₗ ρV g) :
    ∀ g, LinearMap.ker f ≤ (LinearMap.ker f).comap (ρV g) := by
  intro g
  have h_main : LinearMap.ker f ≤ (LinearMap.ker f).comap (ρV g) := by
    intro v hv
    have h₁ : f v = 0 := by simpa using hv
    have h₂ : f (ρV g v) = 0 := by
      have h₃ : ρW g ∘ₗ f = f ∘ₗ ρV g := hf g
      have h₄ : (ρW g ∘ₗ f) v = (f ∘ₗ ρV g) v := by rw [h₃]
      have h₅ : (ρW g ∘ₗ f) v = ρW g (f v) := by simp [LinearMap.comp_apply]
      have h₆ : (f ∘ₗ ρV g) v = f (ρV g v) := by simp [LinearMap.comp_apply]
      rw [h₅] at h₄
      rw [h₆] at h₄
      have h₇ : ρW g (f v) = f (ρV g v) := by rw [h₄]
      have h₈ : ρW g (f v) = 0 := by
        rw [h₁]
        simp [LinearMap.map_zero]
      rw [h₈] at h₇
      have h₉ : (0 : W) = f (ρV g v) := by rw [h₇]
      have h₁₀ : f (ρV g v) = 0 := by
        rw [← h₉]
        <;> simp
      exact h₁₀
    have h₃ : ρV g v ∈ LinearMap.ker f := by
      exact h₂
    -- We need to show that v is in the comap of ker f under ρV g.
    -- This means that ρV g v is in ker f, which we have already established.
    -- But actually, we are trying to prove that if v is in ker f, then ρV g v is in ker f.
    -- Wait no, the goal is to show that ker f ≤ (ker f).comap (ρV g).
    -- So if v is in ker f, then ρV g v is in ker f, meaning v is in (ker f).comap (ρV g).
    -- That is correct, because (ker f).comap (ρV g) is the set of v such that ρV g v ∈ ker f.
    simp_all [Submodule.mem_comap]
  exact h_main
