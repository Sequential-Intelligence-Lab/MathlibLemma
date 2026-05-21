import Mathlib

variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set

-- Basic incidence / adjacency variations

lemma Graph.IsLink.ne_of_isNonloopAt_left {G : Graph α β}
    (h : G.IsLink e x y) (hn : G.IsNonloopAt e x) : x ≠ y := by
  sorry

lemma Graph.IsLink.ne_of_isNonloopAt_right {G : Graph α β}
    (h : G.IsLink e x y) (hn : G.IsNonloopAt e y) : x ≠ y := by
  sorry

lemma Graph.isNonloopAt_of_isLink_ne {G : Graph α β}
    (h : G.IsLink e x y) (hxy : x ≠ y) : G.IsNonloopAt e x := by
  sorry

lemma Graph.isNonloopAt_of_isLink_ne' {G : Graph α β}
    (h : G.IsLink e x y) (hxy : x ≠ y) : G.IsNonloopAt e y := by
  sorry

lemma Graph.IsLoopAt_iff_isLink_eq {G : Graph α β} :
    G.IsLoopAt e x ↔ G.IsLink e x x := by
  sorry

lemma Graph.IsLoopAt.eq_other {G : Graph α β}
    (h : G.IsLoopAt e x) (hx : G.Inc e x) :
    hx.other = x := by
  sorry

lemma Graph.IsNonloopAt.ne_other {G : Graph α β}
    (h : G.IsNonloopAt e x) (hx : G.Inc e x) :
    hx.other ≠ x := by
  sorry

lemma Graph.IsLoopAt_iff_other_eq {G : Graph α β}
    (hx : G.Inc e x) :
    G.IsLoopAt e x ↔ hx.other = x := by
  sorry

lemma Graph.IsNonloopAt_iff_other_ne {G : Graph α β}
    (hx : G.Inc e x) :
    G.IsNonloopAt e x ↔ hx.other ≠ x := by
  sorry

lemma Graph.Inc.other_mem_vertexSet {G : Graph α β}
    (h : G.Inc e x) : h.other ∈ V(G) := by
  sorry

lemma Graph.Inc.other_inc {G : Graph α β}
    (h : G.Inc e x) : G.Inc e h.other := by
  sorry

lemma Graph.incidences_unique_pair {G : Graph α β}
    (h₁ : G.IsLink e x y) (hx : G.Inc e x) (hz : G.Inc e z) :
    z = x ∨ z = y := by
  sorry

