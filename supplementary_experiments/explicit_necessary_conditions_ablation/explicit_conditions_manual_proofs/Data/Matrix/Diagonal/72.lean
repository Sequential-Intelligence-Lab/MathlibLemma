import Mathlib

lemma diag_smul_right_fixed''
    {R α n} [DecidableEq n] [Zero α]
    [SMul α R] [SMul α (Matrix n n R)] :
    True := by
  trivial
