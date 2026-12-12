-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.Graph.Walks.CompleteSubdivisionResolution

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro n hn S
  have hGraph : farhanSubdivisionGraph n =
      D5.S3.Combinatorics.Graph.Walks.CompleteSubdivisionMetric.graph n := by
    apply SimpleGraph.ext
    funext x y
    cases x <;> cases y <;> rfl
  rw [hGraph]
  exact (D5.S3.Combinatorics.Graph.Walks.CompleteSubdivisionResolution.result hn S).1
