/- This proof artifact has been transpiled from the output of Lanyon's internal symbolic theorem-prover, 
which implements the axioms of IEEE-754 floating-point arithmetic as detailed in https://arxiv.org/abs/2503.13877. -/

import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Algebra.Order.Group.Unbundled.Abs
import Mathlib.Algebra.Order.Monoid.Unbundled.MinMax
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Analysis.SpecialFunctions.Pow.Real

set_option linter.unusedVariables false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedSimpArgs false
set_option maxHeartbeats 1000000

namespace es_vlasov_1x1v

structure Coordinates where
  x : Real
  vx : Real

structure State where
  f : Real
  Ex : Real

structure Parameters where
  q : Real
  m : Real

structure Flux where
  flux_f : Real
  flux_Ex : Real

structure Fluxes2D where
  xFlux : Flux
  vxFlux : Flux

noncomputable def xFluxExprs (C : Coordinates) (P : Parameters) (U : State) : Flux :=
  let x := C.x
  let vx := C.vx
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex

  {
    flux_f := (vx * f)
    flux_Ex := 0
  }

noncomputable def vxFluxExprs (C : Coordinates) (P : Parameters) (U : State) : Flux :=
  let x := C.x
  let vx := C.vx
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex

  {
    flux_f := (((q * Ex) * f) / m)
    flux_Ex := 0
  }

noncomputable def fluxes (C : Coordinates) (P : Parameters) (U : State) : Fluxes2D :=
  {
    xFlux := xFluxExprs C P U
    vxFlux := vxFluxExprs C P U
  }

structure WaveSpeed where
  mu1 : Real
  mu2 : Real

structure WaveSpeedEstimate2D where
  xWaveSpeed : WaveSpeed
  vxWaveSpeed : WaveSpeed

noncomputable def xWaveSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : WaveSpeed :=
  let x := C.x
  let vx := C.vx
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex

  {
    mu1 := vx
    mu2 := 0
  }

noncomputable def vxWaveSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : WaveSpeed :=
  let x := C.x
  let vx := C.vx
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex

  {
    mu1 := ((q * Ex) / m)
    mu2 := 0
  }

noncomputable def wavespeeds (C : Coordinates) (P : Parameters) (U : State) : WaveSpeedEstimate2D :=
  {
    xWaveSpeed := xWaveSpeedExprs C P U
    vxWaveSpeed := vxWaveSpeedExprs C P U
  }

structure StateGradient where
  d_f : Real
  d_Ex : Real

structure FluxJacobian where
  flux_f : StateGradient
  flux_Ex : StateGradient

structure FluxJacobians2D where
  xFluxJacobian : FluxJacobian
  vxFluxJacobian : FluxJacobian

noncomputable def xFluxJacobianExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobian :=
  let x := C.x
  let vx := C.vx
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex

  {
    flux_f :=
      {
        d_f := vx
        d_Ex := 0
      }
    flux_Ex :=
      {
        d_f := 0
        d_Ex := 0
      }
  }

noncomputable def vxFluxJacobianExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobian :=
  let x := C.x
  let vx := C.vx
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let expr1 := (m * m)
  {
    flux_f :=
      {
        d_f := ((m * (q * Ex)) / expr1)
        d_Ex := ((m * (q * f)) / expr1)
      }
    flux_Ex :=
      {
        d_f := 0
        d_Ex := 0
      }
  }

noncomputable def fluxJacobians (C : Coordinates) (P : Parameters) (U : State) : FluxJacobians2D :=
  {
    xFluxJacobian := xFluxJacobianExprs C P U
    vxFluxJacobian := vxFluxJacobianExprs C P U
  }

structure FluxJacobianEigen where
  lambda1 : Real
  lambda2 : Real

structure FluxJacobianEigendecomposition2D where
  xFluxJacobianEigen : FluxJacobianEigen
  vxFluxJacobianEigen : FluxJacobianEigen

noncomputable def xFluxJacobianEigenExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigen :=
  let x := C.x
  let vx := C.vx
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex

  {
    lambda1 := vx
    lambda2 := 0
  }

noncomputable def vxFluxJacobianEigenExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigen :=
  let x := C.x
  let vx := C.vx
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex

  {
    lambda1 := ((q * Ex) / m)
    lambda2 := 0
  }

noncomputable def fluxJacobianEigenvalues (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigendecomposition2D :=
  {
    xFluxJacobianEigen := xFluxJacobianEigenExprs C P U
    vxFluxJacobianEigen := vxFluxJacobianEigenExprs C P U
  }

theorem xHyperbolicity (C : Coordinates) (P : Parameters) (U : State) :
    (∃ r1 : Real, r1 = (xFluxJacobianEigenExprs C P U).lambda1) ∧
    (∃ r2 : Real, r2 = (xFluxJacobianEigenExprs C P U).lambda2) := by
  constructor
  . refine ⟨(xFluxJacobianEigenExprs C P U).lambda1, rfl⟩
  . refine ⟨(xFluxJacobianEigenExprs C P U).lambda2, rfl⟩

theorem vxHyperbolicity (C : Coordinates) (P : Parameters) (U : State) :
    (∃ r1 : Real, r1 = (vxFluxJacobianEigenExprs C P U).lambda1) ∧
    (∃ r2 : Real, r2 = (vxFluxJacobianEigenExprs C P U).lambda2) := by
  constructor
  . refine ⟨(vxFluxJacobianEigenExprs C P U).lambda1, rfl⟩
  . refine ⟨(vxFluxJacobianEigenExprs C P U).lambda2, rfl⟩

theorem xWaveStability (C : Coordinates) (P : Parameters) (U : State) :
    ((abs (xWaveSpeedExprs C P U).mu1) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda1)) ∧
    ((abs (xWaveSpeedExprs C P U).mu2) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda2)) := by
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs] <;> ring_nf
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs] <;> ring_nf

