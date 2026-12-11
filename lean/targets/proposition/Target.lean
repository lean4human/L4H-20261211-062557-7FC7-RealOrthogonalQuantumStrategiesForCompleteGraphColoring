import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (n m : ℕ) (p : ℝ), 2 ≤ m → m < n → 0 < p → p < 1 →
    let orthonormalColumns := fun {d r : ℕ} (M : Fin d → Fin r → ℂ) =>
      ∀ j k : Fin r,
        Finset.univ.sum (fun i : Fin d => star (M i j) * M i k) =
          if j = k then 1 else 0
    let isStrategy := fun {dA dB : ℕ} (ψ : Fin dA → Fin dB → ℂ)
        (A : Fin n → Fin dA → Fin dA → ℂ) (B : Fin n → Fin dB → Fin dB → ℂ) =>
      (Finset.univ.sum fun i : Fin dA =>
        Finset.univ.sum fun j : Fin dB => Complex.normSq (ψ i j)) = 1 ∧
      (∀ x : Fin n, orthonormalColumns (A x)) ∧
      (∀ y : Fin n, orthonormalColumns (B y))
    let sameEntanglement := fun {dA dB : ℕ} (ψ : Fin dA → Fin dB → ℂ) =>
      ∃ (r : ℕ) (weights : Fin r → ℝ) (left : Fin dA → Fin r → ℂ)
        (right : Fin dB → Fin r → ℂ),
        (∀ k : Fin r, 0 ≤ weights k) ∧ Finset.univ.sum weights = 1 ∧
        orthonormalColumns left ∧ orthonormalColumns right ∧
        (∀ (i : Fin dA) (j : Fin dB),
          ψ i j = Finset.univ.sum (fun k : Fin r =>
            Complex.ofReal (Real.sqrt (weights k)) * left i k * right j k)) ∧
        -(Finset.univ.sum fun k : Fin r => weights k * Real.log (weights k)) /
          Real.log 2 = Real.log (m : ℝ) / Real.log 2
    let value := fun {dA dB : ℕ} (ψ : Fin dA → Fin dB → ℂ)
        (A : Fin n → Fin dA → Fin dA → ℂ) (B : Fin n → Fin dB → Fin dB → ℂ)
        (colorA : Fin n → Fin dA → Fin m) (colorB : Fin n → Fin dB → Fin m) =>
      Finset.univ.sum fun x : Fin n =>
        Finset.univ.sum fun y : Fin n =>
          (if x = y then p / (n : ℝ) else (1 - p) / ((n : ℝ) * ((n : ℝ) - 1))) *
            (Finset.univ.sum fun i : Fin dA =>
              Finset.univ.sum fun j : Fin dB =>
                if (x = y) ↔ (colorA x i = colorB y j) then
                  Complex.normSq (Finset.univ.sum fun u : Fin dA =>
                    Finset.univ.sum fun v : Fin dB => A x i u * B y j v * ψ u v)
                else 0)
    ∃ (dA dB : ℕ) (ψ : Fin dA → Fin dB → ℂ)
      (A : Fin n → Fin dA → Fin dA → ℂ) (B : Fin n → Fin dB → Fin dB → ℂ)
      (colorA : Fin n → Fin dA → Fin m) (colorB : Fin n → Fin dB → Fin m),
      isStrategy ψ A B ∧ sameEntanglement ψ ∧
      (∀ (x : Fin n) (i j : Fin dA), (A x i j).im = 0) ∧
      (∀ (y : Fin n) (i j : Fin dB), (B y i j).im = 0) ∧
      ∀ (eA eB : ℕ) (φ : Fin eA → Fin eB → ℂ)
        (U : Fin n → Fin eA → Fin eA → ℂ) (V : Fin n → Fin eB → Fin eB → ℂ)
        (colorU : Fin n → Fin eA → Fin m) (colorV : Fin n → Fin eB → Fin m),
        isStrategy φ U V → value φ U V colorU colorV ≤ value ψ A B colorA colorB
