import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Representation.subrepresentation_congr
    {k G V W : Type*} [CommSemiring k] [Monoid G]
    [AddCommMonoid V] [Module k V] [AddCommMonoid W] [Module k W]
    (ρV : Representation k G V) (ρW : Representation k G W)
    (e : V ≃ₗ[k] W)
    (h : ∀ g, e ∘ₗ ρV g = ρW g ∘ₗ e)
    (U : Submodule k V)
    (hU : ∀ g, U ≤ U.comap (ρV g)) :
    ∃ U' : Submodule k W,
      (∀ g, U' ≤ U'.comap (ρW g)) ∧
      (U.map e = U') := by
  have h_main : ∃ (U' : Submodule k W), (∀ (g : G), U' ≤ U'.comap (ρW g)) ∧ U.map e = U' := by
    refine' ⟨U.map e, _, rfl⟩
    intro g
    -- We need to show that U.map e ≤ (U.map e).comap (ρW g)
    -- This means for every w ∈ U.map e, ρW g w ∈ U.map e
    intro w hw
    -- Since w ∈ U.map e, there exists u ∈ U such that w = e u
    have h₁ : w ∈ U.map e := hw
    rcases Submodule.mem_map.mp h₁ with ⟨u, hu, rfl⟩
    -- Now we have w = e u for some u ∈ U
    -- We need to show that ρW g (e u) ∈ U.map e
    have h₂ : (ρW g : W →ₗ[k] W) (e u) = e (ρV g u) := by
      have h₃ : e ∘ₗ ρV g = ρW g ∘ₗ e := h g
      have h₄ : (e ∘ₗ ρV g) u = (ρW g ∘ₗ e) u := by rw [h₃]
      calc
        (ρW g : W →ₗ[k] W) (e u) = (ρW g ∘ₗ e) u := by simp [LinearMap.comp_apply]
        _ = (e ∘ₗ ρV g) u := by rw [h₄]
        _ = e (ρV g u) := by simp [LinearMap.comp_apply]
    -- Now we have ρW g (e u) = e (ρV g u)
    -- Since U ≤ U.comap (ρV g), ρV g u ∈ U
    have h₃ : (ρV g : V →ₗ[k] V) u ∈ U := by
      have h₄ : U ≤ U.comap (ρV g) := hU g
      have h₅ : u ∈ U.comap (ρV g) := h₄ hu
      have h₆ : (ρV g : V →ₗ[k] V) u ∈ U := Submodule.mem_comap.mp h₅
      exact h₆
    -- Therefore, e (ρV g u) ∈ U.map e
    have h₄ : e (ρV g u) ∈ U.map e := by
      apply Submodule.mem_map.mpr
      exact ⟨ρV g u, h₃, by simp⟩
    -- Since ρW g (e u) = e (ρV g u), we have ρW g (e u) ∈ U.map e
    have h₅ : (ρW g : W →ₗ[k] W) (e u) ∈ U.map e := by
      rw [h₂]
      exact h₄
    -- By definition of comap, this means e u ∈ (U.map e).comap (ρW g)
    rw [Submodule.mem_comap]
    exact h₅
  
  obtain ⟨U', hU'_inv, hU'_eq⟩ := h_main
  refine' ⟨U', hU'_inv, _⟩
  <;> simp_all
