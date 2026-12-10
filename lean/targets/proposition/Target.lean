import Mathlib

def DalfoFiolReyes24Target.SectorReach (N : ℕ) (a b : ZMod N) (r : ℕ)
    (z : ZMod N) : Prop :=
  ∃ m n : ℕ, m + n ≤ r ∧
    (z = (m : ZMod N) * a + (n : ZMod N) * b ∨
     z = -(m : ZMod N) * a + (n : ZMod N) * b ∨
     z = (m : ZMod N) * a - (n : ZMod N) * b)

def DalfoFiolReyes24Target.order (k : ℕ) : ℕ := (k - 1) * (k + 4) + (k + 2)

def DalfoFiolReyes24Target.stepB (k : ℕ) : ZMod (DalfoFiolReyes24Target.order k) :=
  -(k + 4 : ℕ)

def DalfoFiolReyes24Target.sector (k r : ℕ)
    (z : ZMod (DalfoFiolReyes24Target.order k)) : Prop :=
  DalfoFiolReyes24Target.SectorReach (DalfoFiolReyes24Target.order k) 1
    (DalfoFiolReyes24Target.stepB k) r z

def DalfoFiolReyes24Target.latticeFirst (k : ℕ) : ℤ × ℤ := ((k : ℤ) + 2, 1 - (k : ℤ))

def DalfoFiolReyes24Target.latticeSecond (k : ℕ) : ℤ × ℤ := (2, (k : ℤ))

def DalfoFiolReyes24Target.integerKernel (k : ℕ) : Set (ℤ × ℤ) :=
  {p | (((p.1 : ZMod (DalfoFiolReyes24Target.order k)) +
    p.2 * DalfoFiolReyes24Target.stepB k) : ZMod (DalfoFiolReyes24Target.order k)) = 0}

def DalfoFiolReyes24Target.generatedLattice (k : ℕ) : Set (ℤ × ℤ) :=
  {p | ∃ s t : ℤ, p =
    (s * (DalfoFiolReyes24Target.latticeFirst k).1 +
      t * (DalfoFiolReyes24Target.latticeSecond k).1,
     s * (DalfoFiolReyes24Target.latticeFirst k).2 +
      t * (DalfoFiolReyes24Target.latticeSecond k).2)}

def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 1 ≤ k →
    DalfoFiolReyes24Target.order k = k ^ 2 + 4 * k - 2 ∧
    (DalfoFiolReyes24Target.latticeFirst k).1 *
        (DalfoFiolReyes24Target.latticeSecond k).2 -
      (DalfoFiolReyes24Target.latticeSecond k).1 *
        (DalfoFiolReyes24Target.latticeFirst k).2 =
        (DalfoFiolReyes24Target.order k : ℤ) ∧
    DalfoFiolReyes24Target.integerKernel k = DalfoFiolReyes24Target.generatedLattice k ∧
    (∀ z : ZMod (DalfoFiolReyes24Target.order k), DalfoFiolReyes24Target.sector k k z) ∧
    (∃ z : ZMod (DalfoFiolReyes24Target.order k), ¬ DalfoFiolReyes24Target.sector k (k - 1) z) ∧
    (1 : ZMod (DalfoFiolReyes24Target.order k)) ≠ 0 ∧
    DalfoFiolReyes24Target.stepB k ≠ 0 ∧
    ∀ z : ZMod (DalfoFiolReyes24Target.order k),
      ({z + 1, z + DalfoFiolReyes24Target.stepB k} :
        Finset (ZMod (DalfoFiolReyes24Target.order k))).card = 2
