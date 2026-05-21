import Mathlib

lemma disjSum_image_eq_disjUnion {α β γ} [DecidableEq γ]
    (s : Finset α) (t : Finset β) (f : α ⊕ β → γ)
    (hf : Function.Injective f) :
    (s.disjSum t).image f =
      (s.image (f ∘ Sum.inl)).disjUnion (t.image (f ∘ Sum.inr))
        (by
          classical
          -- Prove disjointness of the two images
          refine Finset.disjoint_left.2 ?_
          intro x hx hx'
          rcases Finset.mem_image.1 hx with ⟨a, ha, rfl⟩
          rcases Finset.mem_image.1 hx' with ⟨b, hb, hfb⟩
          -- hfb : (f ∘ Sum.inr) b = (f ∘ Sum.inl) a
          -- i.e. f (Sum.inr b) = f (Sum.inl a)
          have h_eq : f (Sum.inl a) = f (Sum.inr b) := by
            simpa [Function.comp] using hfb.symm
          have hsum : Sum.inl a = Sum.inr b := hf h_eq
          cases hsum) := by
  classical
  -- For readability, name the two images on the right.
  let A : Finset γ := s.image (f ∘ Sum.inl)
  let B : Finset γ := t.image (f ∘ Sum.inr)

  -- Equality: RHS disjUnion is just the union A ∪ B (at membership level).
  have h_disjUnion :
      A.disjUnion B
        (by
          -- same disjointness proof, but expressed in terms of A and B
          refine Finset.disjoint_left.2 ?_
          intro x hx hx'
          rcases Finset.mem_image.1 hx with ⟨a, ha, rfl⟩
          rcases Finset.mem_image.1 hx' with ⟨b, hb, hfb⟩
          have h_eq : f (Sum.inl a) = f (Sum.inr b) := by
            simpa [Function.comp] using hfb.symm
          have hsum : Sum.inl a = Sum.inr b := hf h_eq
          cases hsum) =
        A ∪ B := by
    -- Membership in disjUnion is equivalent to membership in the union.
    ext x
    simp [Finset.disjUnion, A, B]

  -- Compute the image over the disjoint sum: it is exactly A ∪ B.
  have hL :
      (s.disjSum t).image f = A ∪ B := by
    -- Prove equality by extensionality on membership.
    ext x
    constructor
    · -- → direction: from image of disjSum to union of images
      intro hx
      rcases Finset.mem_image.1 hx with ⟨u, hu, rfl⟩
      -- Analyze which side of the sum u comes from.
      cases u with
      | inl a =>
          -- u = Sum.inl a
          -- membership in disjSum reduces to a ∈ s
          have ha : a ∈ s := by
            -- simp lemma for inl in disjSum
            simpa using (show Sum.inl a ∈ s.disjSum t from hu)
          -- then f (Sum.inl a) lies in A
          have hxA : f (Sum.inl a) ∈ A := by
            refine Finset.mem_image.2 ?_
            refine ⟨a, ha, ?_⟩
            simp [A, Function.comp]
          -- hence in A ∪ B
          exact Finset.mem_union.2 (Or.inl hxA)
      | inr b =>
          -- u = Sum.inr b
          have hb : b ∈ t := by
            -- simp lemma for inr in disjSum
            simpa using (show Sum.inr b ∈ s.disjSum t from hu)
          have hxB : f (Sum.inr b) ∈ B := by
            refine Finset.mem_image.2 ?_
            refine ⟨b, hb, ?_⟩
            simp [B, Function.comp]
          exact Finset.mem_union.2 (Or.inr hxB)
    · -- ← direction: from union of images back to image of disjSum
      intro hx
      -- Split membership in A ∪ B
      rcases Finset.mem_union.1 hx with hxA | hxB
      · -- Case x ∈ A
        rcases Finset.mem_image.1 hxA with ⟨a, ha, hxa⟩
        -- hxa : (f ∘ Sum.inl) a = x
        refine Finset.mem_image.2 ?_
        refine ⟨Sum.inl a, ?_, ?_⟩
        · -- inl a is in the disjoint sum iff a ∈ s
          -- we already know ha : a ∈ s
          simpa using (show a ∈ s from ha :
            a ∈ s)  -- then simp rewrites this to Sum.inl a ∈ s.disjSum t
        · -- f (Sum.inl a) = x
          simpa [A, Function.comp] using hxa
      · -- Case x ∈ B
        rcases Finset.mem_image.1 hxB with ⟨b, hb, hxb⟩
        refine Finset.mem_image.2 ?_
        refine ⟨Sum.inr b, ?_, ?_⟩
        · -- Sum.inr b ∈ s.disjSum t iff b ∈ t
          simpa using (show b ∈ t from hb :
            b ∈ t)
        · simpa [B, Function.comp] using hxb

  -- Combine both equalities: rewrite RHS disjUnion as union, then use hL.
  simpa [A, B, h_disjUnion] using hL