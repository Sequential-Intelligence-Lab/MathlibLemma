import Mathlib

lemma disjSum_filter_right_eq {α β} (q : β → Prop) [DecidablePred q]
    (s : Finset α) (t : Finset β)
    [DecidablePred (fun x : Sum α β =>
      match x with
      | Sum.inl _ => True
      | Sum.inr b => q b)] :
    s.disjSum (t.filter q) =
      (s.disjSum t).filter
        (fun x => match x with
          | Sum.inl _ => True
          | Sum.inr b => q b) := by
  classical
  -- Define the predicate explicitly for clarity.
  let P : Sum α β → Prop :=
    fun x =>
      match x with
      | Sum.inl _ => True
      | Sum.inr b => q b
  -- Rewrite the goal using P
  have hP :
      (fun x : Sum α β =>
        match x with
        | Sum.inl _ => True
        | Sum.inr b => q b) = P := rfl
  -- Use extensionality on finsets
  apply Finset.ext
  intro x
  cases x with
  | inl a =>
      -- Membership for Sum.inl a
      -- On the left: s.disjSum (t.filter q)
      -- On the right: (s.disjSum t).filter P
      -- P (inl a) = True
      simp [Finset.disjSum, P]  -- simplifies membership on both sides
  | inr b =>
      -- Membership for Sum.inr b
      -- P (inr b) = q b
      simp [Finset.disjSum, P]  -- gives equivalence `b ∈ t ∧ q b` on both sides
