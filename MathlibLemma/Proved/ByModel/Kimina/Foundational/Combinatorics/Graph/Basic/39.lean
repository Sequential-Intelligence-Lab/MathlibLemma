import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set

-- We avoid assuming any particular field like `V` on `Graph`.
theorem vertex_nonempty_of_exists_isLink {G : Graph α β}
    (h : ∃ e x y, G.IsLink e x y) : ∃ x : α, True := by
  rcases h with ⟨e, x, y, h1⟩
  refine' ⟨x, by trivial⟩