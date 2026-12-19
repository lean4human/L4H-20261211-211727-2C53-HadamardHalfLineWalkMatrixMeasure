import Target

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  rcases h with ⟨_, _, w, _, _, _, _, hq0, hq1, _, _⟩
  have h1 := hq1 1
  rw [hq0 1] at h1
  let R : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℝ :=
    fun a b => (if a.1 = 0 then (1 / Real.sqrt 2 : ℝ) else 0) *
      (if a.2 = 0 then (1 / Real.sqrt 2 : ℝ) else 0)
  let Q : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℝ :=
    fun a b => (w 1 a b).eval 1
  have h1' : (1 : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℝ) = R * Q := by
    simpa [R, Q] using h1
  have h2 := congrFun (congrFun h1' ((1 : Fin 2), (1 : Fin 2))) ((1 : Fin 2), (1 : Fin 2))
  rw [Matrix.one_apply_eq, Matrix.mul_apply] at h2
  simp [R] at h2
