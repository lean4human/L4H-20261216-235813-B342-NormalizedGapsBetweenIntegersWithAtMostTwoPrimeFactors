import Mathlib

def wishpool_target_prop : Prop :=
  let u := Nat.nth (fun n : ℕ => 0 < n ∧ ArithmeticFunction.cardFactors n ≤ 2)
  Filter.atTop.limsup
    (fun k : ℕ =>
      (((u (k + 1) : ℝ) - (u k : ℝ)) / Real.log ((k : ℝ) + 1) : EReal)) = ⊤
