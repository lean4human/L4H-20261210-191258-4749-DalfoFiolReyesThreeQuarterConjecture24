-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Arith.Covering.ThreeQuarterCirculantConjecture24Refutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  refine D5.S3.Arith.Covering.ThreeQuarterCirculantConjecture24Refutation.result ?_
  intro k hk
  obtain ⟨horder, hdet, hkernel, hcover, _, _, _, hdegree⟩ := h k hk
  exact ⟨horder, hdet, hkernel, hcover,
    D5.S3.Arith.Covering.ThreeQuarterCirculantConjecture.sector_radius_lower k hk,
    hdegree⟩
