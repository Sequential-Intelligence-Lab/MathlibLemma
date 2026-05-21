import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 3. Determinant of scalar matrix
lemma Matrix.det_scalar {R} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (a : R) :
    (Matrix.scalar n a).det = a ^ Fintype.card n := by
  classical
  -- Step 1: determinant of scalar matrix as product of entries on the diagonal
  have hdet : (Matrix.scalar n a).det = ∏ _ : n, a := by
    -- `scalar n a` is definitionally `diagonal (fun _ => a)`
    simpa using (Matrix.det_diagonal (fun _ : n => a))

  -- Step 2: product of a constant over `n` is a power of that constant
  have hpow' : (∏ _ : n, a) = a ^ (Finset.univ : Finset n).card := by
    -- Here `∏ _ : n, a` is definitionally `Finset.univ.prod (fun _ => a)`
    simpa using
      (Finset.prod_const (s := (Finset.univ : Finset n)) (a := a))

  -- Step 3: rewrite the cardinality of `Finset.univ` as `Fintype.card n`
  have hpow : (∏ _ : n, a) = a ^ Fintype.card n := by
    simpa [Finset.card_univ] using hpow'

  -- Step 4: combine the equalities
  calc
    (Matrix.scalar n a).det = ∏ _ : n, a := hdet
    _ = a ^ Fintype.card n := hpow