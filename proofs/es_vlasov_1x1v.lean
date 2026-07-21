import Mathlib

set_option linter.unusedVariables false
set_option linter.unusedTactic false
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
    flux_Ex := 0.0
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
    flux_Ex := 0.0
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
    mu2 := 0.0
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
    mu2 := 0.0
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
        d_Ex := 0.0
      }
    flux_Ex :=
      {
        d_f := 0.0
        d_Ex := 0.0
      }
  }

noncomputable def vxFluxJacobianExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobian :=
  let x := C.x
  let vx := C.vx
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  {
    flux_f :=
      {
        d_f := ((m * (q * Ex)) / (m * m))
        d_Ex := ((m * (q * f)) / (m * m))
      }
    flux_Ex :=
      {
        d_f := 0.0
        d_Ex := 0.0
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
    lambda2 := 0.0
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
    lambda2 := 0.0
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
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs]
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs]

theorem vxWaveStability (C : Coordinates) (P : Parameters) (U : State) :
    ((abs (vxWaveSpeedExprs C P U).mu1) ≥ (abs (vxFluxJacobianEigenExprs C P U).lambda1)) ∧
    ((abs (vxWaveSpeedExprs C P U).mu2) ≥ (abs (vxFluxJacobianEigenExprs C P U).lambda2)) := by
  constructor
  . simp [vxWaveSpeedExprs, vxFluxJacobianEigenExprs]
  . simp [vxWaveSpeedExprs, vxFluxJacobianEigenExprs]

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
    diffusive_flux_f := 0.0
    diffusive_flux_Ex := 0.0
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
    diffusive_flux_f := 0.0
    diffusive_flux_Ex := 0.0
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
  . simp only [xDiffusiveFluxExprs]
    norm_num
  . simp only [xDiffusiveFluxExprs]
    norm_num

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
  . simp only [vxDiffusiveFluxExprs]
    norm_num
  . simp only [vxDiffusiveFluxExprs]
    norm_num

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
  {
    wave1 :=
      {
        wave_f := ((1 / 2 : Real) * ((f_R - f_L) - (((vx_R * f_R) - (vx_L * f_L)) / (max (abs vx_L) (abs vx_R)))))
        wave_Ex := ((1 / 2 : Real) * ((Ex_R - Ex_L) - ((0.0 - 0.0) / (max (abs vx_L) (abs vx_R)))))
      }
    wave2 :=
      {
        wave_f := ((1 / 2 : Real) * ((f_R - f_L) + (((vx_R * f_R) - (vx_L * f_L)) / (max (abs vx_L) (abs vx_R)))))
        wave_Ex := ((1 / 2 : Real) * ((Ex_R - Ex_L) + ((0.0 - 0.0) / (max (abs vx_L) (abs vx_R)))))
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
  {
    wave1 :=
      {
        wave_f := ((1 / 2 : Real) * ((f_R - f_L) - (((((q * Ex_R) * f_R) / m) - (((q * Ex_L) * f_L) / m)) / (max (abs
          ((q * Ex_L) / m)) (abs ((q * Ex_R) / m))))))
        wave_Ex := ((1 / 2 : Real) * ((Ex_R - Ex_L) - ((0.0 - 0.0) / (max (abs ((q * Ex_L) / m)) (abs ((q * Ex_R) /
          m))))))
      }
    wave2 :=
      {
        wave_f := ((1 / 2 : Real) * ((f_R - f_L) + (((((q * Ex_R) * f_R) / m) - (((q * Ex_L) * f_L) / m)) / (max (abs
          ((q * Ex_L) / m)) (abs ((q * Ex_R) / m))))))
        wave_Ex := ((1 / 2 : Real) * ((Ex_R - Ex_L) + ((0.0 - 0.0) / (max (abs ((q * Ex_L) / m)) (abs ((q * Ex_R) /
          m))))))
      }
  }

noncomputable def waves (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Waves2D :=
  {
    xWaveFamily := xWaveFamilyExprs CL CR UL UR P
    vxWaveFamily := vxWaveFamilyExprs CL CR UL UR P
  }

theorem xWaveConsistency (C : Coordinates) (U : State) (P : Parameters) :
    ((xWaveFamilyExprs C C U U P).wave1.wave_f) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_f) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_Ex) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_Ex) = 0.0 := by
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp

theorem vxWaveConsistency (C : Coordinates) (U : State) (P : Parameters) :
    ((vxWaveFamilyExprs C C U U P).wave1.wave_f) = 0.0 ∧
    ((vxWaveFamilyExprs C C U U P).wave2.wave_f) = 0.0 ∧
    ((vxWaveFamilyExprs C C U U P).wave1.wave_Ex) = 0.0 ∧
    ((vxWaveFamilyExprs C C U U P).wave2.wave_Ex) = 0.0 := by
  constructor
  . simp [vxWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [vxWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [vxWaveFamilyExprs]
    ring_nf
    field_simp
  . simp [vxWaveFamilyExprs]
    ring_nf
    field_simp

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
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs]
    ring_nf
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs]
    ring_nf

