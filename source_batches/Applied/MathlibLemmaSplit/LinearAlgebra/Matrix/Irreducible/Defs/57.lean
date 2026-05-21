import Mathlib

/-- In a strongly connected finite quiver, removing any vertex leaves a quiver that is still
weakly connected (undirected sense). -/
lemma Quiver.IsSStronglyConnected.connected_after_remove_vertex
    {V : Type*} [Quiver V] [Fintype V] [DecidableEq V]
    (h : Quiver.IsSStronglyConnected V) (v : V) :
    ∀ w₁ w₂ : {w // w ≠ v},
      Nonempty (Quiver.Path w₁ w₂) ∨ Nonempty (Quiver.Path w₂ w₁) := by
  sorry