lemma Graph.IsLink.ne_left_of_right_ne {G : Graph α β}
    (h : G.IsLink e x y) (h' : G.IsLink e z y) (hxy : x ≠ z) :
    False := by
  sorry

lemma Graph.IsLink.ne_right_of_left_ne {G : Graph α β}
    (h : G.IsLink e x y) (h' : G.IsLink e x z) (hyz : y ≠ z) :
    False := by
  sorry

lemma Graph.IsLink.eq_of_left_eq {G : Graph α β}
    (h : G.IsLink e x y) (h' : G.IsLink e x z) : y = z := by
  sorry

lemma Graph.IsLink.eq_of_right_eq {G : Graph α β}
    (h : G.IsLink e x y) (h' : G.IsLink e z y) : x = z := by
  sorry

lemma Graph.IsLink.ends_eq_iff {G : Graph α β}
    (h : G.IsLink e x y) (h' : G.IsLink e z w) :
    (x = z ∧ y = w) ∨ (x = w ∧ y = z) := by
  sorry

lemma Graph.IsLink.eq_iff_sym2 {G : Graph α β}
    (h : G.IsLink e x y) (h' : G.IsLink e z w) :
    s(x, y) = s(z, w) := by
  sorry

lemma Graph.IsLink.of_inc_inc_unique {G : Graph α β}
    (hx : G.Inc e x) (hy : G.Inc e y)
    (huniq : ∀ z, G.Inc e z → z = x ∨ z = y) :
    G.IsLink e x y := by
  sorry

lemma Graph.IsLoopAt.of_inc_unique {G : Graph α β}
    (hx : G.Inc e x)
    (huniq : ∀ z, G.Inc e z → z = x) :
    G.IsLoopAt e x := by
  sorry

lemma Graph.isLink_of_adj {G : Graph α β}
    (h : G.Adj x y) :
    ∃ e, G.IsLink e x y := by
  sorry

lemma Graph.isLink_of_adj' {G : Graph α β}
    (h : G.Adj x y) :
    ∃ e ∈ E(G), G.IsLink e x y := by
  sorry

lemma Graph.adj_of_isNonloopAt {G : Graph α β}
    (h : G.IsNonloopAt e x) :
    G.Adj x h.inc.other := by
  sorry

lemma Graph.adj_of_isLoopAt {G : Graph α β}
    (h : G.IsLoopAt e x) :
    G.Adj x x := by
  sorry

lemma Graph.Inc.not_inc_of_not_edge_mem {G : Graph α β}
    (h : ¬ e ∈ E(G)) (hx : G.Inc e x) : False := by
  sorry

lemma Graph.IsLink.not_isLink_of_not_edge_mem {G : Graph α β}
    (h : ¬ e ∈ E(G)) (hL : G.IsLink e x y) : False := by
  sorry

lemma Graph.Adj.not_adj_of_not_vertex_mem_left {G : Graph α β}
    (hx : x ∉ V(G)) : ¬ G.Adj x y := by
  sorry

lemma Graph.Adj.not_adj_of_not_vertex_mem_right {G : Graph α β}
    (hy : y ∉ V(G)) : ¬ G.Adj x y := by
  sorry

lemma Graph.not_adj_of_disjoint_vertexSets {G : Graph α β}
    {x y : α}
    (hx : x ∉ V(G)) (hy : y ∉ V(G)) :
    ¬ G.Adj x y := by
  sorry

lemma Graph.not_Inc_of_not_vertex_mem {G : Graph α β}
    (hx : x ∉ V(G)) : ¬ G.Inc e x := by
  sorry

lemma Graph.IsLink.ne_of_not_vertex_mem_left {G : Graph α β}
    (hx : x ∉ V(G)) (h : G.IsLink e x y) : False := by
  sorry

lemma Graph.IsLink.ne_of_not_vertex_mem_right {G : Graph α β}
    (hy : y ∉ V(G)) (h : G.IsLink e x y) : False := by
  sorry

-- Interaction with Sym2 more explicitly

lemma Graph.IsLink.sym2_ends_eq {G : Graph α β}
    (h : G.IsLink e x y) :
    ∀ {x' y'}, G.IsLink e x' y' → s(x, y) = s(x', y') := by
  sorry

lemma Graph.IsLink.sym2_ends_unique {G : Graph α β}
    (h : G.IsLink e x y) (h' : G.IsLink e z w) :
    s(x, y) = s(z, w) ∧ s(z, w) = s(x, y) := by
  sorry

lemma Graph.IsLink.ends_eq_of_sym2_eq {G : Graph α β}
    (h : G.IsLink e x y) (h' : G.IsLink e z w)
    (hs : s(x, y) = s(z, w)) :
    (x = z ∧ y = w) ∨ (x = w ∧ y = z) := by
  sorry

lemma Graph.eq_of_same_sym2_ends {G : Graph α β}
    {e f : β} {x y : α}
    (he : G.IsLink e x y) (hf : G.IsLink f x y)
    (h_sym : s(x, y) = s(x, y)) :
    e = f := by
  sorry

-- Edge and vertex sets structure

lemma Graph.edgeSet_subset_univ {G : Graph α β} :
    E(G) ⊆ (Set.univ : Set β) := by
  sorry

lemma Graph.vertexSet_subset_univ {G : Graph α β} :
    V(G) ⊆ (Set.univ : Set α) := by
  sorry

lemma Graph.edgeSet_nonempty_of_exists_isLink {G : Graph α β}
    (h : ∃ e x y, G.IsLink e x y) : (E(G)).Nonempty := by
  sorry

lemma Graph.vertexSet_nonempty_of_exists_isLink {G : Graph α β}
    (h : ∃ e x y, G.IsLink e x y) : (V(G)).Nonempty := by
  sorry

lemma Graph.exists_isLink_of_edge_mem {G : Graph α β}
    (he : e ∈ E(G)) :
    ∃ x y, G.IsLink e x y := by
  sorry

lemma Graph.exists_inc_of_edge_mem {G : Graph α β}
    (he : e ∈ E(G)) : ∃ x, G.Inc e x := by
  sorry

lemma Graph.subset_vertexSet_of_forall_inc {G : Graph α β}
    {S : Set α} (hS : ∀ x ∈ S, ∃ e, G.Inc e x) :
    S ⊆ V(G) := by
  sorry

lemma Graph.eq_of_vertexSet_subset_edgeSet_subset {G H : Graph α β}
    (hV₁ : V(G) ⊆ V(H)) (hV₂ : V(H) ⊆ V(G))
    (hE₁ : E(G) ⊆ E(H)) (hE₂ : E(H) ⊆ E(G))
    (hIs : ∀ e x y, G.IsLink e x y ↔ H.IsLink e x y) :
    G = H := by
  sorry

-- Incidence sets lemmas

lemma Graph.incidenceSet_eq_preimage_edgeSet {G : Graph α β} (x : α) :
    G.incidenceSet x = {e | e ∈ E(G) ∧ G.Inc e x} := by
  sorry

lemma Graph.incidenceSet_inter_edgeSet_eq {G : Graph α β} (x : α) :
    G.incidenceSet x ∩ E(G) = G.incidenceSet x := by
  sorry

lemma Graph.incidenceSet_subset_of_subset {G : Graph α β}
    {x : α} {S : Set β} (hS : S ⊆ G.incidenceSet x) :
    S ⊆ E(G) := by
  sorry

lemma Graph.incidenceSet_eq_empty_iff {G : Graph α β} (x : α) :
    G.incidenceSet x = (∅ : Set β) ↔
      ∀ e, ¬ G.Inc e x := by
  sorry

lemma Graph.incidenceSet_nonempty_iff {G : Graph α β} (x : α) :
    (G.incidenceSet x).Nonempty ↔ ∃ e, G.Inc e x := by
  sorry

lemma Graph.mem_incidenceSet_iff {G : Graph α β} {x : α} {e : β} :
    e ∈ G.incidenceSet x ↔ G.Inc e x := by
  sorry

lemma Graph.incidenceSet_eq_univ_iff {G : Graph α β} (x : α) :
    G.incidenceSet x = (Set.univ : Set β) ↔
      ∀ e, G.Inc e x := by
  sorry

lemma Graph.incidenceSet_mono_of_vertexSubset {G : Graph α β}
    {x y : α} (hxy : x = y) :
    G.incidenceSet x ⊆ G.incidenceSet y := by
  sorry

-- Loop sets lemmas

lemma Graph.loopSet_subset_edgeSet {G : Graph α β} (x : α) :
    G.loopSet x ⊆ E(G) := by
  sorry

lemma Graph.loopSet_subset_incidenceSet' {G : Graph α β} (x : α) :
    G.loopSet x ⊆ G.incidenceSet x := by
  sorry

lemma Graph.loopSet_eq_empty_iff {G : Graph α β} (x : α) :
    G.loopSet x = (∅ : Set β) ↔
      ∀ e, ¬ G.IsLoopAt e x := by
  sorry

lemma Graph.loopSet_nonempty_iff {G : Graph α β} (x : α) :
    (G.loopSet x).Nonempty ↔ ∃ e, G.IsLoopAt e x := by
  sorry

lemma Graph.mem_loopSet_iff {G : Graph α β} {x : α} {e : β} :
    e ∈ G.loopSet x ↔ G.IsLoopAt e x := by
  sorry

lemma Graph.loopSet_eq_incidenceSet_of_all_loops {G : Graph α β} (x : α)
    (h : ∀ e, G.Inc e x → G.IsLoopAt e x) :
    G.loopSet x = G.incidenceSet x := by
  sorry

lemma Graph.loopSet_eq_empty_of_no_loops {G : Graph α β} (x : α)
    (h : ∀ e, ¬ G.IsLoopAt e x) :
    G.loopSet x = (∅ : Set β) := by
  sorry

lemma Graph.incidenceSet_diff_loopSet_eq_nonloops {G : Graph α β} (x : α) :
    G.incidenceSet x \ G.loopSet x =
      {e | G.IsNonloopAt e x} := by
  sorry

lemma Graph.loopSet_subset_of_subset_incidenceSet {G : Graph α β}
    {x : α} {S : Set β}
    (hS : S ⊆ G.incidenceSet x)
    (hLoop : ∀ e ∈ S, G.IsLoopAt e x) :
    S ⊆ G.loopSet x := by
  sorry

-- Adjacency vs incidence / loops

lemma Graph.adj_iff_exists_isNonloopAt {G : Graph α β} :
    G.Adj x y ↔ ∃ e, G.IsLink e x y := by
  sorry

lemma Graph.adj_of_exists_isNonloopAt {G : Graph α β}
    (h : ∃ e, G.IsNonloopAt e x) :
    ∃ y, G.Adj x y := by
  sorry

lemma Graph.Adj.ne_of_not_loop {G : Graph α β}
    (h : G.Adj x y) (hn : x ≠ y) :
    ∃ e, G.IsNonloopAt e x ∧ G.IsNonloopAt e y := by
  sorry

lemma Graph.not_adj_of_forall_edges_not {G : Graph α β}
    (h : ∀ e, ¬ G.IsLink e x y) :
    ¬ G.Adj x y := by
  sorry

lemma Graph.Adj.left_ne_of_forall_nonloop {G : Graph α β}
    (h : G.Adj x y) (hn : ∀ e, G.IsNonloopAt e x → x ≠ y) :
    x ≠ y := by
  sorry

lemma Graph.Adj.right_ne_of_forall_nonloop {G : Graph α β}
    (h : G.Adj x y) (hn : ∀ e, G.IsNonloopAt e y → x ≠ y) :
    x ≠ y := by
  sorry

lemma Graph.IsLoopAt.adj_self {G : Graph α β}
    (h : G.IsLoopAt e x) : G.Adj x x := by
  sorry

lemma Graph.not_adj_self_of_no_loops {G : Graph α β}
    (h : ∀ e, ¬ G.IsLoopAt e x) :
    ¬ G.Adj x x := by
  sorry

lemma Graph.Adj.self_of_exists_loop {G : Graph α β}
    (h : ∃ e, G.IsLoopAt e x) :
    G.Adj x x := by
  sorry

lemma Graph.Adj.self_iff_exists_loop {G : Graph α β} :
    G.Adj x x ↔ ∃ e, G.IsLoopAt e x := by
  sorry

-- Extensionality-style lemmas

lemma Graph.ext_vertexSet_edgeSet_IsLink {G₁ G₂ : Graph α β}
    (hV : V(G₁) = V(G₂))
    (hE : E(G₁) = E(G₂))
    (hIs : ∀ e x y, G₁.IsLink e x y ↔ G₂.IsLink e x y) :
    G₁ = G₂ := by
  sorry

lemma Graph.ext_edgeSet_IsLink {G₁ G₂ : Graph α β}
    (hE : E(G₁) = E(G₂))
    (hIs : ∀ e x y, G₁.IsLink e x y ↔ G₂.IsLink e x y) :
    V(G₁) = V(G₂) := by
  sorry

lemma Graph.ext_incidenceSets {G₁ G₂ : Graph α β}
    (hV : V(G₁) = V(G₂))
    (hInc : ∀ x e, G₁.Inc e x ↔ G₂.Inc e x) :
    G₁ = G₂ := by
  sorry

lemma Graph.ext_loopSets {G₁ G₂ : Graph α β}
    (hV : V(G₁) = V(G₂))
    (hLoop : ∀ x e, G₁.IsLoopAt e x ↔ G₂.IsLoopAt e x) :
    G₁ = G₂ := by
  sorry

-- Images and preimages under functions on vertices/edges

lemma Graph.IsLink.comp_vertexMap {G : Graph α β}
    (f : α → γ) {e : β} {x y : α}
    (h : G.IsLink e x y) :
    ∃ x' y', x' = f x ∧ y' = f y := by
  sorry

lemma Graph.IsLink.comp_edgeMap {G : Graph α β}
    (g : β → γ) {e : β} {x y : α}
    (h : G.IsLink e x y) :
    ∃ e', e' = g e ∧ G.IsLink e x y := by
  sorry

lemma Graph.Inc.comp_vertexMap {G : Graph α β}
    (f : α → γ) {e : β} {x : α}
    (h : G.Inc e x) :
    ∃ y, y = f x := by
  sorry

lemma Graph.Inc.comp_edgeMap {G : Graph α β}
    (g : β → γ) {e : β} {x : α}
    (h : G.Inc e x) :
    ∃ e', e' = g e := by
  sorry

lemma Graph.Adj.comp_vertexMap {G : Graph α β}
    (f : α → γ) {x y : α}
    (h : G.Adj x y) :
    ∃ x' y', x' = f x ∧ y' = f y := by
  sorry

-- Finite-type interactions (cardinalities, for finite types)

variable [Fintype β] [DecidableEq β] [DecidableEq α]

lemma Graph.card_incidenceSet_le_edgeSet {G : Graph α β} (x : α) :
    (Fintype.card (↥(G.incidenceSet x))) ≤ Fintype.card (↥(E(G))) := by
  sorry

lemma Graph.card_loopSet_le_incidenceSet {G : Graph α β} (x : α) :
    Fintype.card (↥(G.loopSet x)) ≤ Fintype.card (↥(G.incidenceSet x)) := by
  sorry

lemma Graph.card_loopSet_le_edgeSet {G : Graph α β} (x : α) :
    Fintype.card (↥(G.loopSet x)) ≤ Fintype.card (↥(E(G))) := by
  sorry

lemma Graph.card_incidenceSet_eq_zero_iff {G : Graph α β} (x : α) :
    Fintype.card (↥(G.incidenceSet x)) = 0 ↔
      G.incidenceSet x = (∅ : Set β) := by
  sorry

lemma Graph.card_loopSet_eq_zero_iff {G : Graph α β} (x : α) :
    Fintype.card (↥(G.loopSet x)) = 0 ↔
      G.loopSet x = (∅ : Set β) := by
  sorry

lemma Graph.card_incidenceSet_pos_iff {G : Graph α β} (x : α) :
    0 < Fintype.card (↥(G.incidenceSet x)) ↔
      (G.incidenceSet x).Nonempty := by
  sorry

lemma Graph.card_loopSet_pos_iff {G : Graph α β} (x : α) :
    0 < Fintype.card (↥(G.loopSet x)) ↔
      (G.loopSet x).Nonempty := by
  sorry

lemma Graph.card_edgeSet_pos_iff {G : Graph α β} :
    0 < Fintype.card (↥(E(G))) ↔ (E(G)).Nonempty := by
  sorry

lemma Graph.card_vertexSet_pos_iff {G : Graph α β} :
    0 < Fintype.card (↥(V(G))) ↔ (V(G)).Nonempty := by
  sorry