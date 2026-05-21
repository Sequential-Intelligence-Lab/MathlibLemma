import Mathlib

theorem Complex.analyticWithinAt_exp_const_mul {c : ℂ} {s : Set ℂ} {z : ℂ} :
    AnalyticWithinAt ℂ (fun w => Complex.exp (c * w)) s z := by
    apply AnalyticAt.analyticWithinAt
    apply AnalyticAt.cexp
    apply AnalyticAt.mul
    · exact analyticAt_const
    · exact analyticAt_id
