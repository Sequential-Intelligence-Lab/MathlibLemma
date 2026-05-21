import Mathlib

lemma Real.log_prod_le_sum_log {α : Type*} (s : Finset α) (f : α → ℝ)
    (hf : ∀ a ∈ s, 1 ≤ f a) :
    Real.log (s.prod f) ≤ s.sum (fun a => Real.log (f a)) := by
  -- From 1 ≤ f a we get 0 < f a, hence f a ≠ 0 for all a ∈ s
  have hne : ∀ a ∈ s, f a ≠ 0 := by
    intro a ha
    have hpos : 0 < f a := lt_of_lt_of_le zero_lt_one (hf a ha)
    exact ne_of_gt hpos
  -- Use the log of a product formula
  have hlog : Real.log (s.prod f) = s.sum (fun a => Real.log (f a)) := by
    simpa using Real.log_prod (s := s) (f := f) hne
  -- Conclude the inequality from the equality
  simpa [hlog]