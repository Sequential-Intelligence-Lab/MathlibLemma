import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem disjSum_image_eq_disjUnion {α β γ} [DecidableEq γ]
    (s : Finset α) (t : Finset β) (f : α ⊕ β → γ)
    (hf : Function.Injective f) :
    (s.disjSum t).image f =
      (s.image (f ∘ Sum.inl)).disjUnion (t.image (f ∘ Sum.inr))
        (by
          have h1 : Disjoint (s.image (f ∘ Sum.inl)) (t.image (f ∘ Sum.inr)) := by
            apply Finset.disjoint_left.mpr
            intro x hx hy
            simp at hx hy
            rcases hx with ⟨a, ha, hfx⟩
            rcases hy with ⟨b, hb, hfy⟩
            have h_eq : f (Sum.inl a) = f (Sum.inr b) := by
              have hx1 : f (Sum.inl a) = x := by
                simpa using hfx
              have hx2 : f (Sum.inr b) = x := by
                simpa using hfy
              rw [hx1, hx2]
            have h_eq2 : Sum.inl a = Sum.inr b := by
              exact hf h_eq
            have h1 : False := by
              try { 
                have h2 : (Sum.inl a : α ⊕ β) = (Sum.inr b : α ⊕ β) := h_eq2
                simp [Sum.inl, Sum.inr] at h2
              }
            tauto
          exact h1
        ) := by
  ext c
  simp [Finset.mem_image, Finset.mem_disjSum, Finset.mem_disjUnion]
  <;> aesop
  <;> try { tauto }