theorem vxWaveStability (C : Coordinates) (P : Parameters) (U : State) :
    ((abs (vxWaveSpeedExprs C P U).mu1) ≥ (abs (vxFluxJacobianEigenExprs C P U).lambda1)) ∧
    ((abs (vxWaveSpeedExprs C P U).mu2) ≥ (abs (vxFluxJacobianEigenExprs C P U).lambda2)) := by
  constructor
  . simp [vxWaveSpeedExprs, vxFluxJacobianEigenExprs] <;> ring_nf
  . simp [vxWaveSpeedExprs, vxFluxJacobianEigenExprs] <;> ring_nf

structure SpatialGradient where
  f_x : Real
  Ex_x : Real
  f_vx : Real
  Ex_vx : Real

structure DiffusiveFlux where
  diffusive_flux_f : Real
  diffusive_flux_Ex : Real

structure DiffusiveFluxes2D where
  xDiffusiveFlux : DiffusiveFlux
  vxDiffusiveFlux : DiffusiveFlux

noncomputable def xDiffusiveFluxExprs (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFlux :=
  let x := C.x
  let vx := C.vx
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let f_x := DU.f_x
  let Ex_x := DU.Ex_x
  let f_vx := DU.f_vx
  let Ex_vx := DU.Ex_vx

  {
    diffusive_flux_f := 0
    diffusive_flux_Ex := 0
  }

noncomputable def vxDiffusiveFluxExprs (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFlux :=
  let x := C.x
  let vx := C.vx
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let f_x := DU.f_x
  let Ex_x := DU.Ex_x
  let f_vx := DU.f_vx
  let Ex_vx := DU.Ex_vx

  {
    diffusive_flux_f := 0
    diffusive_flux_Ex := 0
  }

noncomputable def diffusiveFluxes (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFluxes2D :=
  {
    xDiffusiveFlux := xDiffusiveFluxExprs C P U DU
    vxDiffusiveFlux := vxDiffusiveFluxExprs C P U DU
  }

theorem xDiffusiveFluxConsistency (C : Coordinates) (U : State) (P : Parameters) :
    let DU : SpatialGradient :=
      {
        f_x := 0
        Ex_x := 0
        f_vx := 0
        Ex_vx := 0
      }
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_f) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_Ex) = 0 := by
  constructor
  . simp only [xDiffusiveFluxExprs] <;> ring_nf
  . simp only [xDiffusiveFluxExprs] <;> ring_nf

theorem vxDiffusiveFluxConsistency (C : Coordinates) (U : State) (P : Parameters) :
    let DU : SpatialGradient :=
      {
        f_x := 0
        Ex_x := 0
        f_vx := 0
        Ex_vx := 0
      }
    ((vxDiffusiveFluxExprs C P U DU).diffusive_flux_f) = 0 ∧
    ((vxDiffusiveFluxExprs C P U DU).diffusive_flux_Ex) = 0 := by
  constructor
  . simp only [vxDiffusiveFluxExprs] <;> ring_nf
  . simp only [vxDiffusiveFluxExprs] <;> ring_nf

structure Source where
  source_f : Real
  source_Ex : Real

noncomputable def SourceExprs (C : Coordinates) (P : Parameters) (U : State) : Source :=
  let x := C.x
  let vx := C.vx
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex

  {
    source_f := 0
    source_Ex := 0
  }

structure SourceSpeed where
  mu1 : Real
  mu2 : Real

noncomputable def SourceSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : SourceSpeed :=
  let x := C.x
  let vx := C.vx
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex

  {
    mu1 := 0
    mu2 := 0
  }

structure SourceJacobian where
  source_f : StateGradient
  source_Ex : StateGradient

noncomputable def SourceJacobianExprs (C : Coordinates) (P : Parameters) (U : State) : SourceJacobian :=
  let x := C.x
  let vx := C.vx
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex

  {
    source_f :=
      {
        d_f := 0
        d_Ex := 0
      }
    source_Ex :=
      {
        d_f := 0
        d_Ex := 0
      }
  }

structure SourceJacobianEigen where
  lambda1 : Real
  lambda2 : Real

noncomputable def SourceJacobianEigenExprs (C : Coordinates) (P : Parameters) (U : State) : SourceJacobianEigen :=
  let x := C.x
  let vx := C.vx
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex

  {
    lambda1 := 0
    lambda2 := 0
  }

theorem SourceHyperbolicity (C : Coordinates) (P : Parameters) (U : State) :
    (∃ r1 : Real, r1 = (SourceJacobianEigenExprs C P U).lambda1) ∧
    (∃ r2 : Real, r2 = (SourceJacobianEigenExprs C P U).lambda2) := by
  constructor
  . refine ⟨(SourceJacobianEigenExprs C P U).lambda1, rfl⟩
  . refine ⟨(SourceJacobianEigenExprs C P U).lambda2, rfl⟩

theorem SourceStability (C : Coordinates) (P : Parameters) (U : State) :
    ((abs (SourceSpeedExprs C P U).mu1) ≥ (abs (SourceJacobianEigenExprs C P U).lambda1)) ∧
    ((abs (SourceSpeedExprs C P U).mu2) ≥ (abs (SourceJacobianEigenExprs C P U).lambda2)) := by
  constructor
  . simp [SourceSpeedExprs, SourceJacobianEigenExprs] <;> ring_nf
  . simp [SourceSpeedExprs, SourceJacobianEigenExprs] <;> ring_nf

end es_vlasov_1x1v

namespace es_vlasov_1x1v_lax_friedrichs

open es_vlasov_1x1v

structure Wave where
  wave_f : Real
  wave_Ex : Real

structure WaveFamily where
  wave1 : Wave
  wave2 : Wave

structure Waves2D where
  xWaveFamily : WaveFamily
  vxWaveFamily : WaveFamily

noncomputable def xWaveFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let vx_L := CL.vx
  let vx_R := CR.vx
  let f_L := UL.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex_R := UR.Ex
  let q := P.q
  let m := P.m
  let expr1 := (f_R - f_L)
  let expr2 := (max (abs vx_L) (abs vx_R))
  let expr3 := (((vx_R * f_R) - (vx_L * f_L)) / expr2)
  let expr4 := (Ex_R - Ex_L)
  let expr5 := (0 - 0)
  let expr6 := (expr5 / expr2)
  let expr7 := (q * Ex_R)
  let expr8 := (q * Ex_L)
  let expr9 := (max (abs (expr8 / m)) (abs (expr7 / m)))
  let expr10 := ((((expr7 * f_R) / m) - ((expr8 * f_L) / m)) / expr9)
  let expr11 := (expr5 / expr9)
  {
    wave1 :=
      {
        wave_f := ((1 / 2 : Real) * (expr1 - expr3))
        wave_Ex := ((1 / 2 : Real) * (expr4 - expr6))
      }
    wave2 :=
      {
        wave_f := ((1 / 2 : Real) * (expr1 + expr3))
        wave_Ex := ((1 / 2 : Real) * (expr4 + expr6))
      }
  }

noncomputable def vxWaveFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let vx_L := CL.vx
  let vx_R := CR.vx
  let f_L := UL.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex_R := UR.Ex
  let q := P.q
  let m := P.m
  let expr1 := (f_R - f_L)
  let expr2 := (max (abs vx_L) (abs vx_R))
  let expr3 := (((vx_R * f_R) - (vx_L * f_L)) / expr2)
  let expr4 := (Ex_R - Ex_L)
  let expr5 := (0 - 0)
  let expr6 := (expr5 / expr2)
  let expr7 := (q * Ex_R)
  let expr8 := (q * Ex_L)
  let expr9 := (max (abs (expr8 / m)) (abs (expr7 / m)))
  let expr10 := ((((expr7 * f_R) / m) - ((expr8 * f_L) / m)) / expr9)
  let expr11 := (expr5 / expr9)
  {
    wave1 :=
      {
        wave_f := ((1 / 2 : Real) * (expr1 - expr10))
        wave_Ex := ((1 / 2 : Real) * (expr4 - expr11))
      }
    wave2 :=
      {
        wave_f := ((1 / 2 : Real) * (expr1 + expr10))
        wave_Ex := ((1 / 2 : Real) * (expr4 + expr11))
      }
  }

noncomputable def waves (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Waves2D :=
  {
    xWaveFamily := xWaveFamilyExprs CL CR UL UR P
    vxWaveFamily := vxWaveFamilyExprs CL CR UL UR P
  }

theorem xWaveConsistency (C : Coordinates) (U : State) (P : Parameters) :
    ((xWaveFamilyExprs C C U U P).wave1.wave_f) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_f) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_Ex) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_Ex) = 0 := by
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp

