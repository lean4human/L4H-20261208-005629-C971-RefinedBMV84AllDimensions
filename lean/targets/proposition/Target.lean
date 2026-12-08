import Mathlib

open Matrix NormedSpace

/-- All ordered words with the given counts of the first and second letters. -/
def hagele84Words : ℕ → ℕ → List (List Bool)
  | 0, 0 => [[]]
  | 0, b + 1 => (hagele84Words 0 b).map (false :: ·)
  | a + 1, 0 => (hagele84Words a 0).map (true :: ·)
  | a + 1, b + 1 =>
      (hagele84Words a (b + 1)).map (true :: ·) ++
        (hagele84Words (a + 1) b).map (false :: ·)

/-- Evaluate the letters in their listed order, with true denoting the first matrix. -/
noncomputable def hagele84Eval {d : ℕ} (A B : Matrix (Fin d) (Fin d) ℂ) :
    List Bool → Matrix (Fin d) (Fin d) ℂ
  | [] => 1
  | true :: w => A * hagele84Eval A B w
  | false :: w => B * hagele84Eval A B w

/-- The real mean trace over the 495 words with counts (8,4). -/
noncomputable def hagele84MeanTrace {d : ℕ} (A B : Matrix (Fin d) (Fin d) ℂ) : ℝ :=
  ((hagele84Words 8 4).map fun w => (trace (hagele84Eval A B w)).re).sum / 495

/-- The lower inequality of Hägele's equation (1) at (8,4) in every finite size. -/
def Goal : Prop :=
  ∀ (d : ℕ) (H K : Matrix (Fin d) (Fin d) ℂ),
    0 < d → H.IsHermitian → K.IsHermitian →
      (trace (exp ((8 : ℝ) • H + (4 : ℝ) • K))).re ≤ hagele84MeanTrace (exp H) (exp K)

def wishpool_target_prop : Prop := Goal
