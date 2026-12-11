import Mathlib

def wishpool_target_prop : Prop :=
  let scale : ℝ := 1 / Real.sqrt 2
  let leftCoin : Matrix (Fin 2) (Fin 2) ℝ := fun a b =>
    if a = 0 then 0 else if b = 0 then scale else -scale
  let rightCoin : Matrix (Fin 2) (Fin 2) ℝ := fun a _ =>
    if a = 0 then scale else 0
  let transitionBlock (coin : Matrix (Fin 2) (Fin 2) ℝ) :
      Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℝ :=
    fun a b => coin a.1 b.1 * coin a.2 b.2
  let leftBlock := transitionBlock leftCoin
  let rightBlock := transitionBlock rightCoin
  ∃ (μ : MeasureTheory.Measure ℝ)
      (weight : ℝ → Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℝ)
      (polynomials : ℕ → Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) (Polynomial ℝ)),
    let q (n : ℕ) (x : ℝ) : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℝ :=
      fun a b => (polynomials n a b).eval x
    let moment (k : ℕ) : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℝ :=
      fun a b => MeasureTheory.integral μ (fun x : ℝ => x ^ k * weight x a b)
    let hankel (m : ℕ) :
        Matrix (Fin (m + 1) × (Fin 2 × Fin 2)) (Fin (m + 1) × (Fin 2 × Fin 2)) ℝ :=
      fun a b => moment ((a.1 : ℕ) + (b.1 : ℕ)) a.2 b.2
    MeasureTheory.IsFiniteMeasure μ ∧
    μ {x : ℝ | ¬ (weight x).PosSemidef} = 0 ∧
    (∀ (k : ℕ) (a b : Fin 2 × Fin 2),
      MeasureTheory.Integrable (fun x : ℝ => x ^ k * weight x a b) μ) ∧
    (∀ m : ℕ, (hankel m).PosDef) ∧
    (∀ x : ℝ, q 0 x = 1) ∧
    (∀ x : ℝ, x • q 0 x = rightBlock * q 1 x) ∧
    (∀ (n : ℕ) (x : ℝ),
      x • q (n + 1) x = rightBlock * q (n + 2) x + leftBlock * q n x) ∧
    (∀ i j : ℕ, i ≠ j →
      (fun a b => MeasureTheory.integral μ
        (fun x : ℝ => (q i x * weight x * (q j x).transpose) a b)) =
        (0 : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℝ))
