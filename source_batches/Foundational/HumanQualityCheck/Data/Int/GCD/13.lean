import Mathlib

theorem xgcdAux_snd_snd_eq_of_t_eq {r r' : ℕ} {s1 t s1' t' s2 s2' : ℤ} :
    (Nat.xgcdAux r s1 t r' s1' t').2.2 = (Nat.xgcdAux r s2 t r' s2' t').2.2 := by
  induction r, s1, t, r', s1', t' using Nat.xgcdAux.induct generalizing s2 s2'
  case case1 =>
    simp
  case case2 k s t r' s' t' ih =>
    rw [Nat.xgcdAux, Nat.xgcdAux]
    apply ih

lemma Nat.gcdB_add_right (x y z : ℕ) :
    Nat.gcdB x (y + z * x) = Nat.gcdB x y := by
  by_cases h : x = 0
  · simp [h]
  · unfold gcdB xgcd
    rw [xgcdAux_rec (Nat.pos_of_ne_zero h)]
    rw [xgcdAux_rec (Nat.pos_of_ne_zero h)]
    rw [Nat.add_mul_mod_self_right]
    simp only [mul_zero, sub_zero]
    apply xgcdAux_snd_snd_eq_of_t_eq
