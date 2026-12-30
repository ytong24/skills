import Queue

/-! Runs the inputs, and compares the queue with a plain list on random operations. -/

def parseOp (w : String) : Op := if w == "-" then .pop else .push (w.drop 1).toString.toNat!

def Answer.text : Answer → String
  | .ok => "ok" | .full => "full" | .empty => "empty" | .value x => toString x

def runInput (line : String) : IO Unit := do
  match (line.splitOn "|").map (·.trimAscii.toString) with
  | [name, slots, ops, expected] =>
    let answers := (Queue.new slots.toNat!).run ((ops.splitOn " ").map parseOp)
    let actual := " ".intercalate (answers.map Answer.text)
    IO.println s!"{if actual == expected then "ok  " else "FAIL"} {name}: expected {expected}, actual {actual}"
  | _ => return

/-- A list of random operations: half of them push, half of them pop. -/
def randomOps (length : Nat) : IO (List Op) :=
  (List.range length).mapM fun _ => do
    let r ← IO.rand 0 1
    let x ← IO.rand 0 99
    return if r ≤ 1 then .push x else .pop

def main (args : List String) : IO Unit := do
  for line in ← IO.FS.lines args.head! do runInput line
  let mut same := 0
  for _ in [0:1000] do
    let n ← IO.rand 1 8
    let ops ← randomOps 30
    if (Queue.new n).run ops == listRun n [] ops then same := same + 1
  IO.println s!"random: {same} of 1000 lists of operations give the same answers"
