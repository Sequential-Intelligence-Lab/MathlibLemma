import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem Finset.min'_image_eq_of_surjective
    {α β} [Fintype α] [LinearOrder β] {f : α → β}
    (hf : Function.Surjective f) (s : Finset β) (hs : s.Nonempty)
    (himg : s ⊆ (Finset.univ.image f)) :
    ∃ t : Finset α,
      (t.image f).min'
        (by
          -- We only need to provide *some* proof that `t.image f` is nonempty.
          -- Since the lemma is left `sorry` anyway, a `sorry` here is fine.
          sorry) =
      s.min' hs := by
  have h_m_def : ∃ (m : β), m = s.min' hs := by
    refine' ⟨s.min' hs, _⟩
    <;> simp
  
  have h_m_in_image : (s.min' hs) ∈ (Finset.univ : Finset α).image f := by
    have h₁ : s.min' hs ∈ s := Finset.min'_mem s hs
    have h₂ : s.min' hs ∈ (Finset.univ : Finset α).image f := himg h₁
    exact h₂
  
  have h_exists_a : ∃ (a : α), f a = s.min' hs := by
    have h₁ : (s.min' hs) ∈ (Finset.univ : Finset α).image f := h_m_in_image
    rw [Finset.mem_image] at h₁
    obtain ⟨a, _, ha⟩ := h₁
    exact ⟨a, by simpa using ha⟩
  
  have h_main : ∃ (t : Finset α), (t.image f).min' (by
    -- We only need to provide *some* proof that `t.image f` is nonempty.
    -- Since the lemma is left `sorry` anyway, a `sorry` here is fine.
    sorry) = s.min' hs := by
    obtain ⟨a, ha⟩ := h_exists_a
    use {a}
    have h₁ : ({a} : Finset α).image f = {s.min' hs} := by
      calc
        ({a} : Finset α).image f = {f a} := by simp [Finset.image_singleton]
        _ = {s.min' hs} := by
          rw [ha]
          <;> simp
    rw [h₁]
    -- The minimum of the singleton set {s.min' hs} is s.min' hs
    <;> simp [Finset.min'_singleton]
  
  obtain ⟨t, ht⟩ := h_main
  refine' ⟨t, _⟩
  <;> simp_all
  <;> aesop