theorem vxWaveConsistency (C : Coordinates) (U : State) (P : Parameters) :
    ((vxWaveFamilyExprs C C U U P).wave1.wave_f) = 0 ∧
    ((vxWaveFamilyExprs C C U U P).wave2.wave_f) = 0 ∧
    ((vxWaveFamilyExprs C C U U P).wave1.wave_Ex) = 0 ∧
    ((vxWaveFamilyExprs C C U U P).wave2.wave_Ex) = 0 := by
  constructor
  . simp [vxWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [vxWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [vxWaveFamilyExprs] <;> ring_nf <;> field_simp
  . simp [vxWaveFamilyExprs] <;> ring_nf <;> field_simp

structure StateJump where
  jump_f : Real
  jump_Ex : Real

structure StateJumps2D where
  xStateJump : StateJump
  vxStateJump : StateJump

noncomputable def xStateJumpExprs (UL : State) (UR : State) : StateJump :=
  let f_L := UL.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex_R := UR.Ex
  {
    jump_f := f_R - f_L
    jump_Ex := Ex_R - Ex_L
  }

noncomputable def vxStateJumpExprs (UL : State) (UR : State) : StateJump :=
  let f_L := UL.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex_R := UR.Ex
  {
    jump_f := f_R - f_L
    jump_Ex := Ex_R - Ex_L
  }

noncomputable def stateJumps (UL : State) (UR : State) : StateJumps2D :=
  {
    xStateJump := xStateJumpExprs UL UR
    vxStateJump := vxStateJumpExprs UL UR
  }

structure WaveSum where
  wave_sum_f : Real
  wave_sum_Ex : Real

structure WaveSums2D where
  xWaveSum : WaveSum
  vxWaveSum : WaveSum

noncomputable def xWaveSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveSum :=
  {
    wave_sum_f := (xWaveFamilyExprs CL CR UL UR P).wave1.wave_f + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_f
    wave_sum_Ex := (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex
  }

noncomputable def vxWaveSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveSum :=
  {
    wave_sum_f := (vxWaveFamilyExprs CL CR UL UR P).wave1.wave_f + (vxWaveFamilyExprs CL CR UL UR P).wave2.wave_f
    wave_sum_Ex := (vxWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex + (vxWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex
  }

noncomputable def waveSums (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveSums2D :=
  {
    xWaveSum := xWaveSumExprs CL CR UL UR P
    vxWaveSum := vxWaveSumExprs CL CR UL UR P
  }

theorem xWaveJumpCondition (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) :
    ((xStateJumpExprs UL UR).jump_f = (xWaveSumExprs CL CR UL UR P).wave_sum_f) ∧
    ((xStateJumpExprs UL UR).jump_Ex = (xWaveSumExprs CL CR UL UR P).wave_sum_Ex) := by
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs] <;> (ring_nf)
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs] <;> (ring_nf)

theorem vxWaveJumpCondition (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) :
    ((vxStateJumpExprs UL UR).jump_f = (vxWaveSumExprs CL CR UL UR P).wave_sum_f) ∧
    ((vxStateJumpExprs UL UR).jump_Ex = (vxWaveSumExprs CL CR UL UR P).wave_sum_Ex) := by
  constructor
  . simp [vxStateJumpExprs, vxWaveSumExprs, vxWaveFamilyExprs] <;> (ring_nf)
  . simp [vxStateJumpExprs, vxWaveSumExprs, vxWaveFamilyExprs] <;> (ring_nf)

structure SpeedFamily where
  speed1 : Real
  speed2 : Real

structure Speeds2D where
  xSpeedFamily : SpeedFamily
  vxSpeedFamily : SpeedFamily

noncomputable def xSpeedFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : SpeedFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let vx_L := CL.vx
  let vx_R := CR.vx
  let f_L := UL.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex_R := UR.Ex
  let q := P.q
  let m := P.m
  let expr1 := (max (abs vx_L) (abs vx_R))
  let expr2 := (max (abs ((q * Ex_L) / m)) (abs ((q * Ex_R) / m)))
  {
    speed1 := (-(expr1))
    speed2 := expr1
  }

noncomputable def vxSpeedFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : SpeedFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let vx_L := CL.vx
  let vx_R := CR.vx
  let f_L := UL.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex_R := UR.Ex
  let q := P.q
  let m := P.m
  let expr1 := (max (abs vx_L) (abs vx_R))
  let expr2 := (max (abs ((q * Ex_L) / m)) (abs ((q * Ex_R) / m)))
  {
    speed1 := (-(expr2))
    speed2 := expr2
  }

noncomputable def speeds (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Speeds2D :=
  {
    xSpeedFamily := xSpeedFamilyExprs CL CR UL UR P
    vxSpeedFamily := vxSpeedFamilyExprs CL CR UL UR P
  }

structure Fluctuation where
  fluctuation_f : Real
  fluctuation_Ex : Real

structure Fluctuations2D where
  xFluctuation : Fluctuation
  vxFluctuation : Fluctuation

noncomputable def xLeftFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_f := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_f * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_f * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Ex := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0))
  }

noncomputable def vxLeftFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_f := 
      ((vxWaveFamilyExprs CL CR UL UR P).wave1.wave_f * (min (vxSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((vxWaveFamilyExprs CL CR UL UR P).wave2.wave_f * (min (vxSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Ex := 
      ((vxWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex * (min (vxSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((vxWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex * (min (vxSpeedFamilyExprs CL CR UL UR P).speed2 0))
  }

noncomputable def xRightFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_f := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_f * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_f * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Ex := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0))
  }

noncomputable def vxRightFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_f := 
      ((vxWaveFamilyExprs CL CR UL UR P).wave1.wave_f * (max (vxSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((vxWaveFamilyExprs CL CR UL UR P).wave2.wave_f * (max (vxSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Ex := 
      ((vxWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex * (max (vxSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((vxWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex * (max (vxSpeedFamilyExprs CL CR UL UR P).speed2 0))
  }

noncomputable def leftFluctuations (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuations2D :=
  {
    xFluctuation := xLeftFluctuationExprs CL CR UL UR P
    vxFluctuation := vxLeftFluctuationExprs CL CR UL UR P
  }

noncomputable def rightFluctuations (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuations2D :=
  {
    xFluctuation := xRightFluctuationExprs CL CR UL UR P
    vxFluctuation := vxRightFluctuationExprs CL CR UL UR P
  }

theorem xLeftFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((xLeftFluctuationExprs C C U U P).fluctuation_f) = 0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_Ex) = 0 := by
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp

theorem vxLeftFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((vxLeftFluctuationExprs C C U U P).fluctuation_f) = 0 ∧
    ((vxLeftFluctuationExprs C C U U P).fluctuation_Ex) = 0 := by
  constructor
  . simp [vxLeftFluctuationExprs, vxWaveFamilyExprs, vxSpeedFamilyExprs] <;> ring_nf <;> field_simp
  . simp [vxLeftFluctuationExprs, vxWaveFamilyExprs, vxSpeedFamilyExprs] <;> ring_nf <;> field_simp

theorem xRightFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((xRightFluctuationExprs C C U U P).fluctuation_f) = 0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_Ex) = 0 := by
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp

theorem vxRightFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((vxRightFluctuationExprs C C U U P).fluctuation_f) = 0 ∧
    ((vxRightFluctuationExprs C C U U P).fluctuation_Ex) = 0 := by
  constructor
  . simp [vxRightFluctuationExprs, vxWaveFamilyExprs, vxSpeedFamilyExprs] <;> ring_nf <;> field_simp
  . simp [vxRightFluctuationExprs, vxWaveFamilyExprs, vxSpeedFamilyExprs] <;> ring_nf <;> field_simp

structure FluxJump where
  flux_jump_f : Real
  flux_jump_Ex : Real

structure FluxJumps2D where
  xFluxJump : FluxJump
  vxFluxJump : FluxJump

noncomputable def xFluxJumpExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluxJump :=
  {
    flux_jump_f := (xFluxExprs CR P UR).flux_f - (xFluxExprs CL P UL).flux_f
    flux_jump_Ex := (xFluxExprs CR P UR).flux_Ex - (xFluxExprs CL P UL).flux_Ex
  }

noncomputable def vxFluxJumpExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluxJump :=
  {
    flux_jump_f := (vxFluxExprs CR P UR).flux_f - (vxFluxExprs CL P UL).flux_f
    flux_jump_Ex := (vxFluxExprs CR P UR).flux_Ex - (vxFluxExprs CL P UL).flux_Ex
  }

noncomputable def fluxJumps (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters): FluxJumps2D :=
  {
    xFluxJump := xFluxJumpExprs CL CR UL UR P
    vxFluxJump := vxFluxJumpExprs CL CR UL UR P
  }

structure FluctuationSum where
  fluctuation_sum_f : Real
  fluctuation_sum_Ex : Real

structure FluctuationSums2D where
  xFluctuationSum : FluctuationSum
  vxFluctuationSum : FluctuationSum

noncomputable def xFluctuationSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluctuationSum :=
  {
    fluctuation_sum_f := (xLeftFluctuationExprs CL CR UL UR P).fluctuation_f + (xRightFluctuationExprs CL CR UL UR P).fluctuation_f
    fluctuation_sum_Ex := (xLeftFluctuationExprs CL CR UL UR P).fluctuation_Ex + (xRightFluctuationExprs CL CR UL UR P).fluctuation_Ex
  }

noncomputable def vxFluctuationSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluctuationSum :=
  {
    fluctuation_sum_f := (vxLeftFluctuationExprs CL CR UL UR P).fluctuation_f + (vxRightFluctuationExprs CL CR UL UR P).fluctuation_f
    fluctuation_sum_Ex := (vxLeftFluctuationExprs CL CR UL UR P).fluctuation_Ex + (vxRightFluctuationExprs CL CR UL UR P).fluctuation_Ex
  }

noncomputable def fluctuationSums (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluctuationSums2D :=
  {
    xFluctuationSum := xFluctuationSumExprs CL CR UL UR P
    vxFluctuationSum := vxFluctuationSumExprs CL CR UL UR P
  }

lemma two_wave_flux_jump (sL sR J F w1 w2 : Real) (gap : sR - sL ≠ 0)
    (h1 : w1 = (1 / 2 : Real) * J + ((1 / 2 : Real) * ((sL + sR) * J) - F) / (sR - sL))
    (h2 : w2 = (1 / 2 : Real) * J - ((1 / 2 : Real) * ((sL + sR) * J) - F) / (sR - sL)) :
    F = w1 * sL + w2 * sR := by
  subst h1 h2
  field_simp
  ring

lemma Rinv_sym_gap (a : Real) : (a - -a)⁻¹ = (1 / 2 : Real) * a⁻¹ := by
  rw [show a - -a = 2 * a by ring, mul_inv]
  ring

theorem xFluxConservative (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) (SpeedGapNondegenerate : (
      let x_L := CL.x
      let x_R := CR.x
      let vx_L := CL.vx
      let vx_R := CR.vx
      let f_L := UL.f
      let f_R := UR.f
      let Ex_L := UL.Ex
      let Ex_R := UR.Ex
      let q := P.q
      let m := P.m
      let expr1 := (max (abs vx_L) (abs vx_R))
      let expr2 := (max (abs ((q * Ex_L) / m)) (abs ((q * Ex_R) / m)))
      (expr1 - (-(expr1)) ≠ 0))) :    ((xFluxJumpExprs CL CR UL UR P).flux_jump_f = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_f) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_Ex = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ex) := by 
    set sL := (xSpeedFamilyExprs CL CR UL UR P).speed1 with hsL
    set sR := (xSpeedFamilyExprs CL CR UL UR P).speed2 with hsR
    have gap : sR - sL ≠ 0 := by simpa only [hsL, hsR, xSpeedFamilyExprs]
      using SpeedGapNondegenerate
    have fluctuationSum : ∀ w1 w2 : ℝ,
      w1 * min sL 0 + w2 * min sR 0 + (w1 * max sL 0 + w2 * max sR 0)
      = w1 * sL + w2 * sR := by
      intro w1 w2
      linear_combination w1 * min_add_max sL 0 + w2 * min_add_max sR 0
    constructor
    . calc (xFluxJumpExprs CL CR UL UR P).flux_jump_f
        = (xWaveFamilyExprs CL CR UL UR P).wave1.wave_f * sL + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_f * sR :=
              two_wave_flux_jump sL sR (xStateJumpExprs UL UR).jump_f _ _ _ gap
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_f :=
                  (fluctuationSum _ _).symm
    . calc (xFluxJumpExprs CL CR UL UR P).flux_jump_Ex
        = (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex * sL + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex * sR :=
              two_wave_flux_jump sL sR (xStateJumpExprs UL UR).jump_Ex _ _ _ gap
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ex :=
                  (fluctuationSum _ _).symm

theorem vxFluxConservative (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) (SpeedGapNondegenerate : (
      let x_L := CL.x
      let x_R := CR.x
      let vx_L := CL.vx
      let vx_R := CR.vx
      let f_L := UL.f
      let f_R := UR.f
      let Ex_L := UL.Ex
      let Ex_R := UR.Ex
      let q := P.q
      let m := P.m
      let expr1 := (max (abs vx_L) (abs vx_R))
      let expr2 := (max (abs ((q * Ex_L) / m)) (abs ((q * Ex_R) / m)))
      (expr2 - (-(expr2)) ≠ 0))) :    ((vxFluxJumpExprs CL CR UL UR P).flux_jump_f = (vxFluctuationSumExprs CL CR UL UR P).fluctuation_sum_f) ∧
    ((vxFluxJumpExprs CL CR UL UR P).flux_jump_Ex = (vxFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ex) := by 
    set sL := (vxSpeedFamilyExprs CL CR UL UR P).speed1 with hsL
    set sR := (vxSpeedFamilyExprs CL CR UL UR P).speed2 with hsR
    have gap : sR - sL ≠ 0 := by simpa only [hsL, hsR, vxSpeedFamilyExprs]
      using SpeedGapNondegenerate
    have fluctuationSum : ∀ w1 w2 : ℝ,
      w1 * min sL 0 + w2 * min sR 0 + (w1 * max sL 0 + w2 * max sR 0)
      = w1 * sL + w2 * sR := by
      intro w1 w2
      linear_combination w1 * min_add_max sL 0 + w2 * min_add_max sR 0
    constructor
    . calc (vxFluxJumpExprs CL CR UL UR P).flux_jump_f
        = (vxWaveFamilyExprs CL CR UL UR P).wave1.wave_f * sL + (vxWaveFamilyExprs CL CR UL UR P).wave2.wave_f * sR :=
              two_wave_flux_jump sL sR (vxStateJumpExprs UL UR).jump_f _ _ _ gap
                (by simp only [hsL, hsR, vxWaveFamilyExprs, vxSpeedFamilyExprs, vxStateJumpExprs,
                      vxFluxJumpExprs, vxFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, vxWaveFamilyExprs, vxSpeedFamilyExprs, vxStateJumpExprs,
                      vxFluxJumpExprs, vxFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (vxFluctuationSumExprs CL CR UL UR P).fluctuation_sum_f :=
                  (fluctuationSum _ _).symm
    . calc (vxFluxJumpExprs CL CR UL UR P).flux_jump_Ex
        = (vxWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex * sL + (vxWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex * sR :=
              two_wave_flux_jump sL sR (vxStateJumpExprs UL UR).jump_Ex _ _ _ gap
                (by simp only [hsL, hsR, vxWaveFamilyExprs, vxSpeedFamilyExprs, vxStateJumpExprs,
                      vxFluxJumpExprs, vxFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, vxWaveFamilyExprs, vxSpeedFamilyExprs, vxStateJumpExprs,
                      vxFluxJumpExprs, vxFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (vxFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ex :=
                  (fluctuationSum _ _).symm

end es_vlasov_1x1v_lax_friedrichs

namespace es_vlasov_1x1v_minmod

open es_vlasov_1x1v

structure Reconstruction where
  reconstruction_f : Real
  reconstruction_Ex : Real

structure Reconstruction2D where
  xReconstruction : Reconstruction
  vxReconstruction : Reconstruction

noncomputable def xLeftReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
  let vx_L := CL.vx
  let vx := C.vx
  let vx_R := CR.vx
  let f_L := UL.f
  let f := U.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex := U.Ex
  let Ex_R := UR.Ex
  let q := P.q
  let m := P.m
  {
    reconstruction_f := (f - ((1 / 2 : Real) * ((max 0 (min (f - f_L) (f_R - f))) + (min 0 (max (f - f_L) (f_R - f))))))
    reconstruction_Ex := (Ex - ((1 / 2 : Real) * ((max 0 (min (Ex - Ex_L) (Ex_R - Ex))) + (min 0 (max (Ex - Ex_L) (Ex_R
      - Ex))))))
  }

noncomputable def vxLeftReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
  let vx_L := CL.vx
  let vx := C.vx
  let vx_R := CR.vx
  let f_L := UL.f
  let f := U.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex := U.Ex
  let Ex_R := UR.Ex
  let q := P.q
  let m := P.m
  {
    reconstruction_f := (f - ((1 / 2 : Real) * ((max 0 (min (f - f_L) (f_R - f))) + (min 0 (max (f - f_L) (f_R - f))))))
    reconstruction_Ex := (Ex - ((1 / 2 : Real) * ((max 0 (min (Ex - Ex_L) (Ex_R - Ex))) + (min 0 (max (Ex - Ex_L) (Ex_R
      - Ex))))))
  }

noncomputable def xRightReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
  let vx_L := CL.vx
  let vx := C.vx
  let vx_R := CR.vx
  let f_L := UL.f
  let f := U.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex := U.Ex
  let Ex_R := UR.Ex
  let q := P.q
  let m := P.m
  {
    reconstruction_f := (f + ((1 / 2 : Real) * ((max 0 (min (f - f_L) (f_R - f))) + (min 0 (max (f - f_L) (f_R - f))))))
    reconstruction_Ex := (Ex + ((1 / 2 : Real) * ((max 0 (min (Ex - Ex_L) (Ex_R - Ex))) + (min 0 (max (Ex - Ex_L) (Ex_R
      - Ex))))))
  }

noncomputable def vxRightReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
  let vx_L := CL.vx
  let vx := C.vx
  let vx_R := CR.vx
  let f_L := UL.f
  let f := U.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex := U.Ex
  let Ex_R := UR.Ex
  let q := P.q
  let m := P.m
  {
    reconstruction_f := (f + ((1 / 2 : Real) * ((max 0 (min (f - f_L) (f_R - f))) + (min 0 (max (f - f_L) (f_R - f))))))
    reconstruction_Ex := (Ex + ((1 / 2 : Real) * ((max 0 (min (Ex - Ex_L) (Ex_R - Ex))) + (min 0 (max (Ex - Ex_L) (Ex_R
      - Ex))))))
  }

noncomputable def leftReconstruction (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction2D :=
  {
    xReconstruction := xLeftReconstructionExprs CL C CR UL U UR P
    vxReconstruction := vxLeftReconstructionExprs CL C CR UL U UR P
  }

noncomputable def rightReconstruction (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction2D :=
  {
    xReconstruction := xRightReconstructionExprs CL C CR UL U UR P
    vxReconstruction := vxRightReconstructionExprs CL C CR UL U UR P
  }

theorem xLeftReconstructionConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((xLeftReconstructionExprs C C C U U U P).reconstruction_f) = U.f ∧
    ((xLeftReconstructionExprs C C C U U U P).reconstruction_Ex) = U.Ex := by
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp

theorem vxLeftReconstructionConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((vxLeftReconstructionExprs C C C U U U P).reconstruction_f) = U.f ∧
    ((vxLeftReconstructionExprs C C C U U U P).reconstruction_Ex) = U.Ex := by
  constructor
  . simp [vxLeftReconstructionExprs] <;> ring_nf <;> simp
  . simp [vxLeftReconstructionExprs] <;> ring_nf <;> simp

theorem xRightReconstructionConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((xRightReconstructionExprs C C C U U U P).reconstruction_f) = U.f ∧
    ((xRightReconstructionExprs C C C U U U P).reconstruction_Ex) = U.Ex := by
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp

theorem vxRightReconstructionConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((vxRightReconstructionExprs C C C U U U P).reconstruction_f) = U.f ∧
    ((vxRightReconstructionExprs C C C U U U P).reconstruction_Ex) = U.Ex := by
  constructor
  . simp [vxRightReconstructionExprs] <;> ring_nf <;> simp
  . simp [vxRightReconstructionExprs] <;> ring_nf <;> simp

theorem xLeftReconstructionLinearityPreservation (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (U : State) (P : Parameters) (D : Real) :
    let UL : State :=
      {
        f := U.f - D
        Ex := U.Ex - D
      }
    let UR : State :=
      {
        f := U.f + D
        Ex := U.Ex + D
      }
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_f) = U.f - ((1 / 2 : Real) * D) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = U.Ex - ((1 / 2 : Real) * D) := by
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp

theorem vxLeftReconstructionLinearityPreservation (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (U : State) (P : Parameters) (D : Real) :
    let UL : State :=
      {
        f := U.f - D
        Ex := U.Ex - D
      }
    let UR : State :=
      {
        f := U.f + D
        Ex := U.Ex + D
      }
    ((vxLeftReconstructionExprs CL C CR UL U UR P).reconstruction_f) = U.f - ((1 / 2 : Real) * D) ∧
    ((vxLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = U.Ex - ((1 / 2 : Real) * D) := by
  constructor
  . simp [vxLeftReconstructionExprs] <;> ring_nf <;> simp
  . simp [vxLeftReconstructionExprs] <;> ring_nf <;> simp

theorem xRightReconstructionLinearityPreservation (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (U : State) (P : Parameters) (D : Real) :
    let UL : State :=
      {
        f := U.f - D
        Ex := U.Ex - D
      }
    let UR : State :=
      {
        f := U.f + D
        Ex := U.Ex + D
      }
    ((xRightReconstructionExprs CL C CR UL U UR P).reconstruction_f) = U.f + ((1 / 2 : Real) * D) ∧
    ((xRightReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = U.Ex + ((1 / 2 : Real) * D) := by
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp

theorem vxRightReconstructionLinearityPreservation (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (U : State) (P : Parameters) (D : Real) :
    let UL : State :=
      {
        f := U.f - D
        Ex := U.Ex - D
      }
    let UR : State :=
      {
        f := U.f + D
        Ex := U.Ex + D
      }
    ((vxRightReconstructionExprs CL C CR UL U UR P).reconstruction_f) = U.f + ((1 / 2 : Real) * D) ∧
    ((vxRightReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = U.Ex + ((1 / 2 : Real) * D) := by
  constructor
  . simp [vxRightReconstructionExprs] <;> ring_nf <;> simp
  . simp [vxRightReconstructionExprs] <;> ring_nf <;> simp

theorem xReconstructionSymmetric (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) :
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_f) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_f) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_Ex) := by
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith

theorem vxReconstructionSymmetric (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) :
    ((vxLeftReconstructionExprs CL C CR UL U UR P).reconstruction_f) = ((vxRightReconstructionExprs CR C CL UR U UL P).reconstruction_f) ∧
    ((vxLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = ((vxRightReconstructionExprs CR C CL UR U UL P).reconstruction_Ex) := by
  constructor
  . simp [vxLeftReconstructionExprs, vxRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  . simp [vxLeftReconstructionExprs, vxRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith

end es_vlasov_1x1v_minmod

namespace es_vlasov_1x1v_ssp_rk3

open es_vlasov_1x1v

structure Stage where
  stage_f : Real
  stage_Ex : Real

structure StageFamily where
  stage1 : Stage
  stage2 : Stage
  stage3 : Stage

structure Stages2D where
  xStageFamily : StageFamily
  vxStageFamily : StageFamily
  sourceStageFamily : StageFamily

noncomputable def xStageFamilyExprs (C0 : Coordinates) (C1 : Coordinates) (C2 : Coordinates)
    (U0 : State) (U1 : State) (U2 : State) (U0_RHS : State) (U1_RHS : State) (U2_RHS : State)
    (P : Parameters) (dt : Real) : StageFamily :=  let x0 := C0.x
  let x1 := C1.x
  let x2 := C2.x
  let vx0 := C0.vx
  let vx1 := C1.vx
  let vx2 := C2.vx
  let f0 := U0.f
  let f1 := U1.f
  let f2 := U2.f
  let Ex0 := U0.Ex
  let Ex1 := U1.Ex
  let Ex2 := U2.Ex
  let f0_rhs := U0_RHS.f
  let f1_rhs := U1_RHS.f
  let f2_rhs := U2_RHS.f
  let Ex0_rhs := U0_RHS.Ex
  let Ex1_rhs := U1_RHS.Ex
  let Ex2_rhs := U2_RHS.Ex
  let q := P.q
  let m := P.m
  {
    stage1 :=
      {
        stage_f := (f0 + (dt * f0_rhs))
        stage_Ex := (Ex0 + (dt * Ex0_rhs))
      }
    stage2 :=
      {
        stage_f := (((3 / 4 : Real) * f0) + ((1 / 4 : Real) * (f1 + (dt * f1_rhs))))
        stage_Ex := (((3 / 4 : Real) * Ex0) + ((1 / 4 : Real) * (Ex1 + (dt * Ex1_rhs))))
      }
    stage3 :=
      {
        stage_f := (((1 / 3) * f0) + ((2 / 3) * (f2 + (dt * f2_rhs))))
        stage_Ex := (((1 / 3) * Ex0) + ((2 / 3) * (Ex2 + (dt * Ex2_rhs))))
      }
  }

noncomputable def vxStageFamilyExprs (C0 : Coordinates) (C1 : Coordinates) (C2 : Coordinates)
    (U0 : State) (U1 : State) (U2 : State) (U0_RHS : State) (U1_RHS : State) (U2_RHS : State)
    (P : Parameters) (dt : Real) : StageFamily :=  let x0 := C0.x
  let x1 := C1.x
  let x2 := C2.x
  let vx0 := C0.vx
  let vx1 := C1.vx
  let vx2 := C2.vx
  let f0 := U0.f
  let f1 := U1.f
  let f2 := U2.f
  let Ex0 := U0.Ex
  let Ex1 := U1.Ex
  let Ex2 := U2.Ex
  let f0_rhs := U0_RHS.f
  let f1_rhs := U1_RHS.f
  let f2_rhs := U2_RHS.f
  let Ex0_rhs := U0_RHS.Ex
  let Ex1_rhs := U1_RHS.Ex
  let Ex2_rhs := U2_RHS.Ex
  let q := P.q
  let m := P.m
  {
    stage1 :=
      {
        stage_f := (f0 + (dt * f0_rhs))
        stage_Ex := (Ex0 + (dt * Ex0_rhs))
      }
    stage2 :=
      {
        stage_f := (((3 / 4 : Real) * f0) + ((1 / 4 : Real) * (f1 + (dt * f1_rhs))))
        stage_Ex := (((3 / 4 : Real) * Ex0) + ((1 / 4 : Real) * (Ex1 + (dt * Ex1_rhs))))
      }
    stage3 :=
      {
        stage_f := (((1 / 3) * f0) + ((2 / 3) * (f2 + (dt * f2_rhs))))
        stage_Ex := (((1 / 3) * Ex0) + ((2 / 3) * (Ex2 + (dt * Ex2_rhs))))
      }
  }

noncomputable def sourceStageFamilyExprs (C0 : Coordinates) (C1 : Coordinates) (C2 : Coordinates)
    (U0 : State) (U1 : State) (U2 : State) (U0_RHS : State) (U1_RHS : State) (U2_RHS : State)
    (P : Parameters) (dt : Real) : StageFamily :=  let x0 := C0.x
  let x1 := C1.x
  let x2 := C2.x
  let vx0 := C0.vx
  let vx1 := C1.vx
  let vx2 := C2.vx
  let f0 := U0.f
  let f1 := U1.f
  let f2 := U2.f
  let Ex0 := U0.Ex
  let Ex1 := U1.Ex
  let Ex2 := U2.Ex
  let f0_rhs := U0_RHS.f
  let f1_rhs := U1_RHS.f
  let f2_rhs := U2_RHS.f
  let Ex0_rhs := U0_RHS.Ex
  let Ex1_rhs := U1_RHS.Ex
  let Ex2_rhs := U2_RHS.Ex
  let q := P.q
  let m := P.m
  {
    stage1 :=
      {
        stage_f := (f0 + (dt * f0_rhs))
        stage_Ex := (Ex0 + (dt * Ex0_rhs))
      }
    stage2 :=
      {
        stage_f := (((3 / 4 : Real) * f0) + ((1 / 4 : Real) * (f1 + (dt * f1_rhs))))
        stage_Ex := (((3 / 4 : Real) * Ex0) + ((1 / 4 : Real) * (Ex1 + (dt * Ex1_rhs))))
      }
    stage3 :=
      {
        stage_f := (((1 / 3) * f0) + ((2 / 3) * (f2 + (dt * f2_rhs))))
        stage_Ex := (((1 / 3) * Ex0) + ((2 / 3) * (Ex2 + (dt * Ex2_rhs))))
      }
  }

noncomputable def stages (C0 : Coordinates) (C1 : Coordinates) (C2 : Coordinates) (U0 : State) (U1 : State) (U2 : State)
    (U0_RHS : State) (U1_RHS : State) (U2_RHS : State)
    (P : Parameters) (dt : Real) : Stages2D :=
  {
    xStageFamily := xStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt
    vxStageFamily := vxStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt
    sourceStageFamily := sourceStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt
  }

theorem xStageConsistency (C : Coordinates) (U : State) (U_RHS : State) (P : Parameters) :
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_f) = U.f ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_f) = U.f ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_f) = U.f ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Ex) = U.Ex ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Ex) = U.Ex ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Ex) = U.Ex := by
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  . simp [xStageFamilyExprs] <;> ring_nf

theorem vxStageConsistency (C : Coordinates) (U : State) (U_RHS : State) (P : Parameters) :
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_f) = U.f ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_f) = U.f ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_f) = U.f ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Ex) = U.Ex ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Ex) = U.Ex ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Ex) = U.Ex := by
  constructor
  . simp [vxStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vxStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vxStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vxStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vxStageFamilyExprs] <;> ring_nf
  . simp [vxStageFamilyExprs] <;> ring_nf

theorem sourceStageConsistency (C : Coordinates) (U : State) (U_RHS : State) (P : Parameters) :
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_f) = U.f ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_f) = U.f ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_f) = U.f ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Ex) = U.Ex ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Ex) = U.Ex ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Ex) = U.Ex := by
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  . simp [sourceStageFamilyExprs] <;> ring_nf

theorem xStageEquilibriumPreservation (C : Coordinates) (U : State) (P : Parameters) (dt : Real) :
    let U_RHS : State :=
      {
        f := 0
        Ex := 0
      }
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_f) = U.f ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_f) = U.f ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_f) = U.f ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Ex) = U.Ex ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Ex) = U.Ex ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Ex) = U.Ex := by
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  . simp [xStageFamilyExprs] <;> ring_nf

theorem vxStageEquilibriumPreservation (C : Coordinates) (U : State) (P : Parameters) (dt : Real) :
    let U_RHS : State :=
      {
        f := 0
        Ex := 0
      }
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_f) = U.f ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_f) = U.f ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_f) = U.f ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Ex) = U.Ex ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Ex) = U.Ex ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Ex) = U.Ex := by
  constructor
  . simp [vxStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vxStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vxStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vxStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vxStageFamilyExprs] <;> ring_nf
  . simp [vxStageFamilyExprs] <;> ring_nf

theorem sourceStageEquilibriumPreservation (C : Coordinates) (U : State) (P : Parameters) (dt : Real) :
    let U_RHS : State :=
      {
        f := 0
        Ex := 0
      }
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_f) = U.f ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_f) = U.f ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_f) = U.f ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Ex) = U.Ex ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Ex) = U.Ex ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Ex) = U.Ex := by
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  . simp [sourceStageFamilyExprs] <;> ring_nf

end es_vlasov_1x1v_ssp_rk3