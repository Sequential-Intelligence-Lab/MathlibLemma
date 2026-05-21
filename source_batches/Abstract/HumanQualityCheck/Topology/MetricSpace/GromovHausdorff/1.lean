import Mathlib

/-- If two compact metric spaces have Gromov-Hausdorff distance strictly less than `ε`,
then their diameters differ by at most `2 * ε`. -/
lemma GromovHausdorff.abs_diam_sub_le_of_ghDist_le
    {X Y : Type*} [MetricSpace X] [CompactSpace X] [Nonempty X]
    [MetricSpace Y] [CompactSpace Y] [Nonempty Y]
    {ε : ℝ} (hε : 0 ≤ ε)
    (h : GromovHausdorff.ghDist X Y ≤ ε) :
    |Metric.diam (Set.univ : Set X) - Metric.diam (Set.univ : Set Y)| ≤ 2 * ε := by
  classical
  let Φ : X → OptimalGHCoupling X Y := optimalGHInjl X Y
  let Ψ : Y → OptimalGHCoupling X Y := optimalGHInjr X Y
  have IΦ : Isometry Φ := isometry_optimalGHInjl X Y
  have IΨ : Isometry Ψ := isometry_optimalGHInjr X Y

  have hdiamΦ : Metric.diam (Set.range Φ) = Metric.diam (Set.univ : Set X) := by
    simpa [Φ] using IΦ.diam_range
  have hdiamΨ : Metric.diam (Set.range Ψ) = Metric.diam (Set.univ : Set Y) := by
    simpa [Ψ] using IΨ.diam_range

  have habs :
      |Metric.diam (Set.range Φ) - Metric.diam (Set.range Ψ)| ≤
        2 * Metric.hausdorffDist (Set.range Φ) (Set.range Ψ) := by
    set s : Set (OptimalGHCoupling X Y) := Set.range Φ
    set t : Set (OptimalGHCoupling X Y) := Set.range Ψ
    have hs : s.Nonempty := by
      simpa [s] using (Set.range_nonempty Φ)
    have ht : t.Nonempty := by
      simpa [t] using (Set.range_nonempty Ψ)
    have bs : Bornology.IsBounded s := (isCompact_range IΦ.continuous).isBounded
    have bt : Bornology.IsBounded t := (isCompact_range IΨ.continuous).isBounded
    have fin : EMetric.hausdorffEdist s t ≠ ⊤ :=
      Metric.hausdorffEdist_ne_top_of_nonempty_of_bounded (s := s) (t := t) hs ht bs bt

    have hst_le : Metric.diam s ≤ Metric.diam t + 2 * Metric.hausdorffDist s t := by
      refine le_of_forall_pos_le_add ?_
      intro δ hδ
      have hδ2 : 0 < δ / 2 := half_pos hδ
      have Hlt : Metric.hausdorffDist s t < Metric.hausdorffDist s t + δ / 2 :=
        lt_add_of_pos_right _ hδ2
      refine Metric.diam_le_of_forall_dist_le_of_nonempty hs (C := Metric.diam t +
        2 * Metric.hausdorffDist s t + δ) ?_
      intro x hx y hy
      rcases Metric.exists_dist_lt_of_hausdorffDist_lt (s := s) (t := t) (x := x) hx Hlt fin with
        ⟨x', hx', hxx'⟩
      rcases Metric.exists_dist_lt_of_hausdorffDist_lt (s := s) (t := t) (x := y) hy Hlt fin with
        ⟨y', hy', hyy'⟩
      have hxy : dist x y ≤ dist x x' + dist x' y' + dist y' y := by
        calc
          dist x y ≤ dist x x' + dist x' y := dist_triangle _ _ _
          _ ≤ dist x x' + (dist x' y' + dist y' y) := by
            gcongr
            exact dist_triangle _ _ _
          _ = dist x x' + dist x' y' + dist y' y := by
            ac_rfl
      have hx' : dist x' y' ≤ Metric.diam t :=
        Metric.dist_le_diam_of_mem bt hx' hy'
      have hxx'le : dist x x' ≤ Metric.hausdorffDist s t + δ / 2 := le_of_lt hxx'
      have hyy'le : dist y' y ≤ Metric.hausdorffDist s t + δ / 2 := by
        simpa [dist_comm] using le_of_lt hyy'
      have : dist x y ≤ Metric.diam t + 2 * Metric.hausdorffDist s t + δ := by
        have : dist x y ≤ Metric.diam t + (Metric.hausdorffDist s t + δ / 2) +
            (Metric.hausdorffDist s t + δ / 2) := by
          linarith [hxy, hx', hxx'le, hyy'le]
        nlinarith
      simpa [two_mul, add_assoc, add_left_comm, add_comm, mul_add, add_mul] using this

    have hts_le : Metric.diam t ≤ Metric.diam s + 2 * Metric.hausdorffDist s t := by
      have fin' : EMetric.hausdorffEdist t s ≠ ⊤ := by
        simpa [EMetric.hausdorffEdist_comm] using fin
      have hs' : Bornology.IsBounded t := bt
      have ht' : Bornology.IsBounded s := bs
      have hsne : t.Nonempty := ht
      have htne : s.Nonempty := hs
      refine le_of_forall_pos_le_add ?_
      intro δ hδ
      have hδ2 : 0 < δ / 2 := half_pos hδ
      have Hlt : Metric.hausdorffDist t s < Metric.hausdorffDist t s + δ / 2 :=
        lt_add_of_pos_right _ hδ2
      refine Metric.diam_le_of_forall_dist_le_of_nonempty hsne (C := Metric.diam s +
        2 * Metric.hausdorffDist s t + δ) ?_
      intro x hx y hy
      rcases Metric.exists_dist_lt_of_hausdorffDist_lt (s := t) (t := s) (x := x) hx Hlt fin' with
        ⟨x', hx', hxx'⟩
      rcases Metric.exists_dist_lt_of_hausdorffDist_lt (s := t) (t := s) (x := y) hy Hlt fin' with
        ⟨y', hy', hyy'⟩
      have hxy : dist x y ≤ dist x x' + dist x' y' + dist y' y := by
        calc
          dist x y ≤ dist x x' + dist x' y := dist_triangle _ _ _
          _ ≤ dist x x' + (dist x' y' + dist y' y) := by
            gcongr
            exact dist_triangle _ _ _
          _ = dist x x' + dist x' y' + dist y' y := by
            ac_rfl
      have hx'' : dist x' y' ≤ Metric.diam s :=
        Metric.dist_le_diam_of_mem ht' hx' hy'
      have hxx'le : dist x x' ≤ Metric.hausdorffDist s t + δ / 2 := by
        simpa [Metric.hausdorffDist_comm] using le_of_lt hxx'
      have hyy'le : dist y' y ≤ Metric.hausdorffDist s t + δ / 2 := by
        simpa [Metric.hausdorffDist_comm, dist_comm] using le_of_lt hyy'
      have : dist x y ≤ Metric.diam s + 2 * Metric.hausdorffDist s t + δ := by
        have : dist x y ≤ Metric.diam s + (Metric.hausdorffDist s t + δ / 2) +
            (Metric.hausdorffDist s t + δ / 2) := by
          linarith [hxy, hx'', hxx'le, hyy'le]
        nlinarith
      simpa [two_mul, add_assoc, add_left_comm, add_comm, mul_add, add_mul] using this

    have hst_sub : Metric.diam s - Metric.diam t ≤ 2 * Metric.hausdorffDist s t := by
      have : Metric.diam s ≤ 2 * Metric.hausdorffDist s t + Metric.diam t := by
        simpa [add_comm, add_left_comm, add_assoc] using hst_le
      exact (sub_le_iff_le_add).2 this
    have hts_sub : Metric.diam t - Metric.diam s ≤ 2 * Metric.hausdorffDist s t := by
      have : Metric.diam t ≤ 2 * Metric.hausdorffDist s t + Metric.diam s := by
        simpa [add_comm, add_left_comm, add_assoc] using hts_le
      exact (sub_le_iff_le_add).2 this

    simpa [s, t] using (abs_sub_le_iff.2 ⟨hst_sub, hts_sub⟩)

  have habs' :
      |Metric.diam (Set.univ : Set X) - Metric.diam (Set.univ : Set Y)| ≤
        2 * Metric.hausdorffDist (Set.range Φ) (Set.range Ψ) := by
    simpa [hdiamΦ, hdiamΨ] using habs

  have hhd : Metric.hausdorffDist (Set.range Φ) (Set.range Ψ) ≤ ε := by
    have : Metric.hausdorffDist (Set.range Φ) (Set.range Ψ) = GromovHausdorff.ghDist X Y := by
      simpa [Φ, Ψ] using (GromovHausdorff.hausdorffDist_optimal (X := X) (Y := Y))
    simpa [this] using h
  refine habs'.trans ?_
  have : 2 * Metric.hausdorffDist (Set.range Φ) (Set.range Ψ) ≤ 2 * ε := by
    nlinarith [hhd, hε]
  simpa [two_mul] using this
