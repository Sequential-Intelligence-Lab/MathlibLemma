import Mathlib

open Metric Filter Topology

variable {X Y : Type*} [MetricSpace X] [MetricSpace Y]

theorem equicontinuous_of_uniform_limit
    {F : ℕ → X → Y} {f : X → Y}
    (h_unif : TendstoUniformly F f atTop)
    (h_cont : Continuous f)
    (h_cont_F : ∀ n, Continuous (F n))
    : Equicontinuous F := by
  rw [Equicontinuous]
  intro x
  rw [Metric.equicontinuousAt_iff]
  intro ε hε

  have eps_div_3_pos : 0 < ε / 3 := by linarith
  have hN' : ∀ᶠ n in atTop, ∀ x : X, dist (f x) (F n x) < ε / 3 :=
    (Metric.tendstoUniformly_iff.mp h_unif) (ε / 3) eps_div_3_pos
  rcases (Filter.eventually_atTop.1 hN') with ⟨N, hN⟩
  obtain ⟨δf, hδf_pos, hδf⟩ := Metric.continuous_iff.mp h_cont x (ε / 3) eps_div_3_pos

  classical
  have hcontFn : ∀ n, ∃ δ > 0, ∀ y, dist y x < δ → dist (F n x) (F n y) < ε := by
    intro n
    rcases Metric.continuous_iff.mp (h_cont_F n) x ε hε with ⟨δ, hδpos, hδ⟩
    refine ⟨δ, hδpos, ?_⟩
    intro y hy
    simpa [dist_comm] using hδ y hy
  let δn : ℕ → ℝ := fun n => Classical.choose (hcontFn n)
  have hδn_pos : ∀ n, 0 < δn n := fun n => (Classical.choose_spec (hcontFn n)).1
  have hδn : ∀ n, ∀ y, dist y x < δn n → dist (F n x) (F n y) < ε :=
    fun n => (Classical.choose_spec (hcontFn n)).2

  let finite_head := Finset.range N
  by_cases hN0 : N = 0
  · subst hN0
    refine ⟨δf, hδf_pos, ?_⟩
    intro y hy n
    have hn : (0 : ℕ) ≤ n := Nat.zero_le n
    calc
      dist (F n x) (F n y)
          ≤ dist (F n x) (f x) + dist (f x) (f y) + dist (f y) (F n y) :=
            dist_triangle4 _ _ _ _
      _ < ε / 3 + ε / 3 + ε / 3 := by
          apply add_lt_add (add_lt_add ?_ ?_) ?_
          · simpa [dist_comm] using hN n hn x
          · simpa [dist_comm] using hδf y hy
          · simpa [dist_comm] using hN n hn y
      _ = ε := by ring
  ·
    have hNpos : 0 < N := Nat.pos_of_ne_zero hN0
    have hne_head : finite_head.Nonempty := by
      refine ⟨0, ?_⟩
      simpa [finite_head] using (Finset.mem_range.2 hNpos)
    have hne_image : (finite_head.image δn).Nonempty := hne_head.image δn
    let δmin : ℝ := (finite_head.image δn).min' hne_image
    have hδmin_pos : 0 < δmin := by
      have hmem : δmin ∈ finite_head.image δn := by
        simpa [δmin] using (Finset.min'_mem (s := finite_head.image δn) (H := hne_image))
      rcases Finset.mem_image.1 hmem with ⟨k, hk, hkδ⟩
      simpa [hkδ] using hδn_pos k
    let δ : ℝ := min δf δmin
    have hδ_pos : 0 < δ := lt_min hδf_pos hδmin_pos
    refine ⟨δ, hδ_pos, ?_⟩
    intro y hy n
    by_cases hn : n < N
    ·
      have hnmem : n ∈ finite_head := Finset.mem_range.mpr hn
      have hδ_le_δmin : δ ≤ δmin := min_le_right _ _
      have hδmin_le_δn : δmin ≤ δn n := by
        have hx : δn n ∈ finite_head.image δn := Finset.mem_image.2 ⟨n, hnmem, rfl⟩
        have hLeast := (Finset.isLeast_min' (s := finite_head.image δn) (H := hne_image))
        simpa [δmin] using (hLeast.2 hx)
      have hy' : dist y x < δn n := lt_of_lt_of_le hy (le_trans hδ_le_δmin hδmin_le_δn)
      exact hδn n y hy'
    ·
      push_neg at hn
      have hy_f : dist y x < δf := lt_of_lt_of_le hy (min_le_left _ _)
      calc
        dist (F n x) (F n y)
            ≤ dist (F n x) (f x) + dist (f x) (f y) + dist (f y) (F n y) :=
              dist_triangle4 _ _ _ _
        _ < ε / 3 + ε / 3 + ε / 3 := by
            apply add_lt_add (add_lt_add ?_ ?_) ?_
            · simpa [dist_comm] using hN n hn x
            · simpa [dist_comm] using hδf y hy_f
            · simpa [dist_comm] using hN n hn y
        _ = ε := by ring

-- 46. A lemma on uniform equicontinuity of Bernstein approximations for fixed `f`
open scoped Topology

abbrev I : Type := unitInterval



lemma bernsteinApproximation_equicontinuous
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (f : C(I, E)) :
    Equicontinuous (fun n : ℕ => (bernsteinApproximation n f : I → E)) := by
    refine
      equicontinuous_of_uniform_limit (X := I) (Y := E)
        (F := fun n : ℕ => (bernsteinApproximation n f : I → E)) (f := fun x => f x)
        ?_ ?_ ?_
    ·
      have ht : Tendsto (fun n => bernsteinApproximation n f) atTop (𝓝 f) :=
        bernsteinApproximation_uniform f
      simpa using
        (ContinuousMap.tendsto_iff_tendstoUniformly (F := fun n => bernsteinApproximation n f)
            (p := atTop) (f := f)).1 ht
    · simpa using (f.continuous)
    · intro n
      simpa using ((bernsteinApproximation n f).continuous)
