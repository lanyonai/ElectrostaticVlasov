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

namespace es_vlasov_1x1v_p2_modal_dg

open es_vlasov_1x1v

structure ModalState where
  dg_state_f_0 : Real
  dg_state_f_1 : Real
  dg_state_f_2 : Real
  dg_state_f_3 : Real
  dg_state_f_4 : Real
  dg_state_f_5 : Real
  dg_state_f_6 : Real
  dg_state_f_7 : Real
  dg_state_f_8 : Real
  dg_state_Ex_0 : Real
  dg_state_Ex_1 : Real
  dg_state_Ex_2 : Real
  dg_state_Ex_3 : Real
  dg_state_Ex_4 : Real
  dg_state_Ex_5 : Real
  dg_state_Ex_6 : Real
  dg_state_Ex_7 : Real
  dg_state_Ex_8 : Real

structure ModalBasis where
  dg_basis_0 : Real
  dg_basis_1 : Real
  dg_basis_2 : Real

structure ModalBasis2D where
  xModalBasis : ModalBasis
  vxModalBasis : ModalBasis

noncomputable def xModalBasisExprs (xi : Real) : ModalBasis :=
  {
    dg_basis_0 := 1
    dg_basis_1 := xi
    dg_basis_2 := ((1 / 2 : Real) * ((3 * xi * xi) - 1))
  }

noncomputable def vxModalBasisExprs (eta : Real) : ModalBasis :=
  {
    dg_basis_0 := 1
    dg_basis_1 := eta
    dg_basis_2 := ((1 / 2 : Real) * ((3 * eta * eta) - 1))
  }

noncomputable def modalBasis (xi : Real) (eta : Real) : ModalBasis2D :=
  {
    xModalBasis := xModalBasisExprs xi
    vxModalBasis := vxModalBasisExprs eta
  }

structure ModalReconstruction where
  dg_reconstruction_f : Real
  dg_reconstruction_Ex : Real

structure ModalReconstruction2D where
  xModalReconstruction : ModalReconstruction
  vxModalReconstruction : ModalReconstruction

noncomputable def xLeftModalReconstructionExprs (xi : Real) (eta : Real) (C : Coordinates) (P : Parameters)
    (U_DG : ModalState) : ModalReconstruction :=
  let x := C.x
  let vx := C.vx
  let f_0 := U_DG.dg_state_f_0
  let f_1 := U_DG.dg_state_f_1
  let f_2 := U_DG.dg_state_f_2
  let f_3 := U_DG.dg_state_f_3
  let f_4 := U_DG.dg_state_f_4
  let f_5 := U_DG.dg_state_f_5
  let f_6 := U_DG.dg_state_f_6
  let f_7 := U_DG.dg_state_f_7
  let f_8 := U_DG.dg_state_f_8
  let Ex_0 := U_DG.dg_state_Ex_0
  let Ex_1 := U_DG.dg_state_Ex_1
  let Ex_2 := U_DG.dg_state_Ex_2
  let Ex_3 := U_DG.dg_state_Ex_3
  let Ex_4 := U_DG.dg_state_Ex_4
  let Ex_5 := U_DG.dg_state_Ex_5
  let Ex_6 := U_DG.dg_state_Ex_6
  let Ex_7 := U_DG.dg_state_Ex_7
  let Ex_8 := U_DG.dg_state_Ex_8
  let q := P.q
  let m := P.m
  {
    dg_reconstruction_f := (((f_0 - f_1) + f_2) + (eta * ((f_3 - f_4) + f_5)) + (((1 / 2 : Real) * ((3 * eta * eta) -
      1)) * ((f_6 - f_7) + f_8)))
    dg_reconstruction_Ex := (((Ex_0 - Ex_1) + Ex_2) + (eta * ((Ex_3 - Ex_4) + Ex_5)) + (((1 / 2 : Real) * ((3 * eta *
      eta) - 1)) * ((Ex_6 - Ex_7) + Ex_8)))
  }

noncomputable def vxLeftModalReconstructionExprs (xi : Real) (eta : Real) (C : Coordinates) (P : Parameters)
    (U_DG : ModalState) : ModalReconstruction :=
  let x := C.x
  let vx := C.vx
  let f_0 := U_DG.dg_state_f_0
  let f_1 := U_DG.dg_state_f_1
  let f_2 := U_DG.dg_state_f_2
  let f_3 := U_DG.dg_state_f_3
  let f_4 := U_DG.dg_state_f_4
  let f_5 := U_DG.dg_state_f_5
  let f_6 := U_DG.dg_state_f_6
  let f_7 := U_DG.dg_state_f_7
  let f_8 := U_DG.dg_state_f_8
  let Ex_0 := U_DG.dg_state_Ex_0
  let Ex_1 := U_DG.dg_state_Ex_1
  let Ex_2 := U_DG.dg_state_Ex_2
  let Ex_3 := U_DG.dg_state_Ex_3
  let Ex_4 := U_DG.dg_state_Ex_4
  let Ex_5 := U_DG.dg_state_Ex_5
  let Ex_6 := U_DG.dg_state_Ex_6
  let Ex_7 := U_DG.dg_state_Ex_7
  let Ex_8 := U_DG.dg_state_Ex_8
  let q := P.q
  let m := P.m
  {
    dg_reconstruction_f := (((f_0 - f_3) + f_6) + (xi * ((f_1 - f_4) + f_7)) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) *
      ((f_2 - f_5) + f_8)))
    dg_reconstruction_Ex := (((Ex_0 - Ex_3) + Ex_6) + (xi * ((Ex_1 - Ex_4) + Ex_7)) + (((1 / 2 : Real) * ((3 * xi * xi)
      - 1)) * ((Ex_2 - Ex_5) + Ex_8)))
  }

