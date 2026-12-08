-- trureturing-ref: 5946c2135a8058501e3e5253290a7f766ae1443c
import Target
import D5.S3.Quantum.Analysis.RefinedBMV84

open Matrix NormedSpace

private theorem hagele84Words_eq :
    ∀ a b : ℕ, hagele84Words a b = RefinedBMV.balancedWords a b
  | 0, 0 => by rw [hagele84Words, RefinedBMV.balancedWords]
  | 0, b + 1 => by
      rw [hagele84Words, RefinedBMV.balancedWords, hagele84Words_eq 0 b]
  | a + 1, 0 => by
      rw [hagele84Words, RefinedBMV.balancedWords, hagele84Words_eq a 0]
  | a + 1, b + 1 => by
      rw [hagele84Words, RefinedBMV.balancedWords,
        hagele84Words_eq a (b + 1), hagele84Words_eq (a + 1) b]

private theorem hagele84Eval_eq {d : ℕ} (A B : Matrix (Fin d) (Fin d) ℂ) :
    ∀ w : List Bool, hagele84Eval A B w = RefinedBMV.evalWord A B w
  | [] => rfl
  | true :: w => by rw [hagele84Eval, RefinedBMV.evalWord, hagele84Eval_eq A B w]
  | false :: w => by rw [hagele84Eval, RefinedBMV.evalWord, hagele84Eval_eq A B w]

theorem wishpool_solution : wishpool_target_prop := by
  intro d H K _ hH hK
  unfold hagele84MeanTrace
  simp only [hagele84Words_eq, hagele84Eval_eq]
  apply (le_div_iff₀ (by norm_num : (0 : ℝ) < 495)).2
  rw [mul_comm]
  -- This theorem composes product_bound84 with the dyadic trace-power comparison.
  exact RefinedBMV.exponential_bound84 H K hH hK
