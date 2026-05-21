import Mathlib

lemma OrthonormalBasis.repr_sum (b : OrthonormalBasis ι 𝕜 E)
    (s : Finset ι) (a : ι → 𝕜) :
    b.repr (∑ i in s, a i • b i) =
      PiLp.toLp 2 (fun j => ∑ i in s, a i * (if j = i then 1 else 0 : 𝕜)) := by
  sorry
