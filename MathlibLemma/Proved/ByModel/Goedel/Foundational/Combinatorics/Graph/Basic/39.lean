import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Graph.vertex_nonempty_of_exists_isLink {G : Graph α β}
    (h : ∃ e x y, G.IsLink e x y) : ∃ x : α, True := by
  have h_main : ∃ (x : α), True := by
    obtain ⟨e, x, y, hxy⟩ := h
    refine' ⟨x, _⟩
    trivial
  
  exact h_main