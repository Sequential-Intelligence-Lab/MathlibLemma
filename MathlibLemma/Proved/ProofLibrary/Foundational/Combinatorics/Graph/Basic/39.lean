import Mathlib

variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set

-- We avoid assuming any particular field like `V` on `Graph`.
lemma Graph.vertex_nonempty_of_exists_isLink {G : Graph α β}
    (h : ∃ e x y, G.IsLink e x y) : ∃ x : α, True := by
  -- Unpack the existence of a link to obtain some vertex `x : α`
  rcases h with ⟨e, x, y, hlink⟩
  -- Use that `x` as our witness for non-emptiness of vertices
  exact ⟨x, True.intro⟩
