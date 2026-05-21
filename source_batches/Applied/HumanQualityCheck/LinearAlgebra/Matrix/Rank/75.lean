import Mathlib

lemma Matrix.rank_le_rank_of_span_cols_le
    {R m n} [CommRing R] [Fintype n]
    (A B : Matrix m n R)
    (h : Submodule.span R (Set.range A.col) ≤
         Submodule.span R (Set.range B.col)) :
    A.rank ≤ B.rank := by
  classical
  rcases subsingleton_or_nontrivial R with hR | hR
  · haveI : Subsingleton R := hR
    simp
  · haveI : Nontrivial R := hR
    haveI : StrongRankCondition R := by
      infer_instance
    haveI : Module.Finite R (Submodule.span R (Set.range B.col)) := by
      haveI : Module.Finite R (LinearMap.range B.mulVecLin) := inferInstance
      have hEq : (LinearMap.range B.mulVecLin : Submodule R (m → R)) =
          Submodule.span R (Set.range B.col) := by
        simpa using (Matrix.range_mulVecLin (R := R) (M := B))
      let e : (LinearMap.range B.mulVecLin) ≃ₗ[R] (Submodule.span R (Set.range B.col)) :=
        LinearEquiv.ofEq (p := LinearMap.range B.mulVecLin)
          (q := Submodule.span R (Set.range B.col)) hEq
      exact Module.Finite.equiv e
    have hfin : Module.finrank R (Submodule.span R (Set.range A.col)) ≤
        Module.finrank R (Submodule.span R (Set.range B.col)) :=
      Submodule.finrank_mono (R := R) (M := (m → R)) h
    simpa [Matrix.rank_eq_finrank_span_cols] using hfin
