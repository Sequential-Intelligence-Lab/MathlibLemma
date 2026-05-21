import Mathlib

/-- A path is uniquely determined by its start, end, length, and list of intermediate vertices. -/
lemma Quiver.Path.ext_of_vertices_list
    {V : Type*} [Quiver V] {a b : V}
    (p q : Quiver.Path a b)
    (hL : p.length = q.length)
    (hverts : p.vertices = q.vertices) :
    p = q := by
  sorry
