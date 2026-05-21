import Mathlib

lemma Fin.subtype_fintype (n : ℕ) (p : Fin n → Prop) [DecidablePred p] :
    Fintype {i : Fin n // p i} := by
  classical
  refine Fintype.ofFinite ?_; infer_instance
