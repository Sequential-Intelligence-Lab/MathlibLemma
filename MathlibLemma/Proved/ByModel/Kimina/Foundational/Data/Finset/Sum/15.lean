import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem disjSum_filter_right {α β} (q : β → Prop) [DecidablePred q]
    (s : Finset α) (t : Finset β)
    [DecidablePred fun x : Sum α β => Sum.rec (fun _ => True) q x] :
    s.disjSum (t.filter q) = (s.disjSum t).filter (Sum.rec (fun _ => True) q) := by 
  ext x
  simp only [Finset.mem_disjSum, Finset.mem_filter, Sum.rec]
  constructor
  · -- Assume x ∈ s.disjSum (t.filter q), prove x ∈ (s.disjSum t).filter (Sum.rec (fun _ => True) q)
    rintro (h | h)
    · -- Case where x is from s (via inl)
      rcases h with ⟨a, ha, rfl⟩
      constructor
      · -- Show Inl a ∈ s.disjSum t
        left
        exact ⟨a, ha, rfl⟩
      · -- Show Sum.rec (fun (_ : α) => True) q (Inl a)
        simp
    · -- Case where x is from t.filter q (via inr)
      rcases h with ⟨b, hb, rfl⟩
      rcases hb with ⟨hb1, hb2⟩
      constructor
      · -- Show Inr b ∈ s.disjSum t
        right
        exact ⟨b, hb1, rfl⟩
      · -- Show Sum.rec (fun (_ : α) => True) q (Inr b)
        simp [hb2]
  · -- Assume x ∈ (s.disjSum t).filter (Sum.rec (fun _ => True) q), prove x ∈ s.disjSum (t.filter q)
    rintro ⟨h1, h2⟩
    rcases h1 with (h1 | h1)
    · -- Case where x is from s (via inl)
      rcases h1 with ⟨a, ha, rfl⟩
      left
      exact ⟨a, ha, rfl⟩
    · -- Case where x is from t (via inr)
      rcases h1 with ⟨b, hb, rfl⟩
      have hb2 : q b := by
        simpa using h2
      right
      exact ⟨b, ⟨hb, hb2⟩, rfl⟩