/-! A queue with a fixed number of slots, and the proof that it gives the same answers as a plain list. -/

inductive Op where
  | push (x : Nat)
  | pop
deriving Repr

inductive Answer where
  | ok
  | full
  | empty
  | value (x : Nat)
deriving Repr, DecidableEq

/-! ## The queue (steps 1 to 3) -/

/-- Step 1: the slots, the position of the oldest value, and the number of values. -/
structure Queue where
  slots : Array Nat
  head : Nat
  count : Nat
deriving Repr

namespace Queue

/-- A new queue with `n` slots. -/
def new (n : Nat) : Queue := { slots := Array.replicate n 0, head := 0, count := 0 }

def step (q : Queue) : Op → Answer × Queue
  -- Step 2
  | .push x =>
    if q.count < q.slots.size then
      let slot := (q.head + q.count) % q.slots.size
      (.ok, { q with slots := q.slots.set! slot x, count := q.count + 1 })
    else (.full, q)
  -- Step 3
  | .pop =>
    if q.count = 0 then (.empty, q)
    else (.value q.slots[q.head]!, { q with head := (q.head + 1) % q.slots.size, count := q.count - 1 })

def run (q : Queue) : List Op → List Answer
  | [] => []
  | op :: ops => (q.step op).1 :: (q.step op).2.run ops

end Queue

/-! ## The plain list -/

def listStep (n : Nat) (l : List Nat) : Op → Answer × List Nat
  | .push x => if l.length < n then (.ok, l ++ [x]) else (.full, l)
  | .pop => match l with
    | [] => (.empty, [])
    | x :: rest => (.value x, rest)

def listRun (n : Nat) (l : List Nat) : List Op → List Answer
  | [] => []
  | op :: ops => (listStep n l op).1 :: listRun n (listStep n l op).2 ops

/-! ## The proof (step 4) -/

/-- What holds for a queue in use. -/
structure Valid (q : Queue) : Prop where
  /-- `head` is one of the slots. -/
  head_lt : q.head < q.slots.size
  /-- There are never more values than slots. -/
  count_le : q.count ≤ q.slots.size
  /-- The slot at `head` holds the oldest value. -/
  oldest : 0 < q.count

theorem push_valid (q : Queue) (x : Nat) (h : Valid q) : Valid (q.step (.push x)).2 := by
  have ⟨h1, h2, h3⟩ := h
  simp only [Queue.step]
  split
  · constructor <;> simp <;> omega
  · exact h

theorem pop_answer (q : Queue) (h : Valid q) : (q.step .pop).1 = .value q.slots[q.head]! := by
  have := h.oldest
  simp only [Queue.step]
  split
  · omega
  · rfl

/-- Claim C1: the queue gives the same answers as a plain list. -/
theorem same_answers (n : Nat) (ops : List Op) (h : Valid (Queue.new n)) :
    (Queue.new n).run ops = listRun n [] ops := by
  induction ops with
  | nil => rfl
  | cons op ops ih =>
    have := h.oldest
    simp_all [Queue.new]
