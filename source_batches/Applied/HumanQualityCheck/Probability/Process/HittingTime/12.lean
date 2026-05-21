import Mathlib


variable {Ω β γ ι ι' : Type*} {m : MeasurableSpace Ω}

open MeasureTheory
--------------------------------------------------------------------------------
-- Interactions with unions, intersections, complements
--------------------------------------------------------------------------------

lemma hittingBtwn_union_le_inf
    [ConditionallyCompleteLinearOrder ι] [WellFoundedLT ι]
    {u : ι → Ω → β} {s t : Set β} {n m : ι} :
    hittingBtwn u (s ∪ t) n m ≤ fun ω =>
      min (hittingBtwn u s n m ω) (hittingBtwn u t n m ω) := by
  classical
  intro ω
  rcases le_total n m with hnm | hmn
  · -- n ≤ m
    have hs : hittingBtwn u (s ∪ t) n m ω ≤ hittingBtwn u s n m ω := by
      by_cases hs' : ∃ j ∈ Set.Icc n m, u j ω ∈ s
      · have hi_mem : hittingBtwn u s n m ω ∈ Set.Icc n m := hittingBtwn_mem_Icc (u := u)
          (s := s) (n := n) (m := m) hnm ω
        have his : u (hittingBtwn u s n m ω) ω ∈ s := hittingBtwn_mem_set (u := u)
          (s := s) (n := n) (m := m) (ω := ω) hs'
        exact hittingBtwn_le_of_mem (u := u) (s := s ∪ t) (n := n) (m := m) (ω := ω)
          (i := hittingBtwn u s n m ω) hi_mem.1 hi_mem.2 (Or.inl his)
      · have h_s_eq : hittingBtwn u s n m ω = m := by
          unfold MeasureTheory.hittingBtwn
          rw [if_neg hs']
        simpa [h_s_eq] using (hittingBtwn_le (u := u) (s := s ∪ t) (n := n) (m := m) ω)

    have ht : hittingBtwn u (s ∪ t) n m ω ≤ hittingBtwn u t n m ω := by
      by_cases ht' : ∃ j ∈ Set.Icc n m, u j ω ∈ t
      · have hi_mem : hittingBtwn u t n m ω ∈ Set.Icc n m := hittingBtwn_mem_Icc (u := u)
          (s := t) (n := n) (m := m) hnm ω
        have his : u (hittingBtwn u t n m ω) ω ∈ t := hittingBtwn_mem_set (u := u)
          (s := t) (n := n) (m := m) (ω := ω) ht'
        exact hittingBtwn_le_of_mem (u := u) (s := s ∪ t) (n := n) (m := m) (ω := ω)
          (i := hittingBtwn u t n m ω) hi_mem.1 hi_mem.2 (Or.inr his)
      · have h_t_eq : hittingBtwn u t n m ω = m := by
          unfold MeasureTheory.hittingBtwn
          rw [if_neg ht']
        simpa [h_t_eq] using (hittingBtwn_le (u := u) (s := s ∪ t) (n := n) (m := m) ω)

    exact le_min hs ht
  · -- m ≤ n
    simp [hittingBtwn_of_le (u := u) (s := s ∪ t) (n := n) (m := m) (ω := ω) hmn,
      hittingBtwn_of_le (u := u) (s := s) (n := n) (m := m) (ω := ω) hmn,
      hittingBtwn_of_le (u := u) (s := t) (n := n) (m := m) (ω := ω) hmn]
