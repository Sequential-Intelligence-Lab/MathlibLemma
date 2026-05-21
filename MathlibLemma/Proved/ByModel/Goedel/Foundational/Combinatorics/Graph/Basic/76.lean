import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Graph.IsLink.comp_edgeMap {G : Graph α β}
    (g : β → γ) {e : β} {x y : α}
    (h : G.IsLink e x y) :
    ∃ e', e' = g e ∧ G.IsLink e x y := by
  have h_main : ∃ (e' : γ), e' = g e ∧ G.IsLink e x y := by sorry
  sorry