theorem vxWaveJumpCondition (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) :
    ((vxStateJumpExprs UL UR).jump_f = (vxWaveSumExprs CL CR UL UR P).wave_sum_f) ∧
    ((vxStateJumpExprs UL UR).jump_Ex = (vxWaveSumExprs CL CR UL UR P).wave_sum_Ex) := by
  constructor
  . simp [vxStateJumpExprs, vxWaveSumExprs, vxWaveFamilyExprs]
    ring_nf
  . simp [vxStateJumpExprs, vxWaveSumExprs, vxWaveFamilyExprs]
    ring_nf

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
  {
    speed1 := -((max (abs vx_L) (abs vx_R)))
    speed2 := (max (abs vx_L) (abs vx_R))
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
  {
    speed1 := -((max (abs ((q * Ex_L) / m)) (abs ((q * Ex_R) / m))))
    speed2 := (max (abs ((q * Ex_L) / m)) (abs ((q * Ex_R) / m)))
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
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_f * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_f * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_Ex := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))
  }

noncomputable def vxLeftFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_f := 
      ((vxWaveFamilyExprs CL CR UL UR P).wave1.wave_f * (min (vxSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((vxWaveFamilyExprs CL CR UL UR P).wave2.wave_f * (min (vxSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_Ex := 
      ((vxWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex * (min (vxSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((vxWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex * (min (vxSpeedFamilyExprs CL CR UL UR P).speed2 0.0))
  }

noncomputable def xRightFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_f := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_f * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_f * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_Ex := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))
  }

noncomputable def vxRightFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_f := 
      ((vxWaveFamilyExprs CL CR UL UR P).wave1.wave_f * (max (vxSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((vxWaveFamilyExprs CL CR UL UR P).wave2.wave_f * (max (vxSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_Ex := 
      ((vxWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex * (max (vxSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((vxWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex * (max (vxSpeedFamilyExprs CL CR UL UR P).speed2 0.0))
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
    ((xLeftFluctuationExprs C C U U P).fluctuation_f) = 0.0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_Ex) = 0.0 := by
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp

theorem vxLeftFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((vxLeftFluctuationExprs C C U U P).fluctuation_f) = 0.0 ∧
    ((vxLeftFluctuationExprs C C U U P).fluctuation_Ex) = 0.0 := by
  constructor
  . simp [vxLeftFluctuationExprs, vxWaveFamilyExprs, vxSpeedFamilyExprs]
    ring_nf
    field_simp
  . simp [vxLeftFluctuationExprs, vxWaveFamilyExprs, vxSpeedFamilyExprs]
    ring_nf
    field_simp

theorem xRightFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((xRightFluctuationExprs C C U U P).fluctuation_f) = 0.0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_Ex) = 0.0 := by
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp

theorem vxRightFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((vxRightFluctuationExprs C C U U P).fluctuation_f) = 0.0 ∧
    ((vxRightFluctuationExprs C C U U P).fluctuation_Ex) = 0.0 := by
  constructor
  . simp [vxRightFluctuationExprs, vxWaveFamilyExprs, vxSpeedFamilyExprs]
    ring_nf
    field_simp
  . simp [vxRightFluctuationExprs, vxWaveFamilyExprs, vxSpeedFamilyExprs]
    ring_nf
    field_simp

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

theorem xFluxConservative (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters)
    (Speed1Nondegenerate : (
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
      (-((max (abs vx_L) (abs vx_R))) ≠ 0)))
    (Speed2Nondegenerate : (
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
      ((max (abs vx_L) (abs vx_R)) ≠ 0))) : 
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_f = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_f) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_Ex = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ex) := by
  constructor
  . simp [xFluxJumpExprs, xFluctuationSumExprs]
    simp [xFluxExprs, xLeftFluctuationExprs, xRightFluctuationExprs]
    ring_nf
    simp [xWaveFamilyExprs, xSpeedFamilyExprs]
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]
    ring_nf
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]
  . simp [xFluxJumpExprs, xFluctuationSumExprs]
    simp [xFluxExprs, xLeftFluctuationExprs, xRightFluctuationExprs]
    ring_nf
    simp [xWaveFamilyExprs, xSpeedFamilyExprs]
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]

theorem vxFluxConservative (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters)
    (Speed1Nondegenerate : (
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
      (-((max (abs ((q * Ex_L) / m)) (abs ((q * Ex_R) / m)))) ≠ 0)))
    (Speed2Nondegenerate : (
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
      ((max (abs ((q * Ex_L) / m)) (abs ((q * Ex_R) / m))) ≠ 0))) : 
    ((vxFluxJumpExprs CL CR UL UR P).flux_jump_f = (vxFluctuationSumExprs CL CR UL UR P).fluctuation_sum_f) ∧
    ((vxFluxJumpExprs CL CR UL UR P).flux_jump_Ex = (vxFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ex) := by
  constructor
  . simp [vxFluxJumpExprs, vxFluctuationSumExprs]
    simp [vxFluxExprs, vxLeftFluctuationExprs, vxRightFluctuationExprs]
    ring_nf
    simp [vxWaveFamilyExprs, vxSpeedFamilyExprs]
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]
    ring_nf
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]
  . simp [vxFluxJumpExprs, vxFluctuationSumExprs]
    simp [vxFluxExprs, vxLeftFluctuationExprs, vxRightFluctuationExprs]
    ring_nf
    simp [vxWaveFamilyExprs, vxSpeedFamilyExprs]
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]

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
    reconstruction_f := (f - ((1 / 2 : Real) * ((max 0.0 (min (f - f_L) (f_R - f))) + (min 0.0 (max (f - f_L) (f_R -
      f))))))
    reconstruction_Ex := (Ex - ((1 / 2 : Real) * ((max 0.0 (min (Ex - Ex_L) (Ex_R - Ex))) + (min 0.0 (max (Ex - Ex_L)
      (Ex_R - Ex))))))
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
    reconstruction_f := (f - ((1 / 2 : Real) * ((max 0.0 (min (f - f_L) (f_R - f))) + (min 0.0 (max (f - f_L) (f_R -
      f))))))
    reconstruction_Ex := (Ex - ((1 / 2 : Real) * ((max 0.0 (min (Ex - Ex_L) (Ex_R - Ex))) + (min 0.0 (max (Ex - Ex_L)
      (Ex_R - Ex))))))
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
    reconstruction_f := (f + ((1 / 2 : Real) * ((max 0.0 (min (f - f_L) (f_R - f))) + (min 0.0 (max (f - f_L) (f_R -
      f))))))
    reconstruction_Ex := (Ex + ((1 / 2 : Real) * ((max 0.0 (min (Ex - Ex_L) (Ex_R - Ex))) + (min 0.0 (max (Ex - Ex_L)
      (Ex_R - Ex))))))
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
    reconstruction_f := (f + ((1 / 2 : Real) * ((max 0.0 (min (f - f_L) (f_R - f))) + (min 0.0 (max (f - f_L) (f_R -
      f))))))
    reconstruction_Ex := (Ex + ((1 / 2 : Real) * ((max 0.0 (min (Ex - Ex_L) (Ex_R - Ex))) + (min 0.0 (max (Ex - Ex_L)
      (Ex_R - Ex))))))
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
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp

theorem vxLeftReconstructionConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((vxLeftReconstructionExprs C C C U U U P).reconstruction_f) = U.f ∧
    ((vxLeftReconstructionExprs C C C U U U P).reconstruction_Ex) = U.Ex := by
  constructor
  . simp [vxLeftReconstructionExprs]
    ring_nf
    simp
  . simp [vxLeftReconstructionExprs]
    ring_nf
    simp

theorem xRightReconstructionConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((xRightReconstructionExprs C C C U U U P).reconstruction_f) = U.f ∧
    ((xRightReconstructionExprs C C C U U U P).reconstruction_Ex) = U.Ex := by
  constructor
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  . simp [xRightReconstructionExprs]
    ring_nf
    simp

theorem vxRightReconstructionConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((vxRightReconstructionExprs C C C U U U P).reconstruction_f) = U.f ∧
    ((vxRightReconstructionExprs C C C U U U P).reconstruction_Ex) = U.Ex := by
  constructor
  . simp [vxRightReconstructionExprs]
    ring_nf
    simp
  . simp [vxRightReconstructionExprs]
    ring_nf
    simp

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
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp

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
  . simp [vxLeftReconstructionExprs]
    ring_nf
    simp
  . simp [vxLeftReconstructionExprs]
    ring_nf
    simp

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
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  . simp [xRightReconstructionExprs]
    ring_nf
    simp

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
  . simp [vxRightReconstructionExprs]
    ring_nf
    simp
  . simp [vxRightReconstructionExprs]
    ring_nf
    simp

theorem xReconstructionSymmetric (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) :
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_f) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_f) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_Ex) := by
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs]
    ring_nf
    field_simp
    simp only [min_def, max_def]
    split_ifs <;> linarith
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs]
    ring_nf
    field_simp
    simp only [min_def, max_def]
    split_ifs <;> linarith

theorem vxReconstructionSymmetric (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) :
    ((vxLeftReconstructionExprs CL C CR UL U UR P).reconstruction_f) = ((vxRightReconstructionExprs CR C CL UR U UL P).reconstruction_f) ∧
    ((vxLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = ((vxRightReconstructionExprs CR C CL UR U UL P).reconstruction_Ex) := by
  constructor
  . simp [vxLeftReconstructionExprs, vxRightReconstructionExprs]
    ring_nf
    field_simp
    simp only [min_def, max_def]
    split_ifs <;> linarith
  . simp [vxLeftReconstructionExprs, vxRightReconstructionExprs]
    ring_nf
    field_simp
    simp only [min_def, max_def]
    split_ifs <;> linarith

end es_vlasov_1x1v_minmod
                