noncomputable def xRightModalReconstructionExprs (xi : Real) (eta : Real) (C : Coordinates) (P : Parameters)
    (U_DG : ModalState) : ModalReconstruction :=
  let x := C.x
  let vx := C.vx
  let f_0 := U_DG.dg_state_f_0
  let f_1 := U_DG.dg_state_f_1
  let f_2 := U_DG.dg_state_f_2
  let f_3 := U_DG.dg_state_f_3
  let f_4 := U_DG.dg_state_f_4
  let f_5 := U_DG.dg_state_f_5
  let f_6 := U_DG.dg_state_f_6
  let f_7 := U_DG.dg_state_f_7
  let f_8 := U_DG.dg_state_f_8
  let Ex_0 := U_DG.dg_state_Ex_0
  let Ex_1 := U_DG.dg_state_Ex_1
  let Ex_2 := U_DG.dg_state_Ex_2
  let Ex_3 := U_DG.dg_state_Ex_3
  let Ex_4 := U_DG.dg_state_Ex_4
  let Ex_5 := U_DG.dg_state_Ex_5
  let Ex_6 := U_DG.dg_state_Ex_6
  let Ex_7 := U_DG.dg_state_Ex_7
  let Ex_8 := U_DG.dg_state_Ex_8
  let q := P.q
  let m := P.m
  {
    dg_reconstruction_f := (((f_0 + f_1) + f_2) + (eta * ((f_3 + f_4) + f_5)) + (((1 / 2 : Real) * ((3 * eta * eta) -
      1)) * ((f_6 + f_7) + f_8)))
    dg_reconstruction_Ex := (((Ex_0 + Ex_1) + Ex_2) + (eta * ((Ex_3 + Ex_4) + Ex_5)) + (((1 / 2 : Real) * ((3 * eta *
      eta) - 1)) * ((Ex_6 + Ex_7) + Ex_8)))
  }

noncomputable def vxRightModalReconstructionExprs (xi : Real) (eta : Real) (C : Coordinates) (P : Parameters)
    (U_DG : ModalState) : ModalReconstruction :=
  let x := C.x
  let vx := C.vx
  let f_0 := U_DG.dg_state_f_0
  let f_1 := U_DG.dg_state_f_1
  let f_2 := U_DG.dg_state_f_2
  let f_3 := U_DG.dg_state_f_3
  let f_4 := U_DG.dg_state_f_4
  let f_5 := U_DG.dg_state_f_5
  let f_6 := U_DG.dg_state_f_6
  let f_7 := U_DG.dg_state_f_7
  let f_8 := U_DG.dg_state_f_8
  let Ex_0 := U_DG.dg_state_Ex_0
  let Ex_1 := U_DG.dg_state_Ex_1
  let Ex_2 := U_DG.dg_state_Ex_2
  let Ex_3 := U_DG.dg_state_Ex_3
  let Ex_4 := U_DG.dg_state_Ex_4
  let Ex_5 := U_DG.dg_state_Ex_5
  let Ex_6 := U_DG.dg_state_Ex_6
  let Ex_7 := U_DG.dg_state_Ex_7
  let Ex_8 := U_DG.dg_state_Ex_8
  let q := P.q
  let m := P.m
  {
    dg_reconstruction_f := (((f_0 + f_3) + f_6) + (xi * ((f_1 + f_4) + f_7)) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) *
      ((f_2 + f_5) + f_8)))
    dg_reconstruction_Ex := (((Ex_0 + Ex_3) + Ex_6) + (xi * ((Ex_1 + Ex_4) + Ex_7)) + (((1 / 2 : Real) * ((3 * xi * xi)
      - 1)) * ((Ex_2 + Ex_5) + Ex_8)))
  }

noncomputable def leftModalReconstruction (xi : Real) (eta : Real) (C : Coordinates) (P : Parameters)
    (U_DG : ModalState) : ModalReconstruction2D :=
  {
    xModalReconstruction := xLeftModalReconstructionExprs xi eta C P U_DG
    vxModalReconstruction := vxLeftModalReconstructionExprs xi eta C P U_DG
  }

noncomputable def rightModalReconstruction (xi : Real) (eta : Real) (C : Coordinates) (P : Parameters)
    (U_DG : ModalState) : ModalReconstruction2D :=
  {
    xModalReconstruction := xRightModalReconstructionExprs xi eta C P U_DG
    vxModalReconstruction := vxRightModalReconstructionExprs xi eta C P U_DG
  }

