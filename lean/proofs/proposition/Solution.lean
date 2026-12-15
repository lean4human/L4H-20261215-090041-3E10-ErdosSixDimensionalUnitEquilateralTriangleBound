import Target

noncomputable def e3e10v (i : Fin 6) : EuclideanSpace ℝ (Fin 6) :=
  EuclideanSpace.single i (Real.sqrt (1 / 2))

theorem e3e10_dist {i j : Fin 6} (h : i ≠ j) : dist (e3e10v i) (e3e10v j) = 1 := by
  rw [dist_eq_norm]
  have hsq : ‖e3e10v i - e3e10v j‖ ^ 2 = 1 := by
    rw [@norm_sub_sq_real]
    have h2 : Real.sqrt (1 / 2) ^ 2 = 1 / 2 := Real.sq_sqrt (by norm_num)
    simp [e3e10v, PiLp.norm_single, EuclideanSpace.inner_single_left, h, h2]
    norm_num
  rw [← Real.sqrt_sq (norm_nonneg _), hsq, Real.sqrt_one]

theorem e3e10_inj : Function.Injective e3e10v := by
  intro i j hij
  by_contra hne
  have := congrArg (fun v : EuclideanSpace ℝ (Fin 6) => v i) hij
  simp [e3e10v, PiLp.single_apply, hne] at this

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  have hcard : (Finset.univ.image e3e10v).card = 3 * 2 := by
    rw [Finset.card_image_of_injective _ e3e10_inj]
    simp
  have hcount : erdosUnitTriangleCount (Finset.univ.image e3e10v) = 20 := by
    unfold erdosUnitTriangleCount
    rw [Finset.filter_true_of_mem]
    · rw [Finset.card_powersetCard, Finset.card_image_of_injective _ e3e10_inj]
      simp [Nat.choose]
    · intro T hT a ha b hb hab
      have hsub := (Finset.mem_powersetCard.mp hT).1
      obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp (hsub ha)
      obtain ⟨j, -, rfl⟩ := Finset.mem_image.mp (hsub hb)
      exact e3e10_dist (fun hij => hab (by rw [hij]))
  have := h 2 _ (by norm_num) hcard
  rw [hcount] at this
  norm_num at this
