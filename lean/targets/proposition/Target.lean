import Mathlib

def wishpool_target_prop : Prop :=
  ∀ d : ℕ, 2 < d →
    let factor := fun (word : ℕ → Fin d) (offset length : ℕ) =>
      List.ofFn (fun i : Fin length => word (offset + i.val))
    let regularDirective := fun (directive : ℕ → Fin d) (runStart : ℕ → ℕ) =>
      runStart 0 = 0 ∧
        (∀ k : ℕ, runStart k < runStart (k + 1)) ∧
        (∀ k i : ℕ, runStart k ≤ i → i < runStart (k + 1) →
          (directive i).val = k % d)
    let shortestPalindrome := fun (seed palindrome : List (Fin d)) =>
      let extendsSeed := fun (candidate : List (Fin d)) =>
        ∃ suffix : List (Fin d), candidate = seed ++ suffix
      palindrome.reverse = palindrome ∧ extendsSeed palindrome ∧
        (∀ candidate : List (Fin d),
          candidate.reverse = candidate → extendsSeed candidate →
          palindrome.length ≤ candidate.length)
    let fractionalPower := fun (word : ℕ → Fin d) (offset period length : ℕ) =>
      0 < period ∧ period ≤ length ∧
        (∀ i : ℕ, i + period < length → word (offset + i) = word (offset + i + period))
    let iceAdmits := fun (word : ℕ → Fin d) (exponent : ℚ) =>
      ∀ minBaseLength : ℕ, ∃ period length : ℕ,
        minBaseLength ≤ period ∧ fractionalPower word 0 period length ∧
          (length : ℚ) / (period : ℚ) = exponent
    let dioAdmits := fun (word : ℕ → Fin d) (threshold : ℝ) =>
      ∀ minPrefixLength : ℕ, ∃ offset period length : ℕ,
        minPrefixLength ≤ offset + length ∧ fractionalPower word offset period length ∧
          threshold ≤ ((offset + length : ℕ) : ℝ) / ((offset + period : ℕ) : ℝ)
    ∃ (directive word : ℕ → Fin d) (runStart : ℕ → ℕ)
        (central : ℕ → List (Fin d)) (standard : ℕ → Fin d),
      regularDirective directive runStart ∧ central 0 = [] ∧
        (∀ k : ℕ, shortestPalindrome (central k ++ [directive k]) (central (k + 1))) ∧
        (∀ k : ℕ, factor standard 0 (central k).length = central k) ∧
        (∀ block : List (Fin d),
          (∃ offset : ℕ, factor word offset block.length = block) ↔
          (∃ offset : ℕ, factor standard offset block.length = block)) ∧
        (¬ ∃ offset period : ℕ, 0 < period ∧
          ∀ i : ℕ, offset ≤ i → word (i + period) = word i) ∧
        (∃ bound : ℚ, ∀ exponent : ℚ, iceAdmits word exponent → exponent ≤ bound) ∧
        (∀ threshold : ℝ, dioAdmits word threshold)
