import Mathlib

lemma Finset_univ_fin_eq_filter_lt_fixed_2'_ok_new_fixed
    (n : ℕ) :
    (Finset.univ : Finset (Fin n)) =
      ((Finset.range n).attach).map
        { toFun := (fun i =>
            (⟨i.1,
              by
                -- From membership in `Finset.range n` we get `i.1 < n`
                rcases i with ⟨k, hk⟩
                -- now `hk : k ∈ Finset.range n`
                -- rewrite the goal and `hk` in terms of `<`
                change k < n
                simpa [Finset.mem_range] using hk⟩ : Fin n)),
          inj' := by
            intro x y h
            -- `x` and `y` have type `{k // k ∈ Finset.range n}`
            -- ext on the `val` field using `Subtype.ext`
            apply Subtype.ext
            -- now `h` is an equality of `Fin n`; use `congrArg` on `Fin.val`
            exact congrArg Fin.val h } := by
  ext x
  constructor
  · intro _
    refine Finset.mem_map.2 ?_
    refine ⟨⟨x.1, ?_⟩, ?_, ?_⟩
    · simpa [Finset.mem_range] using x.2
    · simp
    · apply Fin.ext
      rfl
  · intro _
    simp
