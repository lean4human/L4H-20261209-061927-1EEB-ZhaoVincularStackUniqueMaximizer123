import Mathlib.Data.List.Permutation
import Mathlib.Data.Finset.Card

/-- A stack word, read from top to bottom, contains 1-23 when
the second and third entries of an increasing triple are adjacent. -/
def Zhao419.contains (stack : List Nat) : Prop :=
  ∃ i : Fin stack.length, ∃ j : Fin stack.length,
    i.val < j.val ∧ j.val + 1 < stack.length ∧
      stack[i.val]! < stack[j.val]! ∧ stack[j.val]! < stack[j.val + 1]!

instance (stack : List Nat) : Decidable (Zhao419.contains stack) := by
  unfold Zhao419.contains
  infer_instance

/-- Return the emitted entries and the new stack after pushing the next entry.
If the proposed stack contains the pattern, pop its top and retry. -/
def Zhao419.push (x : Nat) : List Nat → List Nat × List Nat
  | [] => ([], [x])
  | top :: rest =>
    if Zhao419.contains (x :: top :: rest) then
      let pushed := Zhao419.push x rest
      (top :: pushed.1, pushed.2)
    else ([], x :: top :: rest)

/-- Read the input from left to right, then drain the stack. -/
def Zhao419.process : List Nat → List Nat → List Nat
  | [], stack => stack
  | x :: input, stack =>
    let pushed := Zhao419.push x stack
    pushed.1 ++ Zhao419.process input pushed.2

def Zhao419.sc (input : List Nat) : List Nat :=
  Zhao419.process input []

def Zhao419.isPerm (n : Nat) (word : List Nat) : Prop :=
  word.Perm (List.range' 1 n)

instance (n : Nat) (word : List Nat) : Decidable (Zhao419.isPerm n word) := by
  unfold Zhao419.isPerm
  infer_instance

/-- The number of preimages of the output among the permutations of 1 through n. -/
def Zhao419.fiberSize (n : Nat) (output : List Nat) : Nat :=
  let inputs := (List.range' 1 n).permutations'
  ((inputs.filter fun input => Zhao419.sc input == output).toFinset).card

def Zhao419.candidate (n : Nat) : List Nat :=
  (List.range' 1 (n - 1)).reverse ++ [n]

/-- Zhao, arXiv:2410.17057v1, §4.1.4, Conjecture 4.19, first sentence. -/
def wishpool_target_prop : Prop :=
  ∀ n : Nat, 2 ≤ n →
    Zhao419.isPerm n (Zhao419.candidate n) ∧
      ∀ output, Zhao419.isPerm n output → output ≠ Zhao419.candidate n →
        Zhao419.fiberSize n output < Zhao419.fiberSize n (Zhao419.candidate n)
