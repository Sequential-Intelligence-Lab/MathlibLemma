import Mathlib

variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma MulAction.stabilizer_le_of_smul_eq
    [Group G] [MulAction G α] {a b : α} {g x : G}
    (h : g • a = b) (hx : x ∈ MulAction.stabilizer G b) :
    g⁻¹ * x * g ∈ MulAction.stabilizer G a := by
  -- unfold membership in the stabilizer
  change (g⁻¹ * x * g) • a = a
  -- x fixes b
  have hx' : x • b = b := by
    simpa [MulAction.mem_stabilizer_iff] using hx
  -- express a in terms of b using h
  have hb : g⁻¹ • b = a := by
    simpa [h] using (inv_smul_smul g a)
  -- compute the action of the conjugate on a
  calc
    (g⁻¹ * x * g) • a
        = g⁻¹ • (x • (g • a)) := by
            simp [mul_assoc, smul_smul]
    _   = g⁻¹ • (x • b) := by
            simpa [h]
    _   = g⁻¹ • b := by
            simp [hx']
    _   = a := hb