theorem xLeftModalReconstructionConsistent (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_f_0 := U.f
        dg_state_f_1 := 0
        dg_state_f_2 := 0
        dg_state_f_3 := 0
        dg_state_f_4 := 0
        dg_state_f_5 := 0
        dg_state_f_6 := 0
        dg_state_f_7 := 0
        dg_state_f_8 := 0
        dg_state_Ex_0 := U.Ex
        dg_state_Ex_1 := 0
        dg_state_Ex_2 := 0
        dg_state_Ex_3 := 0
        dg_state_Ex_4 := 0
        dg_state_Ex_5 := 0
        dg_state_Ex_6 := 0
        dg_state_Ex_7 := 0
        dg_state_Ex_8 := 0
      }
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_f) = U.f ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ex) = U.Ex := by
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp

theorem vxLeftModalReconstructionConsistent (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_f_0 := U.f
        dg_state_f_1 := 0
        dg_state_f_2 := 0
        dg_state_f_3 := 0
        dg_state_f_4 := 0
        dg_state_f_5 := 0
        dg_state_f_6 := 0
        dg_state_f_7 := 0
        dg_state_f_8 := 0
        dg_state_Ex_0 := U.Ex
        dg_state_Ex_1 := 0
        dg_state_Ex_2 := 0
        dg_state_Ex_3 := 0
        dg_state_Ex_4 := 0
        dg_state_Ex_5 := 0
        dg_state_Ex_6 := 0
        dg_state_Ex_7 := 0
        dg_state_Ex_8 := 0
      }
    ((vxLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_f) = U.f ∧
    ((vxLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ex) = U.Ex := by
  constructor
  . simp [vxLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  . simp [vxLeftModalReconstructionExprs] <;> ring_nf <;> field_simp

theorem xRightModalReconstructionConsistent (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_f_0 := U.f
        dg_state_f_1 := 0
        dg_state_f_2 := 0
        dg_state_f_3 := 0
        dg_state_f_4 := 0
        dg_state_f_5 := 0
        dg_state_f_6 := 0
        dg_state_f_7 := 0
        dg_state_f_8 := 0
        dg_state_Ex_0 := U.Ex
        dg_state_Ex_1 := 0
        dg_state_Ex_2 := 0
        dg_state_Ex_3 := 0
        dg_state_Ex_4 := 0
        dg_state_Ex_5 := 0
        dg_state_Ex_6 := 0
        dg_state_Ex_7 := 0
        dg_state_Ex_8 := 0
      }
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_f) = U.f ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ex) = U.Ex := by
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp

theorem vxRightModalReconstructionConsistent (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_f_0 := U.f
        dg_state_f_1 := 0
        dg_state_f_2 := 0
        dg_state_f_3 := 0
        dg_state_f_4 := 0
        dg_state_f_5 := 0
        dg_state_f_6 := 0
        dg_state_f_7 := 0
        dg_state_f_8 := 0
        dg_state_Ex_0 := U.Ex
        dg_state_Ex_1 := 0
        dg_state_Ex_2 := 0
        dg_state_Ex_3 := 0
        dg_state_Ex_4 := 0
        dg_state_Ex_5 := 0
        dg_state_Ex_6 := 0
        dg_state_Ex_7 := 0
        dg_state_Ex_8 := 0
      }
    ((vxRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_f) = U.f ∧
    ((vxRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ex) = U.Ex := by
  constructor
  . simp [vxRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  . simp [vxRightModalReconstructionExprs] <;> ring_nf <;> field_simp

theorem xLeftModalReconstructionLinearityPreservation (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) (D : Real):
    let U_DG : ModalState :=
      {
        dg_state_f_0 := U.f
        dg_state_f_1 := D
        dg_state_f_2 := 0
        dg_state_f_3 := 0
        dg_state_f_4 := 0
        dg_state_f_5 := 0
        dg_state_f_6 := 0
        dg_state_f_7 := 0
        dg_state_f_8 := 0
        dg_state_Ex_0 := U.Ex
        dg_state_Ex_1 := D
        dg_state_Ex_2 := 0
        dg_state_Ex_3 := 0
        dg_state_Ex_4 := 0
        dg_state_Ex_5 := 0
        dg_state_Ex_6 := 0
        dg_state_Ex_7 := 0
        dg_state_Ex_8 := 0
      }
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_f) = U.f - D ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ex) = U.Ex - D := by
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp

theorem vxLeftModalReconstructionLinearityPreservation (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) (D : Real):
    let U_DG : ModalState :=
      {
        dg_state_f_0 := U.f
        dg_state_f_1 := 0
        dg_state_f_2 := 0
        dg_state_f_3 := D
        dg_state_f_4 := 0
        dg_state_f_5 := 0
        dg_state_f_6 := 0
        dg_state_f_7 := 0
        dg_state_f_8 := 0
        dg_state_Ex_0 := U.Ex
        dg_state_Ex_1 := 0
        dg_state_Ex_2 := 0
        dg_state_Ex_3 := D
        dg_state_Ex_4 := 0
        dg_state_Ex_5 := 0
        dg_state_Ex_6 := 0
        dg_state_Ex_7 := 0
        dg_state_Ex_8 := 0
      }
    ((vxLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_f) = U.f - D ∧
    ((vxLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ex) = U.Ex - D := by
  constructor
  . simp [vxLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  . simp [vxLeftModalReconstructionExprs] <;> ring_nf <;> field_simp

theorem xRightModalReconstructionLinearityPreservation (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) (D : Real):
    let U_DG : ModalState :=
      {
        dg_state_f_0 := U.f
        dg_state_f_1 := D
        dg_state_f_2 := 0
        dg_state_f_3 := 0
        dg_state_f_4 := 0
        dg_state_f_5 := 0
        dg_state_f_6 := 0
        dg_state_f_7 := 0
        dg_state_f_8 := 0
        dg_state_Ex_0 := U.Ex
        dg_state_Ex_1 := D
        dg_state_Ex_2 := 0
        dg_state_Ex_3 := 0
        dg_state_Ex_4 := 0
        dg_state_Ex_5 := 0
        dg_state_Ex_6 := 0
        dg_state_Ex_7 := 0
        dg_state_Ex_8 := 0
      }
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_f) = U.f + D ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ex) = U.Ex + D := by
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp

theorem vxRightModalReconstructionLinearityPreservation (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) (D : Real):
    let U_DG : ModalState :=
      {
        dg_state_f_0 := U.f
        dg_state_f_1 := 0
        dg_state_f_2 := 0
        dg_state_f_3 := D
        dg_state_f_4 := 0
        dg_state_f_5 := 0
        dg_state_f_6 := 0
        dg_state_f_7 := 0
        dg_state_f_8 := 0
        dg_state_Ex_0 := U.Ex
        dg_state_Ex_1 := 0
        dg_state_Ex_2 := 0
        dg_state_Ex_3 := D
        dg_state_Ex_4 := 0
        dg_state_Ex_5 := 0
        dg_state_Ex_6 := 0
        dg_state_Ex_7 := 0
        dg_state_Ex_8 := 0
      }
    ((vxRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_f) = U.f + D ∧
    ((vxRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ex) = U.Ex + D := by
  constructor
  . simp [vxRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  . simp [vxRightModalReconstructionExprs] <;> ring_nf <;> field_simp

structure VolumeIntegral where
  dg_volume_integral_f_0 : Real
  dg_volume_integral_f_1 : Real
  dg_volume_integral_f_2 : Real
  dg_volume_integral_f_3 : Real
  dg_volume_integral_f_4 : Real
  dg_volume_integral_f_5 : Real
  dg_volume_integral_f_6 : Real
  dg_volume_integral_f_7 : Real
  dg_volume_integral_f_8 : Real
  dg_volume_integral_Ex_0 : Real
  dg_volume_integral_Ex_1 : Real
  dg_volume_integral_Ex_2 : Real
  dg_volume_integral_Ex_3 : Real
  dg_volume_integral_Ex_4 : Real
  dg_volume_integral_Ex_5 : Real
  dg_volume_integral_Ex_6 : Real
  dg_volume_integral_Ex_7 : Real
  dg_volume_integral_Ex_8 : Real

structure VolumeIntegral2D where
  xVolumeIntegral : VolumeIntegral
  vxVolumeIntegral : VolumeIntegral

noncomputable def xVolumeIntegralExprs  (C : Coordinates) (P : Parameters) (U_DG : ModalState) : VolumeIntegral :=
  let x := C.x
  let vx := C.vx
  let f_0 := U_DG.dg_state_f_0
  let f_1 := U_DG.dg_state_f_1
  let f_2 := U_DG.dg_state_f_2
  let f_3 := U_DG.dg_state_f_3
  let f_4 := U_DG.dg_state_f_4
  let f_5 := U_DG.dg_state_f_5
  let f_6 := U_DG.dg_state_f_6
  let f_7 := U_DG.dg_state_f_7
  let f_8 := U_DG.dg_state_f_8
  let Ex_0 := U_DG.dg_state_Ex_0
  let Ex_1 := U_DG.dg_state_Ex_1
  let Ex_2 := U_DG.dg_state_Ex_2
  let Ex_3 := U_DG.dg_state_Ex_3
  let Ex_4 := U_DG.dg_state_Ex_4
  let Ex_5 := U_DG.dg_state_Ex_5
  let Ex_6 := U_DG.dg_state_Ex_6
  let Ex_7 := U_DG.dg_state_Ex_7
  let Ex_8 := U_DG.dg_state_Ex_8
  let q := P.q
  let m := P.m
  let expr1 := (5 / 9)
  let expr2 := (Real.sqrt (3 / 5))
  let expr3 := (expr2 * f_1)
  let expr4 := ((2 / 5 : Real) * f_2)
  let expr5 := ((f_0 - expr3) + expr4)
  let expr6 := (-(expr2))
  let expr7 := (expr2 * f_4)
  let expr8 := ((2 / 5 : Real) * f_5)
  let expr9 := ((f_3 - expr7) + expr8)
  let expr10 := (expr2 * f_7)
  let expr11 := ((2 / 5 : Real) * f_8)
  let expr12 := ((f_6 - expr10) + expr11)
  let expr13 := ((2 / 5 : Real) * expr12)
  let expr14 := (expr5 + (expr6 * expr9) + expr13)
  let expr15 := (vx * expr14)
  let expr16 := (8 / 9)
  let expr17 := (f_0 - ((1 / 2 : Real) * f_2))
  let expr18 := (f_3 - ((1 / 2 : Real) * f_5))
  let expr19 := (f_6 - ((1 / 2 : Real) * f_8))
  let expr20 := ((2 / 5 : Real) * expr19)
  let expr21 := (expr17 + (expr6 * expr18) + expr20)
  let expr22 := ((f_0 + expr3) + expr4)
  let expr23 := ((f_3 + expr7) + expr8)
  let expr24 := ((f_6 + expr10) + expr11)
  let expr25 := ((2 / 5 : Real) * expr24)
  let expr26 := (expr22 + (expr6 * expr23) + expr25)
  let expr27 := (vx * expr26)
  let expr28 := (((expr1 * expr15) + (expr16 * (vx * expr21))) + (expr1 * expr27))
  let expr29 := (expr5 - ((1 / 2 : Real) * expr12))
  let expr30 := (vx * expr29)
  let expr31 := (expr17 - ((1 / 2 : Real) * expr19))
  let expr32 := (expr22 - ((1 / 2 : Real) * expr24))
  let expr33 := (vx * expr32)
  let expr34 := (((expr1 * expr30) + (expr16 * (vx * expr31))) + (expr1 * expr33))
  let expr35 := (expr5 + (expr2 * expr9) + expr13)
  let expr36 := (vx * expr35)
  let expr37 := (expr17 + (expr2 * expr18) + expr20)
  let expr38 := (expr22 + (expr2 * expr23) + expr25)
  let expr39 := (vx * expr38)
  let expr40 := (((expr1 * expr36) + (expr16 * (vx * expr37))) + (expr1 * expr39))
  let expr41 := (expr1 * 0)
  let expr42 := ((expr41 + (expr16 * 0)) + expr41)
  let expr43 := (expr1 * expr42)
  let expr44 := ((expr43 + (expr16 * expr42)) + expr43)
  let expr45 := ((5 / 3) * expr2)
  let expr46 := (expr45 * (expr27 - expr15))
  let expr47 := (expr45 * (expr33 - expr30))
  let expr48 := (expr45 * (expr39 - expr36))
  let expr49 := (expr45 * (0 - 0))
  let expr50 := (expr1 * expr49)
  let expr51 := ((expr50 + (expr16 * expr49)) + expr50)
  let expr52 := (expr1 * expr2)
  let expr53 := (expr52 * (expr42 - expr42))
  let expr54 := (expr52 * (expr49 - expr49))
  let expr55 := (expr1 * ((2 / 5 : Real) * expr42))
  let expr56 := ((expr55 + (-((expr16 * ((1 / 2 : Real) * expr42))))) + expr55)
  let expr57 := (expr1 * ((2 / 5 : Real) * expr49))
  let expr58 := ((expr57 + (-((expr16 * ((1 / 2 : Real) * expr49))))) + expr57)
  let expr59 := (expr2 * Ex_1)
  let expr60 := ((2 / 5 : Real) * Ex_2)
  let expr61 := ((Ex_0 - expr59) + expr60)
  let expr62 := (expr2 * Ex_4)
  let expr63 := ((2 / 5 : Real) * Ex_5)
  let expr64 := ((Ex_3 - expr62) + expr63)
  let expr65 := (expr2 * Ex_7)
  let expr66 := ((2 / 5 : Real) * Ex_8)
  let expr67 := ((Ex_6 - expr65) + expr66)
  let expr68 := ((2 / 5 : Real) * expr67)
  let expr69 := (((q * (expr61 + (expr6 * expr64) + expr68)) * expr14) / m)
  let expr70 := (((q * (expr61 + (expr2 * expr64) + expr68)) * expr35) / m)
  let expr71 := (((expr1 * expr69) + (expr16 * (((q * (expr61 - ((1 / 2 : Real) * expr67))) * expr29) / m))) + (expr1 *
    expr70))
  let expr72 := (Ex_0 - ((1 / 2 : Real) * Ex_2))
  let expr73 := (Ex_3 - ((1 / 2 : Real) * Ex_5))
  let expr74 := (Ex_6 - ((1 / 2 : Real) * Ex_8))
  let expr75 := ((2 / 5 : Real) * expr74)
  let expr76 := (((q * (expr72 + (expr6 * expr73) + expr75)) * expr21) / m)
  let expr77 := (((q * (expr72 + (expr2 * expr73) + expr75)) * expr37) / m)
  let expr78 := (((expr1 * expr76) + (expr16 * (((q * (expr72 - ((1 / 2 : Real) * expr74))) * expr31) / m))) + (expr1 *
    expr77))
  let expr79 := ((Ex_0 + expr59) + expr60)
  let expr80 := ((Ex_3 + expr62) + expr63)
  let expr81 := ((Ex_6 + expr65) + expr66)
  let expr82 := ((2 / 5 : Real) * expr81)
  let expr83 := (((q * (expr79 + (expr6 * expr80) + expr82)) * expr26) / m)
  let expr84 := (((q * (expr79 + (expr2 * expr80) + expr82)) * expr38) / m)
  let expr85 := (((expr1 * expr83) + (expr16 * (((q * (expr79 - ((1 / 2 : Real) * expr81))) * expr32) / m))) + (expr1 *
    expr84))
  let expr86 := (expr45 * (expr70 - expr69))
  let expr87 := (expr45 * (expr77 - expr76))
  let expr88 := (expr45 * (expr84 - expr83))
  {
    dg_volume_integral_f_0 := 0
    dg_volume_integral_f_1 := (((expr1 * expr28) + (expr16 * expr34)) + (expr1 * expr40))
    dg_volume_integral_f_2 := (((expr1 * expr46) + (expr16 * expr47)) + (expr1 * expr48))
    dg_volume_integral_f_3 := 0
    dg_volume_integral_f_4 := (expr52 * (expr40 - expr28))
    dg_volume_integral_f_5 := (expr52 * (expr48 - expr46))
    dg_volume_integral_f_6 := 0
    dg_volume_integral_f_7 := (((expr1 * ((2 / 5 : Real) * expr28)) + (-((expr16 * ((1 / 2 : Real) * expr34))))) +
      (expr1 * ((2 / 5 : Real) * expr40)))
    dg_volume_integral_f_8 := (((expr1 * ((2 / 5 : Real) * expr46)) + (-((expr16 * ((1 / 2 : Real) * expr47))))) +
      (expr1 * ((2 / 5 : Real) * expr48)))
    dg_volume_integral_Ex_0 := 0
    dg_volume_integral_Ex_1 := expr44
    dg_volume_integral_Ex_2 := expr51
    dg_volume_integral_Ex_3 := 0
    dg_volume_integral_Ex_4 := expr53
    dg_volume_integral_Ex_5 := expr54
    dg_volume_integral_Ex_6 := 0
    dg_volume_integral_Ex_7 := expr56
    dg_volume_integral_Ex_8 := expr58
  }

noncomputable def vxVolumeIntegralExprs  (C : Coordinates) (P : Parameters) (U_DG : ModalState) : VolumeIntegral :=
  let x := C.x
  let vx := C.vx
  let f_0 := U_DG.dg_state_f_0
  let f_1 := U_DG.dg_state_f_1
  let f_2 := U_DG.dg_state_f_2
  let f_3 := U_DG.dg_state_f_3
  let f_4 := U_DG.dg_state_f_4
  let f_5 := U_DG.dg_state_f_5
  let f_6 := U_DG.dg_state_f_6
  let f_7 := U_DG.dg_state_f_7
  let f_8 := U_DG.dg_state_f_8
  let Ex_0 := U_DG.dg_state_Ex_0
  let Ex_1 := U_DG.dg_state_Ex_1
  let Ex_2 := U_DG.dg_state_Ex_2
  let Ex_3 := U_DG.dg_state_Ex_3
  let Ex_4 := U_DG.dg_state_Ex_4
  let Ex_5 := U_DG.dg_state_Ex_5
  let Ex_6 := U_DG.dg_state_Ex_6
  let Ex_7 := U_DG.dg_state_Ex_7
  let Ex_8 := U_DG.dg_state_Ex_8
  let q := P.q
  let m := P.m
  let expr1 := (5 / 9)
  let expr2 := (Real.sqrt (3 / 5))
  let expr3 := (expr2 * f_1)
  let expr4 := ((2 / 5 : Real) * f_2)
  let expr5 := ((f_0 - expr3) + expr4)
  let expr6 := (-(expr2))
  let expr7 := (expr2 * f_4)
  let expr8 := ((2 / 5 : Real) * f_5)
  let expr9 := ((f_3 - expr7) + expr8)
  let expr10 := (expr2 * f_7)
  let expr11 := ((2 / 5 : Real) * f_8)
  let expr12 := ((f_6 - expr10) + expr11)
  let expr13 := ((2 / 5 : Real) * expr12)
  let expr14 := (expr5 + (expr6 * expr9) + expr13)
  let expr15 := (vx * expr14)
  let expr16 := (8 / 9)
  let expr17 := (f_0 - ((1 / 2 : Real) * f_2))
  let expr18 := (f_3 - ((1 / 2 : Real) * f_5))
  let expr19 := (f_6 - ((1 / 2 : Real) * f_8))
  let expr20 := ((2 / 5 : Real) * expr19)
  let expr21 := (expr17 + (expr6 * expr18) + expr20)
  let expr22 := ((f_0 + expr3) + expr4)
  let expr23 := ((f_3 + expr7) + expr8)
  let expr24 := ((f_6 + expr10) + expr11)
  let expr25 := ((2 / 5 : Real) * expr24)
  let expr26 := (expr22 + (expr6 * expr23) + expr25)
  let expr27 := (vx * expr26)
  let expr28 := (((expr1 * expr15) + (expr16 * (vx * expr21))) + (expr1 * expr27))
  let expr29 := (expr5 - ((1 / 2 : Real) * expr12))
  let expr30 := (vx * expr29)
  let expr31 := (expr17 - ((1 / 2 : Real) * expr19))
  let expr32 := (expr22 - ((1 / 2 : Real) * expr24))
  let expr33 := (vx * expr32)
  let expr34 := (((expr1 * expr30) + (expr16 * (vx * expr31))) + (expr1 * expr33))
  let expr35 := (expr5 + (expr2 * expr9) + expr13)
  let expr36 := (vx * expr35)
  let expr37 := (expr17 + (expr2 * expr18) + expr20)
  let expr38 := (expr22 + (expr2 * expr23) + expr25)
  let expr39 := (vx * expr38)
  let expr40 := (((expr1 * expr36) + (expr16 * (vx * expr37))) + (expr1 * expr39))
  let expr41 := (expr1 * 0)
  let expr42 := ((expr41 + (expr16 * 0)) + expr41)
  let expr43 := (expr1 * expr42)
  let expr44 := ((expr43 + (expr16 * expr42)) + expr43)
  let expr45 := ((5 / 3) * expr2)
  let expr46 := (expr45 * (expr27 - expr15))
  let expr47 := (expr45 * (expr33 - expr30))
  let expr48 := (expr45 * (expr39 - expr36))
  let expr49 := (expr45 * (0 - 0))
  let expr50 := (expr1 * expr49)
  let expr51 := ((expr50 + (expr16 * expr49)) + expr50)
  let expr52 := (expr1 * expr2)
  let expr53 := (expr52 * (expr42 - expr42))
  let expr54 := (expr52 * (expr49 - expr49))
  let expr55 := (expr1 * ((2 / 5 : Real) * expr42))
  let expr56 := ((expr55 + (-((expr16 * ((1 / 2 : Real) * expr42))))) + expr55)
  let expr57 := (expr1 * ((2 / 5 : Real) * expr49))
  let expr58 := ((expr57 + (-((expr16 * ((1 / 2 : Real) * expr49))))) + expr57)
  let expr59 := (expr2 * Ex_1)
  let expr60 := ((2 / 5 : Real) * Ex_2)
  let expr61 := ((Ex_0 - expr59) + expr60)
  let expr62 := (expr2 * Ex_4)
  let expr63 := ((2 / 5 : Real) * Ex_5)
  let expr64 := ((Ex_3 - expr62) + expr63)
  let expr65 := (expr2 * Ex_7)
  let expr66 := ((2 / 5 : Real) * Ex_8)
  let expr67 := ((Ex_6 - expr65) + expr66)
  let expr68 := ((2 / 5 : Real) * expr67)
  let expr69 := (((q * (expr61 + (expr6 * expr64) + expr68)) * expr14) / m)
  let expr70 := (((q * (expr61 + (expr2 * expr64) + expr68)) * expr35) / m)
  let expr71 := (((expr1 * expr69) + (expr16 * (((q * (expr61 - ((1 / 2 : Real) * expr67))) * expr29) / m))) + (expr1 *
    expr70))
  let expr72 := (Ex_0 - ((1 / 2 : Real) * Ex_2))
  let expr73 := (Ex_3 - ((1 / 2 : Real) * Ex_5))
  let expr74 := (Ex_6 - ((1 / 2 : Real) * Ex_8))
  let expr75 := ((2 / 5 : Real) * expr74)
  let expr76 := (((q * (expr72 + (expr6 * expr73) + expr75)) * expr21) / m)
  let expr77 := (((q * (expr72 + (expr2 * expr73) + expr75)) * expr37) / m)
  let expr78 := (((expr1 * expr76) + (expr16 * (((q * (expr72 - ((1 / 2 : Real) * expr74))) * expr31) / m))) + (expr1 *
    expr77))
  let expr79 := ((Ex_0 + expr59) + expr60)
  let expr80 := ((Ex_3 + expr62) + expr63)
  let expr81 := ((Ex_6 + expr65) + expr66)
  let expr82 := ((2 / 5 : Real) * expr81)
  let expr83 := (((q * (expr79 + (expr6 * expr80) + expr82)) * expr26) / m)
  let expr84 := (((q * (expr79 + (expr2 * expr80) + expr82)) * expr38) / m)
  let expr85 := (((expr1 * expr83) + (expr16 * (((q * (expr79 - ((1 / 2 : Real) * expr81))) * expr32) / m))) + (expr1 *
    expr84))
  let expr86 := (expr45 * (expr70 - expr69))
  let expr87 := (expr45 * (expr77 - expr76))
  let expr88 := (expr45 * (expr84 - expr83))
  {
    dg_volume_integral_f_0 := 0
    dg_volume_integral_f_1 := 0
    dg_volume_integral_f_2 := 0
    dg_volume_integral_f_3 := (((expr1 * expr71) + (expr16 * expr78)) + (expr1 * expr85))
    dg_volume_integral_f_4 := (expr52 * (expr85 - expr71))
    dg_volume_integral_f_5 := (((expr1 * ((2 / 5 : Real) * expr71)) + (-((expr16 * ((1 / 2 : Real) * expr78))))) +
      (expr1 * ((2 / 5 : Real) * expr85)))
    dg_volume_integral_f_6 := (((expr1 * expr86) + (expr16 * expr87)) + (expr1 * expr88))
    dg_volume_integral_f_7 := (expr52 * (expr88 - expr86))
    dg_volume_integral_f_8 := (((expr1 * ((2 / 5 : Real) * expr86)) + (-((expr16 * ((1 / 2 : Real) * expr87))))) +
      (expr1 * ((2 / 5 : Real) * expr88)))
    dg_volume_integral_Ex_0 := 0
    dg_volume_integral_Ex_1 := 0
    dg_volume_integral_Ex_2 := 0
    dg_volume_integral_Ex_3 := expr44
    dg_volume_integral_Ex_4 := expr53
    dg_volume_integral_Ex_5 := expr56
    dg_volume_integral_Ex_6 := expr51
    dg_volume_integral_Ex_7 := expr54
    dg_volume_integral_Ex_8 := expr58
  }

noncomputable def volumeIntegrals (C : Coordinates) (P : Parameters) (U_DG : ModalState) : VolumeIntegral2D :=
  {
    xVolumeIntegral := xVolumeIntegralExprs C P U_DG
    vxVolumeIntegral := vxVolumeIntegralExprs C P U_DG
  }

theorem xVolumeIntegralConsistent (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_f_0 := U.f
        dg_state_f_1 := 0
        dg_state_f_2 := 0
        dg_state_f_3 := 0
        dg_state_f_4 := 0
        dg_state_f_5 := 0
        dg_state_f_6 := 0
        dg_state_f_7 := 0
        dg_state_f_8 := 0
        dg_state_Ex_0 := U.Ex
        dg_state_Ex_1 := 0
        dg_state_Ex_2 := 0
        dg_state_Ex_3 := 0
        dg_state_Ex_4 := 0
        dg_state_Ex_5 := 0
        dg_state_Ex_6 := 0
        dg_state_Ex_7 := 0
        dg_state_Ex_8 := 0
      }
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_f_0) = 0 ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Ex_0) = 0 := by
  constructor
  . simp [xVolumeIntegralExprs] <;> ring_nf <;> simp
  . simp [xVolumeIntegralExprs] <;> ring_nf <;> simp

theorem vxVolumeIntegralConsistent (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_f_0 := U.f
        dg_state_f_1 := 0
        dg_state_f_2 := 0
        dg_state_f_3 := 0
        dg_state_f_4 := 0
        dg_state_f_5 := 0
        dg_state_f_6 := 0
        dg_state_f_7 := 0
        dg_state_f_8 := 0
        dg_state_Ex_0 := U.Ex
        dg_state_Ex_1 := 0
        dg_state_Ex_2 := 0
        dg_state_Ex_3 := 0
        dg_state_Ex_4 := 0
        dg_state_Ex_5 := 0
        dg_state_Ex_6 := 0
        dg_state_Ex_7 := 0
        dg_state_Ex_8 := 0
      }
    ((vxVolumeIntegralExprs C P U_DG).dg_volume_integral_f_0) = 0 ∧
    ((vxVolumeIntegralExprs C P U_DG).dg_volume_integral_Ex_0) = 0 := by
  constructor
  . simp [vxVolumeIntegralExprs] <;> ring_nf <;> simp
  . simp [vxVolumeIntegralExprs] <;> ring_nf <;> simp

theorem xVolumeIntegralLinearityPreservation (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_f_0 := U.f
        dg_state_f_1 := 0
        dg_state_f_2 := 0
        dg_state_f_3 := 0
        dg_state_f_4 := 0
        dg_state_f_5 := 0
        dg_state_f_6 := 0
        dg_state_f_7 := 0
        dg_state_f_8 := 0
        dg_state_Ex_0 := U.Ex
        dg_state_Ex_1 := 0
        dg_state_Ex_2 := 0
        dg_state_Ex_3 := 0
        dg_state_Ex_4 := 0
        dg_state_Ex_5 := 0
        dg_state_Ex_6 := 0
        dg_state_Ex_7 := 0
        dg_state_Ex_8 := 0
      }
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_f_1) = 4 * (xFluxExprs C P U).flux_f ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Ex_1) = 4 * (xFluxExprs C P U).flux_Ex := by
  constructor
  . simp [xVolumeIntegralExprs, xFluxExprs] <;> ring_nf <;> field_simp
  . simp [xVolumeIntegralExprs, xFluxExprs] <;> ring_nf <;> field_simp

theorem vxVolumeIntegralLinearityPreservation (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_f_0 := U.f
        dg_state_f_1 := 0
        dg_state_f_2 := 0
        dg_state_f_3 := 0
        dg_state_f_4 := 0
        dg_state_f_5 := 0
        dg_state_f_6 := 0
        dg_state_f_7 := 0
        dg_state_f_8 := 0
        dg_state_Ex_0 := U.Ex
        dg_state_Ex_1 := 0
        dg_state_Ex_2 := 0
        dg_state_Ex_3 := 0
        dg_state_Ex_4 := 0
        dg_state_Ex_5 := 0
        dg_state_Ex_6 := 0
        dg_state_Ex_7 := 0
        dg_state_Ex_8 := 0
      }
    ((vxVolumeIntegralExprs C P U_DG).dg_volume_integral_f_3) = 4 * (vxFluxExprs C P U).flux_f ∧
    ((vxVolumeIntegralExprs C P U_DG).dg_volume_integral_Ex_3) = 4 * (vxFluxExprs C P U).flux_Ex := by
  constructor
  . simp [vxVolumeIntegralExprs, vxFluxExprs] <;> ring_nf <;> field_simp
  . simp [vxVolumeIntegralExprs, vxFluxExprs] <;> ring_nf <;> field_simp

end es_vlasov_1x1v_p2_modal_dg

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