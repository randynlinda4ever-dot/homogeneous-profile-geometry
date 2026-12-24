import HPGOrderedTopN

#check HPGFiniteN.topNOrdered
#check HPGFiniteN.orderedAnchors
#check HPGFiniteN.orderedAnchors_size
#check HPGFiniteN.orderedAnchors_optimal
#check HPGFiniteN.exact_minimum_distance_for_ordered_schedule

#print axioms HPGFiniteN.topNOrdered
#print axioms HPGFiniteN.orderedAnchors
#print axioms HPGFiniteN.exact_minimum_distance_for_ordered_schedule

example :
    HPGFiniteN.topNOrdered (fun _ : Nat => 1) 1 [7, 3, 5] = {7} := by
  decide