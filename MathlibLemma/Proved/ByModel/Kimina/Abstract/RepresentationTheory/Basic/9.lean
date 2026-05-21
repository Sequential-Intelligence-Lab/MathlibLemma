import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

open scoped Pointwise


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
  use U.map e
  constructor
  · -- Show that $U'$ is a subrepresentation
    intro g
    intro w hw
    have h3 : ∀ w : W, w ∈ U.map e → ∃ v : V, v ∈ U ∧ e v = w := by
      intro w hw
      rcases hw with ⟨v, hv1, hv2⟩
      exact ⟨v, hv1, hv2⟩
    have h5 : ∃ v : V, v ∈ U ∧ e v = w := h3 w hw
    rcases h5 with ⟨v, hv1, hv2⟩
    have h6 : ρW g w ∈ U.map e := by
      have h7 : ρW g w = e (ρV g v) := by
        calc
          ρW g w = ρW g (e v) := by rw [hv2]
          _ = e (ρV g v) := by
            have h8 := h g
            have h14 : (e ∘ₗ ρV g : V →ₗ[k] W) = (ρW g ∘ₗ e : V →ₗ[k] W) := by
              exact h8
            have h15 : ∀ x : V, (e ∘ₗ ρV g) x = (ρW g ∘ₗ e) x := by
              intro x
              apply LinearMap.congr_fun h14 x
            specialize h15 v
            simp only [LinearMap.comp_apply] at h15 ⊢
            all_goals try exact h15.symm
      have h8 : ρV g v ∈ U := by
        have h9 : v ∈ U := hv1
        have h10 : U ≤ U.comap (ρV g) := hU g
        have h11 : v ∈ U.comap (ρV g) := by
          apply h10
          exact h9
        have h12 : ρV g v ∈ U := by
          have h13 : v ∈ U.comap (ρV g) := h11
          simp only [Submodule.mem_comap] at h13
          exact h13
        exact h12
      have h9 : e (ρV g v) ∈ U.map e := by
        refine' Submodule.mem_map.mpr ⟨ρV g v, h8, rfl⟩
      rw [h7]
      exact h9
    have h7 : w ∈ (U.map e).comap (ρW g) := by
      simp only [Submodule.mem_comap]
      exact h6
    exact h7
  · -- Show that $U' = U \map e$
    rfl