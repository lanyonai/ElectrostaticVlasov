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

namespace es_vlasov_2x2v

structure Coordinates where
  x : Real
  y : Real
  vx : Real
  vy : Real

structure State where
  f : Real
  Ex : Real
  Ey : Real

structure Parameters where
  q : Real
  m : Real

structure Flux where
  flux_f : Real
  flux_Ex : Real
  flux_Ey : Real

structure Fluxes4D where
  xFlux : Flux
  yFlux : Flux
  vxFlux : Flux
  vyFlux : Flux

noncomputable def xFluxExprs (C : Coordinates) (P : Parameters) (U : State) : Flux :=
  let x := C.x
  let y := C.y
  let vx := C.vx
  let vy := C.vy
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey

  {
    flux_f := (vx * f)
    flux_Ex := 0
    flux_Ey := 0
  }

noncomputable def yFluxExprs (C : Coordinates) (P : Parameters) (U : State) : Flux :=
  let x := C.x
  let y := C.y
  let vx := C.vx
  let vy := C.vy
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey

  {
    flux_f := (vy * f)
    flux_Ex := 0
    flux_Ey := 0
  }

noncomputable def vxFluxExprs (C : Coordinates) (P : Parameters) (U : State) : Flux :=
  let x := C.x
  let y := C.y
  let vx := C.vx
  let vy := C.vy
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey

  {
    flux_f := (((q * Ex) * f) / m)
    flux_Ex := 0
    flux_Ey := 0
  }

noncomputable def vyFluxExprs (C : Coordinates) (P : Parameters) (U : State) : Flux :=
  let x := C.x
  let y := C.y
  let vx := C.vx
  let vy := C.vy
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey

  {
    flux_f := (((q * Ey) * f) / m)
    flux_Ex := 0
    flux_Ey := 0
  }

noncomputable def fluxes (C : Coordinates) (P : Parameters) (U : State) : Fluxes4D :=
  {
    xFlux := xFluxExprs C P U
    yFlux := yFluxExprs C P U
    vxFlux := vxFluxExprs C P U
    vyFlux := vyFluxExprs C P U
  }

structure WaveSpeed where
  mu1 : Real
  mu2 : Real
  mu3 : Real

structure WaveSpeedEstimate4D where
  xWaveSpeed : WaveSpeed
  yWaveSpeed : WaveSpeed
  vxWaveSpeed : WaveSpeed
  vyWaveSpeed : WaveSpeed

noncomputable def xWaveSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : WaveSpeed :=
  let x := C.x
  let y := C.y
  let vx := C.vx
  let vy := C.vy
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey

  {
    mu1 := vx
    mu2 := 0
    mu3 := 0
  }

noncomputable def yWaveSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : WaveSpeed :=
  let x := C.x
  let y := C.y
  let vx := C.vx
  let vy := C.vy
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey

  {
    mu1 := vy
    mu2 := 0
    mu3 := 0
  }

noncomputable def vxWaveSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : WaveSpeed :=
  let x := C.x
  let y := C.y
  let vx := C.vx
  let vy := C.vy
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey

  {
    mu1 := ((q * Ex) / m)
    mu2 := 0
    mu3 := 0
  }

noncomputable def vyWaveSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : WaveSpeed :=
  let x := C.x
  let y := C.y
  let vx := C.vx
  let vy := C.vy
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey

  {
    mu1 := ((q * Ey) / m)
    mu2 := 0
    mu3 := 0
  }

noncomputable def wavespeeds (C : Coordinates) (P : Parameters) (U : State) : WaveSpeedEstimate4D :=
  {
    xWaveSpeed := xWaveSpeedExprs C P U
    yWaveSpeed := yWaveSpeedExprs C P U
    vxWaveSpeed := vxWaveSpeedExprs C P U
    vyWaveSpeed := vyWaveSpeedExprs C P U
  }

structure StateGradient where
  d_f : Real
  d_Ex : Real
  d_Ey : Real

structure FluxJacobian where
  flux_f : StateGradient
  flux_Ex : StateGradient
  flux_Ey : StateGradient

structure FluxJacobians4D where
  xFluxJacobian : FluxJacobian
  yFluxJacobian : FluxJacobian
  vxFluxJacobian : FluxJacobian
  vyFluxJacobian : FluxJacobian

noncomputable def xFluxJacobianExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobian :=
  let x := C.x
  let y := C.y
  let vx := C.vx
  let vy := C.vy
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey

  {
    flux_f :=
      {
        d_f := vx
        d_Ex := 0
        d_Ey := 0
      }
    flux_Ex :=
      {
        d_f := 0
        d_Ex := 0
        d_Ey := 0
      }
    flux_Ey :=
      {
        d_f := 0
        d_Ex := 0
        d_Ey := 0
      }
  }

noncomputable def yFluxJacobianExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobian :=
  let x := C.x
  let y := C.y
  let vx := C.vx
  let vy := C.vy
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey

  {
    flux_f :=
      {
        d_f := vy
        d_Ex := 0
        d_Ey := 0
      }
    flux_Ex :=
      {
        d_f := 0
        d_Ex := 0
        d_Ey := 0
      }
    flux_Ey :=
      {
        d_f := 0
        d_Ex := 0
        d_Ey := 0
      }
  }

noncomputable def vxFluxJacobianExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobian :=
  let x := C.x
  let y := C.y
  let vx := C.vx
  let vy := C.vy
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey
  let expr1 := (m * m)
  {
    flux_f :=
      {
        d_f := ((m * (q * Ex)) / expr1)
        d_Ex := ((m * (q * f)) / expr1)
        d_Ey := 0
      }
    flux_Ex :=
      {
        d_f := 0
        d_Ex := 0
        d_Ey := 0
      }
    flux_Ey :=
      {
        d_f := 0
        d_Ex := 0
        d_Ey := 0
      }
  }

noncomputable def vyFluxJacobianExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobian :=
  let x := C.x
  let y := C.y
  let vx := C.vx
  let vy := C.vy
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey
  let expr1 := (m * m)
  {
    flux_f :=
      {
        d_f := ((m * (q * Ey)) / expr1)
        d_Ex := 0
        d_Ey := ((m * (q * f)) / expr1)
      }
    flux_Ex :=
      {
        d_f := 0
        d_Ex := 0
        d_Ey := 0
      }
    flux_Ey :=
      {
        d_f := 0
        d_Ex := 0
        d_Ey := 0
      }
  }

noncomputable def fluxJacobians (C : Coordinates) (P : Parameters) (U : State) : FluxJacobians4D :=
  {
    xFluxJacobian := xFluxJacobianExprs C P U
    yFluxJacobian := yFluxJacobianExprs C P U
    vxFluxJacobian := vxFluxJacobianExprs C P U
    vyFluxJacobian := vyFluxJacobianExprs C P U
  }

structure FluxJacobianEigen where
  lambda1 : Real
  lambda2 : Real
  lambda3 : Real

structure FluxJacobianEigendecomposition4D where
  xFluxJacobianEigen : FluxJacobianEigen
  yFluxJacobianEigen : FluxJacobianEigen
  vxFluxJacobianEigen : FluxJacobianEigen
  vyFluxJacobianEigen : FluxJacobianEigen

noncomputable def xFluxJacobianEigenExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigen :=
  let x := C.x
  let y := C.y
  let vx := C.vx
  let vy := C.vy
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey

  {
    lambda1 := vx
    lambda2 := 0
    lambda3 := 0
  }

noncomputable def yFluxJacobianEigenExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigen :=
  let x := C.x
  let y := C.y
  let vx := C.vx
  let vy := C.vy
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey

  {
    lambda1 := vy
    lambda2 := 0
    lambda3 := 0
  }

noncomputable def vxFluxJacobianEigenExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigen :=
  let x := C.x
  let y := C.y
  let vx := C.vx
  let vy := C.vy
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey

  {
    lambda1 := ((q * Ex) / m)
    lambda2 := 0
    lambda3 := 0
  }

noncomputable def vyFluxJacobianEigenExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigen :=
  let x := C.x
  let y := C.y
  let vx := C.vx
  let vy := C.vy
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey

  {
    lambda1 := ((q * Ey) / m)
    lambda2 := 0
    lambda3 := 0
  }

noncomputable def fluxJacobianEigenvalues (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigendecomposition4D :=
  {
    xFluxJacobianEigen := xFluxJacobianEigenExprs C P U
    yFluxJacobianEigen := yFluxJacobianEigenExprs C P U
    vxFluxJacobianEigen := vxFluxJacobianEigenExprs C P U
    vyFluxJacobianEigen := vyFluxJacobianEigenExprs C P U
  }

theorem xHyperbolicity (C : Coordinates) (P : Parameters) (U : State) :
    (∃ r1 : Real, r1 = (xFluxJacobianEigenExprs C P U).lambda1) ∧
    (∃ r2 : Real, r2 = (xFluxJacobianEigenExprs C P U).lambda2) ∧
    (∃ r3 : Real, r3 = (xFluxJacobianEigenExprs C P U).lambda3) := by
  constructor
  . refine ⟨(xFluxJacobianEigenExprs C P U).lambda1, rfl⟩
  constructor
  . refine ⟨(xFluxJacobianEigenExprs C P U).lambda2, rfl⟩
  . refine ⟨(xFluxJacobianEigenExprs C P U).lambda3, rfl⟩

theorem yHyperbolicity (C : Coordinates) (P : Parameters) (U : State) :
    (∃ r1 : Real, r1 = (yFluxJacobianEigenExprs C P U).lambda1) ∧
    (∃ r2 : Real, r2 = (yFluxJacobianEigenExprs C P U).lambda2) ∧
    (∃ r3 : Real, r3 = (yFluxJacobianEigenExprs C P U).lambda3) := by
  constructor
  . refine ⟨(yFluxJacobianEigenExprs C P U).lambda1, rfl⟩
  constructor
  . refine ⟨(yFluxJacobianEigenExprs C P U).lambda2, rfl⟩
  . refine ⟨(yFluxJacobianEigenExprs C P U).lambda3, rfl⟩

theorem vxHyperbolicity (C : Coordinates) (P : Parameters) (U : State) :
    (∃ r1 : Real, r1 = (vxFluxJacobianEigenExprs C P U).lambda1) ∧
    (∃ r2 : Real, r2 = (vxFluxJacobianEigenExprs C P U).lambda2) ∧
    (∃ r3 : Real, r3 = (vxFluxJacobianEigenExprs C P U).lambda3) := by
  constructor
  . refine ⟨(vxFluxJacobianEigenExprs C P U).lambda1, rfl⟩
  constructor
  . refine ⟨(vxFluxJacobianEigenExprs C P U).lambda2, rfl⟩
  . refine ⟨(vxFluxJacobianEigenExprs C P U).lambda3, rfl⟩

theorem vyHyperbolicity (C : Coordinates) (P : Parameters) (U : State) :
    (∃ r1 : Real, r1 = (vyFluxJacobianEigenExprs C P U).lambda1) ∧
    (∃ r2 : Real, r2 = (vyFluxJacobianEigenExprs C P U).lambda2) ∧
    (∃ r3 : Real, r3 = (vyFluxJacobianEigenExprs C P U).lambda3) := by
  constructor
  . refine ⟨(vyFluxJacobianEigenExprs C P U).lambda1, rfl⟩
  constructor
  . refine ⟨(vyFluxJacobianEigenExprs C P U).lambda2, rfl⟩
  . refine ⟨(vyFluxJacobianEigenExprs C P U).lambda3, rfl⟩

theorem xWaveStability (C : Coordinates) (P : Parameters) (U : State) :
    ((abs (xWaveSpeedExprs C P U).mu1) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda1)) ∧
    ((abs (xWaveSpeedExprs C P U).mu2) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda2)) ∧
    ((abs (xWaveSpeedExprs C P U).mu3) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda3)) := by
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs] <;> ring_nf
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs] <;> ring_nf

theorem yWaveStability (C : Coordinates) (P : Parameters) (U : State) :
    ((abs (yWaveSpeedExprs C P U).mu1) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda1)) ∧
    ((abs (yWaveSpeedExprs C P U).mu2) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda2)) ∧
    ((abs (yWaveSpeedExprs C P U).mu3) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda3)) := by
  constructor
  . simp [yWaveSpeedExprs, yFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [yWaveSpeedExprs, yFluxJacobianEigenExprs] <;> ring_nf
  . simp [yWaveSpeedExprs, yFluxJacobianEigenExprs] <;> ring_nf

theorem vxWaveStability (C : Coordinates) (P : Parameters) (U : State) :
    ((abs (vxWaveSpeedExprs C P U).mu1) ≥ (abs (vxFluxJacobianEigenExprs C P U).lambda1)) ∧
    ((abs (vxWaveSpeedExprs C P U).mu2) ≥ (abs (vxFluxJacobianEigenExprs C P U).lambda2)) ∧
    ((abs (vxWaveSpeedExprs C P U).mu3) ≥ (abs (vxFluxJacobianEigenExprs C P U).lambda3)) := by
  constructor
  . simp [vxWaveSpeedExprs, vxFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [vxWaveSpeedExprs, vxFluxJacobianEigenExprs] <;> ring_nf
  . simp [vxWaveSpeedExprs, vxFluxJacobianEigenExprs] <;> ring_nf

theorem vyWaveStability (C : Coordinates) (P : Parameters) (U : State) :
    ((abs (vyWaveSpeedExprs C P U).mu1) ≥ (abs (vyFluxJacobianEigenExprs C P U).lambda1)) ∧
    ((abs (vyWaveSpeedExprs C P U).mu2) ≥ (abs (vyFluxJacobianEigenExprs C P U).lambda2)) ∧
    ((abs (vyWaveSpeedExprs C P U).mu3) ≥ (abs (vyFluxJacobianEigenExprs C P U).lambda3)) := by
  constructor
  . simp [vyWaveSpeedExprs, vyFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [vyWaveSpeedExprs, vyFluxJacobianEigenExprs] <;> ring_nf
  . simp [vyWaveSpeedExprs, vyFluxJacobianEigenExprs] <;> ring_nf

structure SpatialGradient where
  f_x : Real
  Ex_x : Real
  Ey_x : Real
  f_y : Real
  Ex_y : Real
  Ey_y : Real
  f_vx : Real
  Ex_vx : Real
  Ey_vx : Real
  f_vy : Real
  Ex_vy : Real
  Ey_vy : Real

structure DiffusiveFlux where
  diffusive_flux_f : Real
  diffusive_flux_Ex : Real
  diffusive_flux_Ey : Real

structure DiffusiveFluxes4D where
  xDiffusiveFlux : DiffusiveFlux
  yDiffusiveFlux : DiffusiveFlux
  vxDiffusiveFlux : DiffusiveFlux
  vyDiffusiveFlux : DiffusiveFlux

noncomputable def xDiffusiveFluxExprs (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFlux :=
  let x := C.x
  let y := C.y
  let vx := C.vx
  let vy := C.vy
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey
  let f_x := DU.f_x
  let Ex_x := DU.Ex_x
  let Ey_x := DU.Ey_x
  let f_y := DU.f_y
  let Ex_y := DU.Ex_y
  let Ey_y := DU.Ey_y
  let f_vx := DU.f_vx
  let Ex_vx := DU.Ex_vx
  let Ey_vx := DU.Ey_vx
  let f_vy := DU.f_vy
  let Ex_vy := DU.Ex_vy
  let Ey_vy := DU.Ey_vy

  {
    diffusive_flux_f := 0
    diffusive_flux_Ex := 0
    diffusive_flux_Ey := 0
  }

noncomputable def yDiffusiveFluxExprs (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFlux :=
  let x := C.x
  let y := C.y
  let vx := C.vx
  let vy := C.vy
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey
  let f_x := DU.f_x
  let Ex_x := DU.Ex_x
  let Ey_x := DU.Ey_x
  let f_y := DU.f_y
  let Ex_y := DU.Ex_y
  let Ey_y := DU.Ey_y
  let f_vx := DU.f_vx
  let Ex_vx := DU.Ex_vx
  let Ey_vx := DU.Ey_vx
  let f_vy := DU.f_vy
  let Ex_vy := DU.Ex_vy
  let Ey_vy := DU.Ey_vy

  {
    diffusive_flux_f := 0
    diffusive_flux_Ex := 0
    diffusive_flux_Ey := 0
  }

noncomputable def vxDiffusiveFluxExprs (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFlux :=
  let x := C.x
  let y := C.y
  let vx := C.vx
  let vy := C.vy
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey
  let f_x := DU.f_x
  let Ex_x := DU.Ex_x
  let Ey_x := DU.Ey_x
  let f_y := DU.f_y
  let Ex_y := DU.Ex_y
  let Ey_y := DU.Ey_y
  let f_vx := DU.f_vx
  let Ex_vx := DU.Ex_vx
  let Ey_vx := DU.Ey_vx
  let f_vy := DU.f_vy
  let Ex_vy := DU.Ex_vy
  let Ey_vy := DU.Ey_vy

  {
    diffusive_flux_f := 0
    diffusive_flux_Ex := 0
    diffusive_flux_Ey := 0
  }

noncomputable def vyDiffusiveFluxExprs (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFlux :=
  let x := C.x
  let y := C.y
  let vx := C.vx
  let vy := C.vy
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey
  let f_x := DU.f_x
  let Ex_x := DU.Ex_x
  let Ey_x := DU.Ey_x
  let f_y := DU.f_y
  let Ex_y := DU.Ex_y
  let Ey_y := DU.Ey_y
  let f_vx := DU.f_vx
  let Ex_vx := DU.Ex_vx
  let Ey_vx := DU.Ey_vx
  let f_vy := DU.f_vy
  let Ex_vy := DU.Ex_vy
  let Ey_vy := DU.Ey_vy

  {
    diffusive_flux_f := 0
    diffusive_flux_Ex := 0
    diffusive_flux_Ey := 0
  }

noncomputable def diffusiveFluxes (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFluxes4D :=
  {
    xDiffusiveFlux := xDiffusiveFluxExprs C P U DU
    yDiffusiveFlux := yDiffusiveFluxExprs C P U DU
    vxDiffusiveFlux := vxDiffusiveFluxExprs C P U DU
    vyDiffusiveFlux := vyDiffusiveFluxExprs C P U DU
  }

theorem xDiffusiveFluxConsistency (C : Coordinates) (U : State) (P : Parameters) :
    let DU : SpatialGradient :=
      {
        f_x := 0
        Ex_x := 0
        Ey_x := 0
        f_y := 0
        Ex_y := 0
        Ey_y := 0
        f_vx := 0
        Ex_vx := 0
        Ey_vx := 0
        f_vy := 0
        Ex_vy := 0
        Ey_vy := 0
      }
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_f) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_Ex) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_Ey) = 0 := by
  constructor
  . simp only [xDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [xDiffusiveFluxExprs] <;> ring_nf
  . simp only [xDiffusiveFluxExprs] <;> ring_nf

theorem yDiffusiveFluxConsistency (C : Coordinates) (U : State) (P : Parameters) :
    let DU : SpatialGradient :=
      {
        f_x := 0
        Ex_x := 0
        Ey_x := 0
        f_y := 0
        Ex_y := 0
        Ey_y := 0
        f_vx := 0
        Ex_vx := 0
        Ey_vx := 0
        f_vy := 0
        Ex_vy := 0
        Ey_vy := 0
      }
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_f) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_Ex) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_Ey) = 0 := by
  constructor
  . simp only [yDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [yDiffusiveFluxExprs] <;> ring_nf
  . simp only [yDiffusiveFluxExprs] <;> ring_nf

theorem vxDiffusiveFluxConsistency (C : Coordinates) (U : State) (P : Parameters) :
    let DU : SpatialGradient :=
      {
        f_x := 0
        Ex_x := 0
        Ey_x := 0
        f_y := 0
        Ex_y := 0
        Ey_y := 0
        f_vx := 0
        Ex_vx := 0
        Ey_vx := 0
        f_vy := 0
        Ex_vy := 0
        Ey_vy := 0
      }
    ((vxDiffusiveFluxExprs C P U DU).diffusive_flux_f) = 0 ∧
    ((vxDiffusiveFluxExprs C P U DU).diffusive_flux_Ex) = 0 ∧
    ((vxDiffusiveFluxExprs C P U DU).diffusive_flux_Ey) = 0 := by
  constructor
  . simp only [vxDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [vxDiffusiveFluxExprs] <;> ring_nf
  . simp only [vxDiffusiveFluxExprs] <;> ring_nf

theorem vyDiffusiveFluxConsistency (C : Coordinates) (U : State) (P : Parameters) :
    let DU : SpatialGradient :=
      {
        f_x := 0
        Ex_x := 0
        Ey_x := 0
        f_y := 0
        Ex_y := 0
        Ey_y := 0
        f_vx := 0
        Ex_vx := 0
        Ey_vx := 0
        f_vy := 0
        Ex_vy := 0
        Ey_vy := 0
      }
    ((vyDiffusiveFluxExprs C P U DU).diffusive_flux_f) = 0 ∧
    ((vyDiffusiveFluxExprs C P U DU).diffusive_flux_Ex) = 0 ∧
    ((vyDiffusiveFluxExprs C P U DU).diffusive_flux_Ey) = 0 := by
  constructor
  . simp only [vyDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [vyDiffusiveFluxExprs] <;> ring_nf
  . simp only [vyDiffusiveFluxExprs] <;> ring_nf

structure Source where
  source_f : Real
  source_Ex : Real
  source_Ey : Real

noncomputable def SourceExprs (C : Coordinates) (P : Parameters) (U : State) : Source :=
  let x := C.x
  let y := C.y
  let vx := C.vx
  let vy := C.vy
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey

  {
    source_f := 0
    source_Ex := 0
    source_Ey := 0
  }

structure SourceSpeed where
  mu1 : Real
  mu2 : Real
  mu3 : Real

noncomputable def SourceSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : SourceSpeed :=
  let x := C.x
  let y := C.y
  let vx := C.vx
  let vy := C.vy
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey

  {
    mu1 := 0
    mu2 := 0
    mu3 := 0
  }

structure SourceJacobian where
  source_f : StateGradient
  source_Ex : StateGradient
  source_Ey : StateGradient

noncomputable def SourceJacobianExprs (C : Coordinates) (P : Parameters) (U : State) : SourceJacobian :=
  let x := C.x
  let y := C.y
  let vx := C.vx
  let vy := C.vy
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey

  {
    source_f :=
      {
        d_f := 0
        d_Ex := 0
        d_Ey := 0
      }
    source_Ex :=
      {
        d_f := 0
        d_Ex := 0
        d_Ey := 0
      }
    source_Ey :=
      {
        d_f := 0
        d_Ex := 0
        d_Ey := 0
      }
  }

structure SourceJacobianEigen where
  lambda1 : Real
  lambda2 : Real
  lambda3 : Real

noncomputable def SourceJacobianEigenExprs (C : Coordinates) (P : Parameters) (U : State) : SourceJacobianEigen :=
  let x := C.x
  let y := C.y
  let vx := C.vx
  let vy := C.vy
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey

  {
    lambda1 := 0
    lambda2 := 0
    lambda3 := 0
  }

theorem SourceHyperbolicity (C : Coordinates) (P : Parameters) (U : State) :
    (∃ r1 : Real, r1 = (SourceJacobianEigenExprs C P U).lambda1) ∧
    (∃ r2 : Real, r2 = (SourceJacobianEigenExprs C P U).lambda2) ∧
    (∃ r3 : Real, r3 = (SourceJacobianEigenExprs C P U).lambda3) := by
  constructor
  . refine ⟨(SourceJacobianEigenExprs C P U).lambda1, rfl⟩
  constructor
  . refine ⟨(SourceJacobianEigenExprs C P U).lambda2, rfl⟩
  . refine ⟨(SourceJacobianEigenExprs C P U).lambda3, rfl⟩

theorem SourceStability (C : Coordinates) (P : Parameters) (U : State) :
    ((abs (SourceSpeedExprs C P U).mu1) ≥ (abs (SourceJacobianEigenExprs C P U).lambda1)) ∧
    ((abs (SourceSpeedExprs C P U).mu2) ≥ (abs (SourceJacobianEigenExprs C P U).lambda2)) ∧
    ((abs (SourceSpeedExprs C P U).mu3) ≥ (abs (SourceJacobianEigenExprs C P U).lambda3)) := by
  constructor
  . simp [SourceSpeedExprs, SourceJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [SourceSpeedExprs, SourceJacobianEigenExprs] <;> ring_nf
  . simp [SourceSpeedExprs, SourceJacobianEigenExprs] <;> ring_nf

end es_vlasov_2x2v

namespace es_vlasov_2x2v_lax_friedrichs

open es_vlasov_2x2v

structure Wave where
  wave_f : Real
  wave_Ex : Real
  wave_Ey : Real

structure WaveFamily where
  wave1 : Wave
  wave2 : Wave

structure Waves4D where
  xWaveFamily : WaveFamily
  yWaveFamily : WaveFamily
  vxWaveFamily : WaveFamily
  vyWaveFamily : WaveFamily

noncomputable def xWaveFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let vx_L := CL.vx
  let vx_R := CR.vx
  let vy_L := CL.vy
  let vy_R := CR.vy
  let f_L := UL.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey_R := UR.Ey
  let q := P.q
  let m := P.m
  let expr1 := (f_R - f_L)
  let expr2 := (max (abs vx_L) (abs vx_R))
  let expr3 := (((vx_R * f_R) - (vx_L * f_L)) / expr2)
  let expr4 := (Ex_R - Ex_L)
  let expr5 := (0 - 0)
  let expr6 := (expr5 / expr2)
  let expr7 := (Ey_R - Ey_L)
  let expr8 := (max (abs vy_L) (abs vy_R))
  let expr9 := (((vy_R * f_R) - (vy_L * f_L)) / expr8)
  let expr10 := (expr5 / expr8)
  let expr11 := (q * Ex_R)
  let expr12 := (q * Ex_L)
  let expr13 := (max (abs (expr12 / m)) (abs (expr11 / m)))
  let expr14 := ((((expr11 * f_R) / m) - ((expr12 * f_L) / m)) / expr13)
  let expr15 := (expr5 / expr13)
  let expr16 := (q * Ey_R)
  let expr17 := (q * Ey_L)
  let expr18 := (max (abs (expr17 / m)) (abs (expr16 / m)))
  let expr19 := ((((expr16 * f_R) / m) - ((expr17 * f_L) / m)) / expr18)
  let expr20 := (expr5 / expr18)
  {
    wave1 :=
      {
        wave_f := ((1 / 2 : Real) * (expr1 - expr3))
        wave_Ex := ((1 / 2 : Real) * (expr4 - expr6))
        wave_Ey := ((1 / 2 : Real) * (expr7 - expr6))
      }
    wave2 :=
      {
        wave_f := ((1 / 2 : Real) * (expr1 + expr3))
        wave_Ex := ((1 / 2 : Real) * (expr4 + expr6))
        wave_Ey := ((1 / 2 : Real) * (expr7 + expr6))
      }
  }

noncomputable def yWaveFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let vx_L := CL.vx
  let vx_R := CR.vx
  let vy_L := CL.vy
  let vy_R := CR.vy
  let f_L := UL.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey_R := UR.Ey
  let q := P.q
  let m := P.m
  let expr1 := (f_R - f_L)
  let expr2 := (max (abs vx_L) (abs vx_R))
  let expr3 := (((vx_R * f_R) - (vx_L * f_L)) / expr2)
  let expr4 := (Ex_R - Ex_L)
  let expr5 := (0 - 0)
  let expr6 := (expr5 / expr2)
  let expr7 := (Ey_R - Ey_L)
  let expr8 := (max (abs vy_L) (abs vy_R))
  let expr9 := (((vy_R * f_R) - (vy_L * f_L)) / expr8)
  let expr10 := (expr5 / expr8)
  let expr11 := (q * Ex_R)
  let expr12 := (q * Ex_L)
  let expr13 := (max (abs (expr12 / m)) (abs (expr11 / m)))
  let expr14 := ((((expr11 * f_R) / m) - ((expr12 * f_L) / m)) / expr13)
  let expr15 := (expr5 / expr13)
  let expr16 := (q * Ey_R)
  let expr17 := (q * Ey_L)
  let expr18 := (max (abs (expr17 / m)) (abs (expr16 / m)))
  let expr19 := ((((expr16 * f_R) / m) - ((expr17 * f_L) / m)) / expr18)
  let expr20 := (expr5 / expr18)
  {
    wave1 :=
      {
        wave_f := ((1 / 2 : Real) * (expr1 - expr9))
        wave_Ex := ((1 / 2 : Real) * (expr4 - expr10))
        wave_Ey := ((1 / 2 : Real) * (expr7 - expr10))
      }
    wave2 :=
      {
        wave_f := ((1 / 2 : Real) * (expr1 + expr9))
        wave_Ex := ((1 / 2 : Real) * (expr4 + expr10))
        wave_Ey := ((1 / 2 : Real) * (expr7 + expr10))
      }
  }

noncomputable def vxWaveFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let vx_L := CL.vx
  let vx_R := CR.vx
  let vy_L := CL.vy
  let vy_R := CR.vy
  let f_L := UL.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey_R := UR.Ey
  let q := P.q
  let m := P.m
  let expr1 := (f_R - f_L)
  let expr2 := (max (abs vx_L) (abs vx_R))
  let expr3 := (((vx_R * f_R) - (vx_L * f_L)) / expr2)
  let expr4 := (Ex_R - Ex_L)
  let expr5 := (0 - 0)
  let expr6 := (expr5 / expr2)
  let expr7 := (Ey_R - Ey_L)
  let expr8 := (max (abs vy_L) (abs vy_R))
  let expr9 := (((vy_R * f_R) - (vy_L * f_L)) / expr8)
  let expr10 := (expr5 / expr8)
  let expr11 := (q * Ex_R)
  let expr12 := (q * Ex_L)
  let expr13 := (max (abs (expr12 / m)) (abs (expr11 / m)))
  let expr14 := ((((expr11 * f_R) / m) - ((expr12 * f_L) / m)) / expr13)
  let expr15 := (expr5 / expr13)
  let expr16 := (q * Ey_R)
  let expr17 := (q * Ey_L)
  let expr18 := (max (abs (expr17 / m)) (abs (expr16 / m)))
  let expr19 := ((((expr16 * f_R) / m) - ((expr17 * f_L) / m)) / expr18)
  let expr20 := (expr5 / expr18)
  {
    wave1 :=
      {
        wave_f := ((1 / 2 : Real) * (expr1 - expr14))
        wave_Ex := ((1 / 2 : Real) * (expr4 - expr15))
        wave_Ey := ((1 / 2 : Real) * (expr7 - expr15))
      }
    wave2 :=
      {
        wave_f := ((1 / 2 : Real) * (expr1 + expr14))
        wave_Ex := ((1 / 2 : Real) * (expr4 + expr15))
        wave_Ey := ((1 / 2 : Real) * (expr7 + expr15))
      }
  }

noncomputable def vyWaveFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let vx_L := CL.vx
  let vx_R := CR.vx
  let vy_L := CL.vy
  let vy_R := CR.vy
  let f_L := UL.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey_R := UR.Ey
  let q := P.q
  let m := P.m
  let expr1 := (f_R - f_L)
  let expr2 := (max (abs vx_L) (abs vx_R))
  let expr3 := (((vx_R * f_R) - (vx_L * f_L)) / expr2)
  let expr4 := (Ex_R - Ex_L)
  let expr5 := (0 - 0)
  let expr6 := (expr5 / expr2)
  let expr7 := (Ey_R - Ey_L)
  let expr8 := (max (abs vy_L) (abs vy_R))
  let expr9 := (((vy_R * f_R) - (vy_L * f_L)) / expr8)
  let expr10 := (expr5 / expr8)
  let expr11 := (q * Ex_R)
  let expr12 := (q * Ex_L)
  let expr13 := (max (abs (expr12 / m)) (abs (expr11 / m)))
  let expr14 := ((((expr11 * f_R) / m) - ((expr12 * f_L) / m)) / expr13)
  let expr15 := (expr5 / expr13)
  let expr16 := (q * Ey_R)
  let expr17 := (q * Ey_L)
  let expr18 := (max (abs (expr17 / m)) (abs (expr16 / m)))
  let expr19 := ((((expr16 * f_R) / m) - ((expr17 * f_L) / m)) / expr18)
  let expr20 := (expr5 / expr18)
  {
    wave1 :=
      {
        wave_f := ((1 / 2 : Real) * (expr1 - expr19))
        wave_Ex := ((1 / 2 : Real) * (expr4 - expr20))
        wave_Ey := ((1 / 2 : Real) * (expr7 - expr20))
      }
    wave2 :=
      {
        wave_f := ((1 / 2 : Real) * (expr1 + expr19))
        wave_Ex := ((1 / 2 : Real) * (expr4 + expr20))
        wave_Ey := ((1 / 2 : Real) * (expr7 + expr20))
      }
  }

noncomputable def waves (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Waves4D :=
  {
    xWaveFamily := xWaveFamilyExprs CL CR UL UR P
    yWaveFamily := yWaveFamilyExprs CL CR UL UR P
    vxWaveFamily := vxWaveFamilyExprs CL CR UL UR P
    vyWaveFamily := vyWaveFamilyExprs CL CR UL UR P
  }

theorem xWaveConsistency (C : Coordinates) (U : State) (P : Parameters) :
    ((xWaveFamilyExprs C C U U P).wave1.wave_f) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_f) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_Ex) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_Ex) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_Ey) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_Ey) = 0 := by
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp

theorem yWaveConsistency (C : Coordinates) (U : State) (P : Parameters) :
    ((yWaveFamilyExprs C C U U P).wave1.wave_f) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave2.wave_f) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave1.wave_Ex) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave2.wave_Ex) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave1.wave_Ey) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave2.wave_Ey) = 0 := by
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp

theorem vxWaveConsistency (C : Coordinates) (U : State) (P : Parameters) :
    ((vxWaveFamilyExprs C C U U P).wave1.wave_f) = 0 ∧
    ((vxWaveFamilyExprs C C U U P).wave2.wave_f) = 0 ∧
    ((vxWaveFamilyExprs C C U U P).wave1.wave_Ex) = 0 ∧
    ((vxWaveFamilyExprs C C U U P).wave2.wave_Ex) = 0 ∧
    ((vxWaveFamilyExprs C C U U P).wave1.wave_Ey) = 0 ∧
    ((vxWaveFamilyExprs C C U U P).wave2.wave_Ey) = 0 := by
  constructor
  . simp [vxWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [vxWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [vxWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [vxWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [vxWaveFamilyExprs] <;> ring_nf <;> field_simp
  . simp [vxWaveFamilyExprs] <;> ring_nf <;> field_simp

theorem vyWaveConsistency (C : Coordinates) (U : State) (P : Parameters) :
    ((vyWaveFamilyExprs C C U U P).wave1.wave_f) = 0 ∧
    ((vyWaveFamilyExprs C C U U P).wave2.wave_f) = 0 ∧
    ((vyWaveFamilyExprs C C U U P).wave1.wave_Ex) = 0 ∧
    ((vyWaveFamilyExprs C C U U P).wave2.wave_Ex) = 0 ∧
    ((vyWaveFamilyExprs C C U U P).wave1.wave_Ey) = 0 ∧
    ((vyWaveFamilyExprs C C U U P).wave2.wave_Ey) = 0 := by
  constructor
  . simp [vyWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [vyWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [vyWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [vyWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [vyWaveFamilyExprs] <;> ring_nf <;> field_simp
  . simp [vyWaveFamilyExprs] <;> ring_nf <;> field_simp

structure StateJump where
  jump_f : Real
  jump_Ex : Real
  jump_Ey : Real

structure StateJumps4D where
  xStateJump : StateJump
  yStateJump : StateJump
  vxStateJump : StateJump
  vyStateJump : StateJump

noncomputable def xStateJumpExprs (UL : State) (UR : State) : StateJump :=
  let f_L := UL.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey_R := UR.Ey
  {
    jump_f := f_R - f_L
    jump_Ex := Ex_R - Ex_L
    jump_Ey := Ey_R - Ey_L
  }

noncomputable def yStateJumpExprs (UL : State) (UR : State) : StateJump :=
  let f_L := UL.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey_R := UR.Ey
  {
    jump_f := f_R - f_L
    jump_Ex := Ex_R - Ex_L
    jump_Ey := Ey_R - Ey_L
  }

noncomputable def vxStateJumpExprs (UL : State) (UR : State) : StateJump :=
  let f_L := UL.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey_R := UR.Ey
  {
    jump_f := f_R - f_L
    jump_Ex := Ex_R - Ex_L
    jump_Ey := Ey_R - Ey_L
  }

noncomputable def vyStateJumpExprs (UL : State) (UR : State) : StateJump :=
  let f_L := UL.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey_R := UR.Ey
  {
    jump_f := f_R - f_L
    jump_Ex := Ex_R - Ex_L
    jump_Ey := Ey_R - Ey_L
  }

noncomputable def stateJumps (UL : State) (UR : State) : StateJumps4D :=
  {
    xStateJump := xStateJumpExprs UL UR
    yStateJump := yStateJumpExprs UL UR
    vxStateJump := vxStateJumpExprs UL UR
    vyStateJump := vyStateJumpExprs UL UR
  }

structure WaveSum where
  wave_sum_f : Real
  wave_sum_Ex : Real
  wave_sum_Ey : Real

structure WaveSums4D where
  xWaveSum : WaveSum
  yWaveSum : WaveSum
  vxWaveSum : WaveSum
  vyWaveSum : WaveSum

noncomputable def xWaveSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveSum :=
  {
    wave_sum_f := (xWaveFamilyExprs CL CR UL UR P).wave1.wave_f + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_f
    wave_sum_Ex := (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex
    wave_sum_Ey := (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey
  }

noncomputable def yWaveSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveSum :=
  {
    wave_sum_f := (yWaveFamilyExprs CL CR UL UR P).wave1.wave_f + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_f
    wave_sum_Ex := (yWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex
    wave_sum_Ey := (yWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey
  }

noncomputable def vxWaveSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveSum :=
  {
    wave_sum_f := (vxWaveFamilyExprs CL CR UL UR P).wave1.wave_f + (vxWaveFamilyExprs CL CR UL UR P).wave2.wave_f
    wave_sum_Ex := (vxWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex + (vxWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex
    wave_sum_Ey := (vxWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey + (vxWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey
  }

noncomputable def vyWaveSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveSum :=
  {
    wave_sum_f := (vyWaveFamilyExprs CL CR UL UR P).wave1.wave_f + (vyWaveFamilyExprs CL CR UL UR P).wave2.wave_f
    wave_sum_Ex := (vyWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex + (vyWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex
    wave_sum_Ey := (vyWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey + (vyWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey
  }

noncomputable def waveSums (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveSums4D :=
  {
    xWaveSum := xWaveSumExprs CL CR UL UR P
    yWaveSum := yWaveSumExprs CL CR UL UR P
    vxWaveSum := vxWaveSumExprs CL CR UL UR P
    vyWaveSum := vyWaveSumExprs CL CR UL UR P
  }

theorem xWaveJumpCondition (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) :
    ((xStateJumpExprs UL UR).jump_f = (xWaveSumExprs CL CR UL UR P).wave_sum_f) ∧
    ((xStateJumpExprs UL UR).jump_Ex = (xWaveSumExprs CL CR UL UR P).wave_sum_Ex) ∧
    ((xStateJumpExprs UL UR).jump_Ey = (xWaveSumExprs CL CR UL UR P).wave_sum_Ey) := by
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs] <;> (ring_nf)
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs] <;> (ring_nf)

theorem yWaveJumpCondition (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) :
    ((yStateJumpExprs UL UR).jump_f = (yWaveSumExprs CL CR UL UR P).wave_sum_f) ∧
    ((yStateJumpExprs UL UR).jump_Ex = (yWaveSumExprs CL CR UL UR P).wave_sum_Ex) ∧
    ((yStateJumpExprs UL UR).jump_Ey = (yWaveSumExprs CL CR UL UR P).wave_sum_Ey) := by
  constructor
  . simp [yStateJumpExprs, yWaveSumExprs, yWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [yStateJumpExprs, yWaveSumExprs, yWaveFamilyExprs] <;> (ring_nf)
  . simp [yStateJumpExprs, yWaveSumExprs, yWaveFamilyExprs] <;> (ring_nf)

theorem vxWaveJumpCondition (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) :
    ((vxStateJumpExprs UL UR).jump_f = (vxWaveSumExprs CL CR UL UR P).wave_sum_f) ∧
    ((vxStateJumpExprs UL UR).jump_Ex = (vxWaveSumExprs CL CR UL UR P).wave_sum_Ex) ∧
    ((vxStateJumpExprs UL UR).jump_Ey = (vxWaveSumExprs CL CR UL UR P).wave_sum_Ey) := by
  constructor
  . simp [vxStateJumpExprs, vxWaveSumExprs, vxWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [vxStateJumpExprs, vxWaveSumExprs, vxWaveFamilyExprs] <;> (ring_nf)
  . simp [vxStateJumpExprs, vxWaveSumExprs, vxWaveFamilyExprs] <;> (ring_nf)

theorem vyWaveJumpCondition (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) :
    ((vyStateJumpExprs UL UR).jump_f = (vyWaveSumExprs CL CR UL UR P).wave_sum_f) ∧
    ((vyStateJumpExprs UL UR).jump_Ex = (vyWaveSumExprs CL CR UL UR P).wave_sum_Ex) ∧
    ((vyStateJumpExprs UL UR).jump_Ey = (vyWaveSumExprs CL CR UL UR P).wave_sum_Ey) := by
  constructor
  . simp [vyStateJumpExprs, vyWaveSumExprs, vyWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [vyStateJumpExprs, vyWaveSumExprs, vyWaveFamilyExprs] <;> (ring_nf)
  . simp [vyStateJumpExprs, vyWaveSumExprs, vyWaveFamilyExprs] <;> (ring_nf)

structure SpeedFamily where
  speed1 : Real
  speed2 : Real

structure Speeds4D where
  xSpeedFamily : SpeedFamily
  ySpeedFamily : SpeedFamily
  vxSpeedFamily : SpeedFamily
  vySpeedFamily : SpeedFamily

noncomputable def xSpeedFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : SpeedFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let vx_L := CL.vx
  let vx_R := CR.vx
  let vy_L := CL.vy
  let vy_R := CR.vy
  let f_L := UL.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey_R := UR.Ey
  let q := P.q
  let m := P.m
  let expr1 := (max (abs vx_L) (abs vx_R))
  let expr2 := (max (abs vy_L) (abs vy_R))
  let expr3 := (max (abs ((q * Ex_L) / m)) (abs ((q * Ex_R) / m)))
  let expr4 := (max (abs ((q * Ey_L) / m)) (abs ((q * Ey_R) / m)))
  {
    speed1 := (-(expr1))
    speed2 := expr1
  }

noncomputable def ySpeedFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : SpeedFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let vx_L := CL.vx
  let vx_R := CR.vx
  let vy_L := CL.vy
  let vy_R := CR.vy
  let f_L := UL.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey_R := UR.Ey
  let q := P.q
  let m := P.m
  let expr1 := (max (abs vx_L) (abs vx_R))
  let expr2 := (max (abs vy_L) (abs vy_R))
  let expr3 := (max (abs ((q * Ex_L) / m)) (abs ((q * Ex_R) / m)))
  let expr4 := (max (abs ((q * Ey_L) / m)) (abs ((q * Ey_R) / m)))
  {
    speed1 := (-(expr2))
    speed2 := expr2
  }

noncomputable def vxSpeedFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : SpeedFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let vx_L := CL.vx
  let vx_R := CR.vx
  let vy_L := CL.vy
  let vy_R := CR.vy
  let f_L := UL.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey_R := UR.Ey
  let q := P.q
  let m := P.m
  let expr1 := (max (abs vx_L) (abs vx_R))
  let expr2 := (max (abs vy_L) (abs vy_R))
  let expr3 := (max (abs ((q * Ex_L) / m)) (abs ((q * Ex_R) / m)))
  let expr4 := (max (abs ((q * Ey_L) / m)) (abs ((q * Ey_R) / m)))
  {
    speed1 := (-(expr3))
    speed2 := expr3
  }

noncomputable def vySpeedFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : SpeedFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let vx_L := CL.vx
  let vx_R := CR.vx
  let vy_L := CL.vy
  let vy_R := CR.vy
  let f_L := UL.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey_R := UR.Ey
  let q := P.q
  let m := P.m
  let expr1 := (max (abs vx_L) (abs vx_R))
  let expr2 := (max (abs vy_L) (abs vy_R))
  let expr3 := (max (abs ((q * Ex_L) / m)) (abs ((q * Ex_R) / m)))
  let expr4 := (max (abs ((q * Ey_L) / m)) (abs ((q * Ey_R) / m)))
  {
    speed1 := (-(expr4))
    speed2 := expr4
  }

noncomputable def speeds (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Speeds4D :=
  {
    xSpeedFamily := xSpeedFamilyExprs CL CR UL UR P
    ySpeedFamily := ySpeedFamilyExprs CL CR UL UR P
    vxSpeedFamily := vxSpeedFamilyExprs CL CR UL UR P
    vySpeedFamily := vySpeedFamilyExprs CL CR UL UR P
  }

structure Fluctuation where
  fluctuation_f : Real
  fluctuation_Ex : Real
  fluctuation_Ey : Real

structure Fluctuations4D where
  xFluctuation : Fluctuation
  yFluctuation : Fluctuation
  vxFluctuation : Fluctuation
  vyFluctuation : Fluctuation

noncomputable def xLeftFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_f := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_f * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_f * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Ex := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Ey := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0))
  }

noncomputable def yLeftFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_f := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_f * (min (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_f * (min (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Ex := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex * (min (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex * (min (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Ey := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey * (min (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey * (min (ySpeedFamilyExprs CL CR UL UR P).speed2 0))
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

    fluctuation_Ey := 
      ((vxWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey * (min (vxSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((vxWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey * (min (vxSpeedFamilyExprs CL CR UL UR P).speed2 0))
  }

noncomputable def vyLeftFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_f := 
      ((vyWaveFamilyExprs CL CR UL UR P).wave1.wave_f * (min (vySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((vyWaveFamilyExprs CL CR UL UR P).wave2.wave_f * (min (vySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Ex := 
      ((vyWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex * (min (vySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((vyWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex * (min (vySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Ey := 
      ((vyWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey * (min (vySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((vyWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey * (min (vySpeedFamilyExprs CL CR UL UR P).speed2 0))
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

    fluctuation_Ey := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0))
  }

noncomputable def yRightFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_f := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_f * (max (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_f * (max (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Ex := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex * (max (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex * (max (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Ey := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey * (max (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey * (max (ySpeedFamilyExprs CL CR UL UR P).speed2 0))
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

    fluctuation_Ey := 
      ((vxWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey * (max (vxSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((vxWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey * (max (vxSpeedFamilyExprs CL CR UL UR P).speed2 0))
  }

noncomputable def vyRightFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_f := 
      ((vyWaveFamilyExprs CL CR UL UR P).wave1.wave_f * (max (vySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((vyWaveFamilyExprs CL CR UL UR P).wave2.wave_f * (max (vySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Ex := 
      ((vyWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex * (max (vySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((vyWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex * (max (vySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Ey := 
      ((vyWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey * (max (vySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((vyWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey * (max (vySpeedFamilyExprs CL CR UL UR P).speed2 0))
  }

noncomputable def leftFluctuations (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuations4D :=
  {
    xFluctuation := xLeftFluctuationExprs CL CR UL UR P
    yFluctuation := yLeftFluctuationExprs CL CR UL UR P
    vxFluctuation := vxLeftFluctuationExprs CL CR UL UR P
    vyFluctuation := vyLeftFluctuationExprs CL CR UL UR P
  }

noncomputable def rightFluctuations (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuations4D :=
  {
    xFluctuation := xRightFluctuationExprs CL CR UL UR P
    yFluctuation := yRightFluctuationExprs CL CR UL UR P
    vxFluctuation := vxRightFluctuationExprs CL CR UL UR P
    vyFluctuation := vyRightFluctuationExprs CL CR UL UR P
  }

theorem xLeftFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((xLeftFluctuationExprs C C U U P).fluctuation_f) = 0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_Ex) = 0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_Ey) = 0 := by
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp

theorem yLeftFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((yLeftFluctuationExprs C C U U P).fluctuation_f) = 0 ∧
    ((yLeftFluctuationExprs C C U U P).fluctuation_Ex) = 0 ∧
    ((yLeftFluctuationExprs C C U U P).fluctuation_Ey) = 0 := by
  constructor
  . simp [yLeftFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  . simp [yLeftFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp

theorem vxLeftFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((vxLeftFluctuationExprs C C U U P).fluctuation_f) = 0 ∧
    ((vxLeftFluctuationExprs C C U U P).fluctuation_Ex) = 0 ∧
    ((vxLeftFluctuationExprs C C U U P).fluctuation_Ey) = 0 := by
  constructor
  . simp [vxLeftFluctuationExprs, vxWaveFamilyExprs, vxSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [vxLeftFluctuationExprs, vxWaveFamilyExprs, vxSpeedFamilyExprs] <;> ring_nf <;> field_simp
  . simp [vxLeftFluctuationExprs, vxWaveFamilyExprs, vxSpeedFamilyExprs] <;> ring_nf <;> field_simp

theorem vyLeftFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((vyLeftFluctuationExprs C C U U P).fluctuation_f) = 0 ∧
    ((vyLeftFluctuationExprs C C U U P).fluctuation_Ex) = 0 ∧
    ((vyLeftFluctuationExprs C C U U P).fluctuation_Ey) = 0 := by
  constructor
  . simp [vyLeftFluctuationExprs, vyWaveFamilyExprs, vySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [vyLeftFluctuationExprs, vyWaveFamilyExprs, vySpeedFamilyExprs] <;> ring_nf <;> field_simp
  . simp [vyLeftFluctuationExprs, vyWaveFamilyExprs, vySpeedFamilyExprs] <;> ring_nf <;> field_simp

theorem xRightFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((xRightFluctuationExprs C C U U P).fluctuation_f) = 0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_Ex) = 0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_Ey) = 0 := by
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp

theorem yRightFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((yRightFluctuationExprs C C U U P).fluctuation_f) = 0 ∧
    ((yRightFluctuationExprs C C U U P).fluctuation_Ex) = 0 ∧
    ((yRightFluctuationExprs C C U U P).fluctuation_Ey) = 0 := by
  constructor
  . simp [yRightFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  . simp [yRightFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp

theorem vxRightFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((vxRightFluctuationExprs C C U U P).fluctuation_f) = 0 ∧
    ((vxRightFluctuationExprs C C U U P).fluctuation_Ex) = 0 ∧
    ((vxRightFluctuationExprs C C U U P).fluctuation_Ey) = 0 := by
  constructor
  . simp [vxRightFluctuationExprs, vxWaveFamilyExprs, vxSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [vxRightFluctuationExprs, vxWaveFamilyExprs, vxSpeedFamilyExprs] <;> ring_nf <;> field_simp
  . simp [vxRightFluctuationExprs, vxWaveFamilyExprs, vxSpeedFamilyExprs] <;> ring_nf <;> field_simp

theorem vyRightFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((vyRightFluctuationExprs C C U U P).fluctuation_f) = 0 ∧
    ((vyRightFluctuationExprs C C U U P).fluctuation_Ex) = 0 ∧
    ((vyRightFluctuationExprs C C U U P).fluctuation_Ey) = 0 := by
  constructor
  . simp [vyRightFluctuationExprs, vyWaveFamilyExprs, vySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [vyRightFluctuationExprs, vyWaveFamilyExprs, vySpeedFamilyExprs] <;> ring_nf <;> field_simp
  . simp [vyRightFluctuationExprs, vyWaveFamilyExprs, vySpeedFamilyExprs] <;> ring_nf <;> field_simp

structure FluxJump where
  flux_jump_f : Real
  flux_jump_Ex : Real
  flux_jump_Ey : Real

structure FluxJumps4D where
  xFluxJump : FluxJump
  yFluxJump : FluxJump
  vxFluxJump : FluxJump
  vyFluxJump : FluxJump

noncomputable def xFluxJumpExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluxJump :=
  {
    flux_jump_f := (xFluxExprs CR P UR).flux_f - (xFluxExprs CL P UL).flux_f
    flux_jump_Ex := (xFluxExprs CR P UR).flux_Ex - (xFluxExprs CL P UL).flux_Ex
    flux_jump_Ey := (xFluxExprs CR P UR).flux_Ey - (xFluxExprs CL P UL).flux_Ey
  }

noncomputable def yFluxJumpExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluxJump :=
  {
    flux_jump_f := (yFluxExprs CR P UR).flux_f - (yFluxExprs CL P UL).flux_f
    flux_jump_Ex := (yFluxExprs CR P UR).flux_Ex - (yFluxExprs CL P UL).flux_Ex
    flux_jump_Ey := (yFluxExprs CR P UR).flux_Ey - (yFluxExprs CL P UL).flux_Ey
  }

noncomputable def vxFluxJumpExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluxJump :=
  {
    flux_jump_f := (vxFluxExprs CR P UR).flux_f - (vxFluxExprs CL P UL).flux_f
    flux_jump_Ex := (vxFluxExprs CR P UR).flux_Ex - (vxFluxExprs CL P UL).flux_Ex
    flux_jump_Ey := (vxFluxExprs CR P UR).flux_Ey - (vxFluxExprs CL P UL).flux_Ey
  }

noncomputable def vyFluxJumpExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluxJump :=
  {
    flux_jump_f := (vyFluxExprs CR P UR).flux_f - (vyFluxExprs CL P UL).flux_f
    flux_jump_Ex := (vyFluxExprs CR P UR).flux_Ex - (vyFluxExprs CL P UL).flux_Ex
    flux_jump_Ey := (vyFluxExprs CR P UR).flux_Ey - (vyFluxExprs CL P UL).flux_Ey
  }

noncomputable def fluxJumps (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters): FluxJumps4D :=
  {
    xFluxJump := xFluxJumpExprs CL CR UL UR P
    yFluxJump := yFluxJumpExprs CL CR UL UR P
    vxFluxJump := vxFluxJumpExprs CL CR UL UR P
    vyFluxJump := vyFluxJumpExprs CL CR UL UR P
  }

structure FluctuationSum where
  fluctuation_sum_f : Real
  fluctuation_sum_Ex : Real
  fluctuation_sum_Ey : Real

structure FluctuationSums4D where
  xFluctuationSum : FluctuationSum
  yFluctuationSum : FluctuationSum
  vxFluctuationSum : FluctuationSum
  vyFluctuationSum : FluctuationSum

noncomputable def xFluctuationSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluctuationSum :=
  {
    fluctuation_sum_f := (xLeftFluctuationExprs CL CR UL UR P).fluctuation_f + (xRightFluctuationExprs CL CR UL UR P).fluctuation_f
    fluctuation_sum_Ex := (xLeftFluctuationExprs CL CR UL UR P).fluctuation_Ex + (xRightFluctuationExprs CL CR UL UR P).fluctuation_Ex
    fluctuation_sum_Ey := (xLeftFluctuationExprs CL CR UL UR P).fluctuation_Ey + (xRightFluctuationExprs CL CR UL UR P).fluctuation_Ey
  }

noncomputable def yFluctuationSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluctuationSum :=
  {
    fluctuation_sum_f := (yLeftFluctuationExprs CL CR UL UR P).fluctuation_f + (yRightFluctuationExprs CL CR UL UR P).fluctuation_f
    fluctuation_sum_Ex := (yLeftFluctuationExprs CL CR UL UR P).fluctuation_Ex + (yRightFluctuationExprs CL CR UL UR P).fluctuation_Ex
    fluctuation_sum_Ey := (yLeftFluctuationExprs CL CR UL UR P).fluctuation_Ey + (yRightFluctuationExprs CL CR UL UR P).fluctuation_Ey
  }

noncomputable def vxFluctuationSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluctuationSum :=
  {
    fluctuation_sum_f := (vxLeftFluctuationExprs CL CR UL UR P).fluctuation_f + (vxRightFluctuationExprs CL CR UL UR P).fluctuation_f
    fluctuation_sum_Ex := (vxLeftFluctuationExprs CL CR UL UR P).fluctuation_Ex + (vxRightFluctuationExprs CL CR UL UR P).fluctuation_Ex
    fluctuation_sum_Ey := (vxLeftFluctuationExprs CL CR UL UR P).fluctuation_Ey + (vxRightFluctuationExprs CL CR UL UR P).fluctuation_Ey
  }

noncomputable def vyFluctuationSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluctuationSum :=
  {
    fluctuation_sum_f := (vyLeftFluctuationExprs CL CR UL UR P).fluctuation_f + (vyRightFluctuationExprs CL CR UL UR P).fluctuation_f
    fluctuation_sum_Ex := (vyLeftFluctuationExprs CL CR UL UR P).fluctuation_Ex + (vyRightFluctuationExprs CL CR UL UR P).fluctuation_Ex
    fluctuation_sum_Ey := (vyLeftFluctuationExprs CL CR UL UR P).fluctuation_Ey + (vyRightFluctuationExprs CL CR UL UR P).fluctuation_Ey
  }

noncomputable def fluctuationSums (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluctuationSums4D :=
  {
    xFluctuationSum := xFluctuationSumExprs CL CR UL UR P
    yFluctuationSum := yFluctuationSumExprs CL CR UL UR P
    vxFluctuationSum := vxFluctuationSumExprs CL CR UL UR P
    vyFluctuationSum := vyFluctuationSumExprs CL CR UL UR P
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
      let y_L := CL.y
      let y_R := CR.y
      let vx_L := CL.vx
      let vx_R := CR.vx
      let vy_L := CL.vy
      let vy_R := CR.vy
      let f_L := UL.f
      let f_R := UR.f
      let Ex_L := UL.Ex
      let Ex_R := UR.Ex
      let Ey_L := UL.Ey
      let Ey_R := UR.Ey
      let q := P.q
      let m := P.m
      let expr1 := (max (abs vx_L) (abs vx_R))
      let expr2 := (max (abs vy_L) (abs vy_R))
      let expr3 := (max (abs ((q * Ex_L) / m)) (abs ((q * Ex_R) / m)))
      let expr4 := (max (abs ((q * Ey_L) / m)) (abs ((q * Ey_R) / m)))
      (expr1 - (-(expr1)) ≠ 0))) :    ((xFluxJumpExprs CL CR UL UR P).flux_jump_f = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_f) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_Ex = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ex) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_Ey = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ey) := by 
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
    constructor
    . calc (xFluxJumpExprs CL CR UL UR P).flux_jump_Ex
        = (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex * sL + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex * sR :=
              two_wave_flux_jump sL sR (xStateJumpExprs UL UR).jump_Ex _ _ _ gap
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ex :=
                  (fluctuationSum _ _).symm
    . calc (xFluxJumpExprs CL CR UL UR P).flux_jump_Ey
        = (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey * sL + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey * sR :=
              two_wave_flux_jump sL sR (xStateJumpExprs UL UR).jump_Ey _ _ _ gap
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ey :=
                  (fluctuationSum _ _).symm

theorem yFluxConservative (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) (SpeedGapNondegenerate : (
      let x_L := CL.x
      let x_R := CR.x
      let y_L := CL.y
      let y_R := CR.y
      let vx_L := CL.vx
      let vx_R := CR.vx
      let vy_L := CL.vy
      let vy_R := CR.vy
      let f_L := UL.f
      let f_R := UR.f
      let Ex_L := UL.Ex
      let Ex_R := UR.Ex
      let Ey_L := UL.Ey
      let Ey_R := UR.Ey
      let q := P.q
      let m := P.m
      let expr1 := (max (abs vx_L) (abs vx_R))
      let expr2 := (max (abs vy_L) (abs vy_R))
      let expr3 := (max (abs ((q * Ex_L) / m)) (abs ((q * Ex_R) / m)))
      let expr4 := (max (abs ((q * Ey_L) / m)) (abs ((q * Ey_R) / m)))
      (expr2 - (-(expr2)) ≠ 0))) :    ((yFluxJumpExprs CL CR UL UR P).flux_jump_f = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_f) ∧
    ((yFluxJumpExprs CL CR UL UR P).flux_jump_Ex = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ex) ∧
    ((yFluxJumpExprs CL CR UL UR P).flux_jump_Ey = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ey) := by 
    set sL := (ySpeedFamilyExprs CL CR UL UR P).speed1 with hsL
    set sR := (ySpeedFamilyExprs CL CR UL UR P).speed2 with hsR
    have gap : sR - sL ≠ 0 := by simpa only [hsL, hsR, ySpeedFamilyExprs]
      using SpeedGapNondegenerate
    have fluctuationSum : ∀ w1 w2 : ℝ,
      w1 * min sL 0 + w2 * min sR 0 + (w1 * max sL 0 + w2 * max sR 0)
      = w1 * sL + w2 * sR := by
      intro w1 w2
      linear_combination w1 * min_add_max sL 0 + w2 * min_add_max sR 0
    constructor
    . calc (yFluxJumpExprs CL CR UL UR P).flux_jump_f
        = (yWaveFamilyExprs CL CR UL UR P).wave1.wave_f * sL + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_f * sR :=
              two_wave_flux_jump sL sR (yStateJumpExprs UL UR).jump_f _ _ _ gap
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_f :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (yFluxJumpExprs CL CR UL UR P).flux_jump_Ex
        = (yWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex * sL + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex * sR :=
              two_wave_flux_jump sL sR (yStateJumpExprs UL UR).jump_Ex _ _ _ gap
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ex :=
                  (fluctuationSum _ _).symm
    . calc (yFluxJumpExprs CL CR UL UR P).flux_jump_Ey
        = (yWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey * sL + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey * sR :=
              two_wave_flux_jump sL sR (yStateJumpExprs UL UR).jump_Ey _ _ _ gap
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ey :=
                  (fluctuationSum _ _).symm

theorem vxFluxConservative (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) (SpeedGapNondegenerate : (
      let x_L := CL.x
      let x_R := CR.x
      let y_L := CL.y
      let y_R := CR.y
      let vx_L := CL.vx
      let vx_R := CR.vx
      let vy_L := CL.vy
      let vy_R := CR.vy
      let f_L := UL.f
      let f_R := UR.f
      let Ex_L := UL.Ex
      let Ex_R := UR.Ex
      let Ey_L := UL.Ey
      let Ey_R := UR.Ey
      let q := P.q
      let m := P.m
      let expr1 := (max (abs vx_L) (abs vx_R))
      let expr2 := (max (abs vy_L) (abs vy_R))
      let expr3 := (max (abs ((q * Ex_L) / m)) (abs ((q * Ex_R) / m)))
      let expr4 := (max (abs ((q * Ey_L) / m)) (abs ((q * Ey_R) / m)))
      (expr3 - (-(expr3)) ≠ 0))) :    ((vxFluxJumpExprs CL CR UL UR P).flux_jump_f = (vxFluctuationSumExprs CL CR UL UR P).fluctuation_sum_f) ∧
    ((vxFluxJumpExprs CL CR UL UR P).flux_jump_Ex = (vxFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ex) ∧
    ((vxFluxJumpExprs CL CR UL UR P).flux_jump_Ey = (vxFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ey) := by 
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
    constructor
    . calc (vxFluxJumpExprs CL CR UL UR P).flux_jump_Ex
        = (vxWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex * sL + (vxWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex * sR :=
              two_wave_flux_jump sL sR (vxStateJumpExprs UL UR).jump_Ex _ _ _ gap
                (by simp only [hsL, hsR, vxWaveFamilyExprs, vxSpeedFamilyExprs, vxStateJumpExprs,
                      vxFluxJumpExprs, vxFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, vxWaveFamilyExprs, vxSpeedFamilyExprs, vxStateJumpExprs,
                      vxFluxJumpExprs, vxFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (vxFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ex :=
                  (fluctuationSum _ _).symm
    . calc (vxFluxJumpExprs CL CR UL UR P).flux_jump_Ey
        = (vxWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey * sL + (vxWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey * sR :=
              two_wave_flux_jump sL sR (vxStateJumpExprs UL UR).jump_Ey _ _ _ gap
                (by simp only [hsL, hsR, vxWaveFamilyExprs, vxSpeedFamilyExprs, vxStateJumpExprs,
                      vxFluxJumpExprs, vxFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, vxWaveFamilyExprs, vxSpeedFamilyExprs, vxStateJumpExprs,
                      vxFluxJumpExprs, vxFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (vxFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ey :=
                  (fluctuationSum _ _).symm

theorem vyFluxConservative (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) (SpeedGapNondegenerate : (
      let x_L := CL.x
      let x_R := CR.x
      let y_L := CL.y
      let y_R := CR.y
      let vx_L := CL.vx
      let vx_R := CR.vx
      let vy_L := CL.vy
      let vy_R := CR.vy
      let f_L := UL.f
      let f_R := UR.f
      let Ex_L := UL.Ex
      let Ex_R := UR.Ex
      let Ey_L := UL.Ey
      let Ey_R := UR.Ey
      let q := P.q
      let m := P.m
      let expr1 := (max (abs vx_L) (abs vx_R))
      let expr2 := (max (abs vy_L) (abs vy_R))
      let expr3 := (max (abs ((q * Ex_L) / m)) (abs ((q * Ex_R) / m)))
      let expr4 := (max (abs ((q * Ey_L) / m)) (abs ((q * Ey_R) / m)))
      (expr4 - (-(expr4)) ≠ 0))) :    ((vyFluxJumpExprs CL CR UL UR P).flux_jump_f = (vyFluctuationSumExprs CL CR UL UR P).fluctuation_sum_f) ∧
    ((vyFluxJumpExprs CL CR UL UR P).flux_jump_Ex = (vyFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ex) ∧
    ((vyFluxJumpExprs CL CR UL UR P).flux_jump_Ey = (vyFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ey) := by 
    set sL := (vySpeedFamilyExprs CL CR UL UR P).speed1 with hsL
    set sR := (vySpeedFamilyExprs CL CR UL UR P).speed2 with hsR
    have gap : sR - sL ≠ 0 := by simpa only [hsL, hsR, vySpeedFamilyExprs]
      using SpeedGapNondegenerate
    have fluctuationSum : ∀ w1 w2 : ℝ,
      w1 * min sL 0 + w2 * min sR 0 + (w1 * max sL 0 + w2 * max sR 0)
      = w1 * sL + w2 * sR := by
      intro w1 w2
      linear_combination w1 * min_add_max sL 0 + w2 * min_add_max sR 0
    constructor
    . calc (vyFluxJumpExprs CL CR UL UR P).flux_jump_f
        = (vyWaveFamilyExprs CL CR UL UR P).wave1.wave_f * sL + (vyWaveFamilyExprs CL CR UL UR P).wave2.wave_f * sR :=
              two_wave_flux_jump sL sR (vyStateJumpExprs UL UR).jump_f _ _ _ gap
                (by simp only [hsL, hsR, vyWaveFamilyExprs, vySpeedFamilyExprs, vyStateJumpExprs,
                      vyFluxJumpExprs, vyFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, vyWaveFamilyExprs, vySpeedFamilyExprs, vyStateJumpExprs,
                      vyFluxJumpExprs, vyFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (vyFluctuationSumExprs CL CR UL UR P).fluctuation_sum_f :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (vyFluxJumpExprs CL CR UL UR P).flux_jump_Ex
        = (vyWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex * sL + (vyWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex * sR :=
              two_wave_flux_jump sL sR (vyStateJumpExprs UL UR).jump_Ex _ _ _ gap
                (by simp only [hsL, hsR, vyWaveFamilyExprs, vySpeedFamilyExprs, vyStateJumpExprs,
                      vyFluxJumpExprs, vyFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, vyWaveFamilyExprs, vySpeedFamilyExprs, vyStateJumpExprs,
                      vyFluxJumpExprs, vyFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (vyFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ex :=
                  (fluctuationSum _ _).symm
    . calc (vyFluxJumpExprs CL CR UL UR P).flux_jump_Ey
        = (vyWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey * sL + (vyWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey * sR :=
              two_wave_flux_jump sL sR (vyStateJumpExprs UL UR).jump_Ey _ _ _ gap
                (by simp only [hsL, hsR, vyWaveFamilyExprs, vySpeedFamilyExprs, vyStateJumpExprs,
                      vyFluxJumpExprs, vyFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, vyWaveFamilyExprs, vySpeedFamilyExprs, vyStateJumpExprs,
                      vyFluxJumpExprs, vyFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (vyFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ey :=
                  (fluctuationSum _ _).symm

end es_vlasov_2x2v_lax_friedrichs

namespace es_vlasov_2x2v_minmod

open es_vlasov_2x2v

structure Reconstruction where
  reconstruction_f : Real
  reconstruction_Ex : Real
  reconstruction_Ey : Real

structure Reconstruction4D where
  xReconstruction : Reconstruction
  yReconstruction : Reconstruction
  vxReconstruction : Reconstruction
  vyReconstruction : Reconstruction

noncomputable def xLeftReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
  let y_L := CL.y
  let y := C.y
  let y_R := CR.y
  let vx_L := CL.vx
  let vx := C.vx
  let vx_R := CR.vx
  let vy_L := CL.vy
  let vy := C.vy
  let vy_R := CR.vy
  let f_L := UL.f
  let f := U.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex := U.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey := U.Ey
  let Ey_R := UR.Ey
  let q := P.q
  let m := P.m
  {
    reconstruction_f := (f - ((1 / 2 : Real) * ((max 0 (min (f - f_L) (f_R - f))) + (min 0 (max (f - f_L) (f_R - f))))))
    reconstruction_Ex := (Ex - ((1 / 2 : Real) * ((max 0 (min (Ex - Ex_L) (Ex_R - Ex))) + (min 0 (max (Ex - Ex_L) (Ex_R
      - Ex))))))
    reconstruction_Ey := (Ey - ((1 / 2 : Real) * ((max 0 (min (Ey - Ey_L) (Ey_R - Ey))) + (min 0 (max (Ey - Ey_L) (Ey_R
      - Ey))))))
  }

noncomputable def yLeftReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
  let y_L := CL.y
  let y := C.y
  let y_R := CR.y
  let vx_L := CL.vx
  let vx := C.vx
  let vx_R := CR.vx
  let vy_L := CL.vy
  let vy := C.vy
  let vy_R := CR.vy
  let f_L := UL.f
  let f := U.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex := U.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey := U.Ey
  let Ey_R := UR.Ey
  let q := P.q
  let m := P.m
  {
    reconstruction_f := (f - ((1 / 2 : Real) * ((max 0 (min (f - f_L) (f_R - f))) + (min 0 (max (f - f_L) (f_R - f))))))
    reconstruction_Ex := (Ex - ((1 / 2 : Real) * ((max 0 (min (Ex - Ex_L) (Ex_R - Ex))) + (min 0 (max (Ex - Ex_L) (Ex_R
      - Ex))))))
    reconstruction_Ey := (Ey - ((1 / 2 : Real) * ((max 0 (min (Ey - Ey_L) (Ey_R - Ey))) + (min 0 (max (Ey - Ey_L) (Ey_R
      - Ey))))))
  }

noncomputable def vxLeftReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
  let y_L := CL.y
  let y := C.y
  let y_R := CR.y
  let vx_L := CL.vx
  let vx := C.vx
  let vx_R := CR.vx
  let vy_L := CL.vy
  let vy := C.vy
  let vy_R := CR.vy
  let f_L := UL.f
  let f := U.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex := U.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey := U.Ey
  let Ey_R := UR.Ey
  let q := P.q
  let m := P.m
  {
    reconstruction_f := (f - ((1 / 2 : Real) * ((max 0 (min (f - f_L) (f_R - f))) + (min 0 (max (f - f_L) (f_R - f))))))
    reconstruction_Ex := (Ex - ((1 / 2 : Real) * ((max 0 (min (Ex - Ex_L) (Ex_R - Ex))) + (min 0 (max (Ex - Ex_L) (Ex_R
      - Ex))))))
    reconstruction_Ey := (Ey - ((1 / 2 : Real) * ((max 0 (min (Ey - Ey_L) (Ey_R - Ey))) + (min 0 (max (Ey - Ey_L) (Ey_R
      - Ey))))))
  }

noncomputable def vyLeftReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
  let y_L := CL.y
  let y := C.y
  let y_R := CR.y
  let vx_L := CL.vx
  let vx := C.vx
  let vx_R := CR.vx
  let vy_L := CL.vy
  let vy := C.vy
  let vy_R := CR.vy
  let f_L := UL.f
  let f := U.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex := U.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey := U.Ey
  let Ey_R := UR.Ey
  let q := P.q
  let m := P.m
  {
    reconstruction_f := (f - ((1 / 2 : Real) * ((max 0 (min (f - f_L) (f_R - f))) + (min 0 (max (f - f_L) (f_R - f))))))
    reconstruction_Ex := (Ex - ((1 / 2 : Real) * ((max 0 (min (Ex - Ex_L) (Ex_R - Ex))) + (min 0 (max (Ex - Ex_L) (Ex_R
      - Ex))))))
    reconstruction_Ey := (Ey - ((1 / 2 : Real) * ((max 0 (min (Ey - Ey_L) (Ey_R - Ey))) + (min 0 (max (Ey - Ey_L) (Ey_R
      - Ey))))))
  }

noncomputable def xRightReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
  let y_L := CL.y
  let y := C.y
  let y_R := CR.y
  let vx_L := CL.vx
  let vx := C.vx
  let vx_R := CR.vx
  let vy_L := CL.vy
  let vy := C.vy
  let vy_R := CR.vy
  let f_L := UL.f
  let f := U.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex := U.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey := U.Ey
  let Ey_R := UR.Ey
  let q := P.q
  let m := P.m
  {
    reconstruction_f := (f + ((1 / 2 : Real) * ((max 0 (min (f - f_L) (f_R - f))) + (min 0 (max (f - f_L) (f_R - f))))))
    reconstruction_Ex := (Ex + ((1 / 2 : Real) * ((max 0 (min (Ex - Ex_L) (Ex_R - Ex))) + (min 0 (max (Ex - Ex_L) (Ex_R
      - Ex))))))
    reconstruction_Ey := (Ey + ((1 / 2 : Real) * ((max 0 (min (Ey - Ey_L) (Ey_R - Ey))) + (min 0 (max (Ey - Ey_L) (Ey_R
      - Ey))))))
  }

noncomputable def yRightReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
  let y_L := CL.y
  let y := C.y
  let y_R := CR.y
  let vx_L := CL.vx
  let vx := C.vx
  let vx_R := CR.vx
  let vy_L := CL.vy
  let vy := C.vy
  let vy_R := CR.vy
  let f_L := UL.f
  let f := U.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex := U.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey := U.Ey
  let Ey_R := UR.Ey
  let q := P.q
  let m := P.m
  {
    reconstruction_f := (f + ((1 / 2 : Real) * ((max 0 (min (f - f_L) (f_R - f))) + (min 0 (max (f - f_L) (f_R - f))))))
    reconstruction_Ex := (Ex + ((1 / 2 : Real) * ((max 0 (min (Ex - Ex_L) (Ex_R - Ex))) + (min 0 (max (Ex - Ex_L) (Ex_R
      - Ex))))))
    reconstruction_Ey := (Ey + ((1 / 2 : Real) * ((max 0 (min (Ey - Ey_L) (Ey_R - Ey))) + (min 0 (max (Ey - Ey_L) (Ey_R
      - Ey))))))
  }

noncomputable def vxRightReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
  let y_L := CL.y
  let y := C.y
  let y_R := CR.y
  let vx_L := CL.vx
  let vx := C.vx
  let vx_R := CR.vx
  let vy_L := CL.vy
  let vy := C.vy
  let vy_R := CR.vy
  let f_L := UL.f
  let f := U.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex := U.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey := U.Ey
  let Ey_R := UR.Ey
  let q := P.q
  let m := P.m
  {
    reconstruction_f := (f + ((1 / 2 : Real) * ((max 0 (min (f - f_L) (f_R - f))) + (min 0 (max (f - f_L) (f_R - f))))))
    reconstruction_Ex := (Ex + ((1 / 2 : Real) * ((max 0 (min (Ex - Ex_L) (Ex_R - Ex))) + (min 0 (max (Ex - Ex_L) (Ex_R
      - Ex))))))
    reconstruction_Ey := (Ey + ((1 / 2 : Real) * ((max 0 (min (Ey - Ey_L) (Ey_R - Ey))) + (min 0 (max (Ey - Ey_L) (Ey_R
      - Ey))))))
  }

noncomputable def vyRightReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
  let y_L := CL.y
  let y := C.y
  let y_R := CR.y
  let vx_L := CL.vx
  let vx := C.vx
  let vx_R := CR.vx
  let vy_L := CL.vy
  let vy := C.vy
  let vy_R := CR.vy
  let f_L := UL.f
  let f := U.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex := U.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey := U.Ey
  let Ey_R := UR.Ey
  let q := P.q
  let m := P.m
  {
    reconstruction_f := (f + ((1 / 2 : Real) * ((max 0 (min (f - f_L) (f_R - f))) + (min 0 (max (f - f_L) (f_R - f))))))
    reconstruction_Ex := (Ex + ((1 / 2 : Real) * ((max 0 (min (Ex - Ex_L) (Ex_R - Ex))) + (min 0 (max (Ex - Ex_L) (Ex_R
      - Ex))))))
    reconstruction_Ey := (Ey + ((1 / 2 : Real) * ((max 0 (min (Ey - Ey_L) (Ey_R - Ey))) + (min 0 (max (Ey - Ey_L) (Ey_R
      - Ey))))))
  }

noncomputable def leftReconstruction (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction4D :=
  {
    xReconstruction := xLeftReconstructionExprs CL C CR UL U UR P
    yReconstruction := yLeftReconstructionExprs CL C CR UL U UR P
    vxReconstruction := vxLeftReconstructionExprs CL C CR UL U UR P
    vyReconstruction := vyLeftReconstructionExprs CL C CR UL U UR P
  }

noncomputable def rightReconstruction (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction4D :=
  {
    xReconstruction := xRightReconstructionExprs CL C CR UL U UR P
    yReconstruction := yRightReconstructionExprs CL C CR UL U UR P
    vxReconstruction := vxRightReconstructionExprs CL C CR UL U UR P
    vyReconstruction := vyRightReconstructionExprs CL C CR UL U UR P
  }

theorem xLeftReconstructionConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((xLeftReconstructionExprs C C C U U U P).reconstruction_f) = U.f ∧
    ((xLeftReconstructionExprs C C C U U U P).reconstruction_Ex) = U.Ex ∧
    ((xLeftReconstructionExprs C C C U U U P).reconstruction_Ey) = U.Ey := by
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp

theorem yLeftReconstructionConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((yLeftReconstructionExprs C C C U U U P).reconstruction_f) = U.f ∧
    ((yLeftReconstructionExprs C C C U U U P).reconstruction_Ex) = U.Ex ∧
    ((yLeftReconstructionExprs C C C U U U P).reconstruction_Ey) = U.Ey := by
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp

theorem vxLeftReconstructionConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((vxLeftReconstructionExprs C C C U U U P).reconstruction_f) = U.f ∧
    ((vxLeftReconstructionExprs C C C U U U P).reconstruction_Ex) = U.Ex ∧
    ((vxLeftReconstructionExprs C C C U U U P).reconstruction_Ey) = U.Ey := by
  constructor
  . simp [vxLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [vxLeftReconstructionExprs] <;> ring_nf <;> simp
  . simp [vxLeftReconstructionExprs] <;> ring_nf <;> simp

theorem vyLeftReconstructionConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((vyLeftReconstructionExprs C C C U U U P).reconstruction_f) = U.f ∧
    ((vyLeftReconstructionExprs C C C U U U P).reconstruction_Ex) = U.Ex ∧
    ((vyLeftReconstructionExprs C C C U U U P).reconstruction_Ey) = U.Ey := by
  constructor
  . simp [vyLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [vyLeftReconstructionExprs] <;> ring_nf <;> simp
  . simp [vyLeftReconstructionExprs] <;> ring_nf <;> simp

theorem xRightReconstructionConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((xRightReconstructionExprs C C C U U U P).reconstruction_f) = U.f ∧
    ((xRightReconstructionExprs C C C U U U P).reconstruction_Ex) = U.Ex ∧
    ((xRightReconstructionExprs C C C U U U P).reconstruction_Ey) = U.Ey := by
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp

theorem yRightReconstructionConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((yRightReconstructionExprs C C C U U U P).reconstruction_f) = U.f ∧
    ((yRightReconstructionExprs C C C U U U P).reconstruction_Ex) = U.Ex ∧
    ((yRightReconstructionExprs C C C U U U P).reconstruction_Ey) = U.Ey := by
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp

theorem vxRightReconstructionConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((vxRightReconstructionExprs C C C U U U P).reconstruction_f) = U.f ∧
    ((vxRightReconstructionExprs C C C U U U P).reconstruction_Ex) = U.Ex ∧
    ((vxRightReconstructionExprs C C C U U U P).reconstruction_Ey) = U.Ey := by
  constructor
  . simp [vxRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [vxRightReconstructionExprs] <;> ring_nf <;> simp
  . simp [vxRightReconstructionExprs] <;> ring_nf <;> simp

theorem vyRightReconstructionConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((vyRightReconstructionExprs C C C U U U P).reconstruction_f) = U.f ∧
    ((vyRightReconstructionExprs C C C U U U P).reconstruction_Ex) = U.Ex ∧
    ((vyRightReconstructionExprs C C C U U U P).reconstruction_Ey) = U.Ey := by
  constructor
  . simp [vyRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [vyRightReconstructionExprs] <;> ring_nf <;> simp
  . simp [vyRightReconstructionExprs] <;> ring_nf <;> simp

theorem xLeftReconstructionLinearityPreservation (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (U : State) (P : Parameters) (D : Real) :
    let UL : State :=
      {
        f := U.f - D
        Ex := U.Ex - D
        Ey := U.Ey - D
      }
    let UR : State :=
      {
        f := U.f + D
        Ex := U.Ex + D
        Ey := U.Ey + D
      }
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_f) = U.f - ((1 / 2 : Real) * D) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = U.Ex - ((1 / 2 : Real) * D) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ey) = U.Ey - ((1 / 2 : Real) * D) := by
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp

theorem yLeftReconstructionLinearityPreservation (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (U : State) (P : Parameters) (D : Real) :
    let UL : State :=
      {
        f := U.f - D
        Ex := U.Ex - D
        Ey := U.Ey - D
      }
    let UR : State :=
      {
        f := U.f + D
        Ex := U.Ex + D
        Ey := U.Ey + D
      }
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_f) = U.f - ((1 / 2 : Real) * D) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = U.Ex - ((1 / 2 : Real) * D) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ey) = U.Ey - ((1 / 2 : Real) * D) := by
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp

theorem vxLeftReconstructionLinearityPreservation (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (U : State) (P : Parameters) (D : Real) :
    let UL : State :=
      {
        f := U.f - D
        Ex := U.Ex - D
        Ey := U.Ey - D
      }
    let UR : State :=
      {
        f := U.f + D
        Ex := U.Ex + D
        Ey := U.Ey + D
      }
    ((vxLeftReconstructionExprs CL C CR UL U UR P).reconstruction_f) = U.f - ((1 / 2 : Real) * D) ∧
    ((vxLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = U.Ex - ((1 / 2 : Real) * D) ∧
    ((vxLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ey) = U.Ey - ((1 / 2 : Real) * D) := by
  constructor
  . simp [vxLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [vxLeftReconstructionExprs] <;> ring_nf <;> simp
  . simp [vxLeftReconstructionExprs] <;> ring_nf <;> simp

theorem vyLeftReconstructionLinearityPreservation (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (U : State) (P : Parameters) (D : Real) :
    let UL : State :=
      {
        f := U.f - D
        Ex := U.Ex - D
        Ey := U.Ey - D
      }
    let UR : State :=
      {
        f := U.f + D
        Ex := U.Ex + D
        Ey := U.Ey + D
      }
    ((vyLeftReconstructionExprs CL C CR UL U UR P).reconstruction_f) = U.f - ((1 / 2 : Real) * D) ∧
    ((vyLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = U.Ex - ((1 / 2 : Real) * D) ∧
    ((vyLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ey) = U.Ey - ((1 / 2 : Real) * D) := by
  constructor
  . simp [vyLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [vyLeftReconstructionExprs] <;> ring_nf <;> simp
  . simp [vyLeftReconstructionExprs] <;> ring_nf <;> simp

theorem xRightReconstructionLinearityPreservation (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (U : State) (P : Parameters) (D : Real) :
    let UL : State :=
      {
        f := U.f - D
        Ex := U.Ex - D
        Ey := U.Ey - D
      }
    let UR : State :=
      {
        f := U.f + D
        Ex := U.Ex + D
        Ey := U.Ey + D
      }
    ((xRightReconstructionExprs CL C CR UL U UR P).reconstruction_f) = U.f + ((1 / 2 : Real) * D) ∧
    ((xRightReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = U.Ex + ((1 / 2 : Real) * D) ∧
    ((xRightReconstructionExprs CL C CR UL U UR P).reconstruction_Ey) = U.Ey + ((1 / 2 : Real) * D) := by
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp

theorem yRightReconstructionLinearityPreservation (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (U : State) (P : Parameters) (D : Real) :
    let UL : State :=
      {
        f := U.f - D
        Ex := U.Ex - D
        Ey := U.Ey - D
      }
    let UR : State :=
      {
        f := U.f + D
        Ex := U.Ex + D
        Ey := U.Ey + D
      }
    ((yRightReconstructionExprs CL C CR UL U UR P).reconstruction_f) = U.f + ((1 / 2 : Real) * D) ∧
    ((yRightReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = U.Ex + ((1 / 2 : Real) * D) ∧
    ((yRightReconstructionExprs CL C CR UL U UR P).reconstruction_Ey) = U.Ey + ((1 / 2 : Real) * D) := by
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp

theorem vxRightReconstructionLinearityPreservation (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (U : State) (P : Parameters) (D : Real) :
    let UL : State :=
      {
        f := U.f - D
        Ex := U.Ex - D
        Ey := U.Ey - D
      }
    let UR : State :=
      {
        f := U.f + D
        Ex := U.Ex + D
        Ey := U.Ey + D
      }
    ((vxRightReconstructionExprs CL C CR UL U UR P).reconstruction_f) = U.f + ((1 / 2 : Real) * D) ∧
    ((vxRightReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = U.Ex + ((1 / 2 : Real) * D) ∧
    ((vxRightReconstructionExprs CL C CR UL U UR P).reconstruction_Ey) = U.Ey + ((1 / 2 : Real) * D) := by
  constructor
  . simp [vxRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [vxRightReconstructionExprs] <;> ring_nf <;> simp
  . simp [vxRightReconstructionExprs] <;> ring_nf <;> simp

theorem vyRightReconstructionLinearityPreservation (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (U : State) (P : Parameters) (D : Real) :
    let UL : State :=
      {
        f := U.f - D
        Ex := U.Ex - D
        Ey := U.Ey - D
      }
    let UR : State :=
      {
        f := U.f + D
        Ex := U.Ex + D
        Ey := U.Ey + D
      }
    ((vyRightReconstructionExprs CL C CR UL U UR P).reconstruction_f) = U.f + ((1 / 2 : Real) * D) ∧
    ((vyRightReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = U.Ex + ((1 / 2 : Real) * D) ∧
    ((vyRightReconstructionExprs CL C CR UL U UR P).reconstruction_Ey) = U.Ey + ((1 / 2 : Real) * D) := by
  constructor
  . simp [vyRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [vyRightReconstructionExprs] <;> ring_nf <;> simp
  . simp [vyRightReconstructionExprs] <;> ring_nf <;> simp

theorem xReconstructionSymmetric (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) :
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_f) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_f) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_Ex) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ey) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_Ey) := by
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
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

theorem yReconstructionSymmetric (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) :
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_f) = ((yRightReconstructionExprs CR C CL UR U UL P).reconstruction_f) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = ((yRightReconstructionExprs CR C CL UR U UL P).reconstruction_Ex) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ey) = ((yRightReconstructionExprs CR C CL UR U UL P).reconstruction_Ey) := by
  constructor
  . simp [yLeftReconstructionExprs, yRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [yLeftReconstructionExprs, yRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  . simp [yLeftReconstructionExprs, yRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith

theorem vxReconstructionSymmetric (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) :
    ((vxLeftReconstructionExprs CL C CR UL U UR P).reconstruction_f) = ((vxRightReconstructionExprs CR C CL UR U UL P).reconstruction_f) ∧
    ((vxLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = ((vxRightReconstructionExprs CR C CL UR U UL P).reconstruction_Ex) ∧
    ((vxLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ey) = ((vxRightReconstructionExprs CR C CL UR U UL P).reconstruction_Ey) := by
  constructor
  . simp [vxLeftReconstructionExprs, vxRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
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

theorem vyReconstructionSymmetric (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) :
    ((vyLeftReconstructionExprs CL C CR UL U UR P).reconstruction_f) = ((vyRightReconstructionExprs CR C CL UR U UL P).reconstruction_f) ∧
    ((vyLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = ((vyRightReconstructionExprs CR C CL UR U UL P).reconstruction_Ex) ∧
    ((vyLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ey) = ((vyRightReconstructionExprs CR C CL UR U UL P).reconstruction_Ey) := by
  constructor
  . simp [vyLeftReconstructionExprs, vyRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [vyLeftReconstructionExprs, vyRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  . simp [vyLeftReconstructionExprs, vyRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith

end es_vlasov_2x2v_minmod

namespace es_vlasov_2x2v_ssp_rk3

open es_vlasov_2x2v

structure Stage where
  stage_f : Real
  stage_Ex : Real
  stage_Ey : Real

structure StageFamily where
  stage1 : Stage
  stage2 : Stage
  stage3 : Stage

structure Stages4D where
  xStageFamily : StageFamily
  yStageFamily : StageFamily
  vxStageFamily : StageFamily
  vyStageFamily : StageFamily
  sourceStageFamily : StageFamily

noncomputable def xStageFamilyExprs (C0 : Coordinates) (C1 : Coordinates) (C2 : Coordinates)
    (U0 : State) (U1 : State) (U2 : State) (U0_RHS : State) (U1_RHS : State) (U2_RHS : State)
    (P : Parameters) (dt : Real) : StageFamily :=  let x0 := C0.x
  let x1 := C1.x
  let x2 := C2.x
  let y0 := C0.y
  let y1 := C1.y
  let y2 := C2.y
  let vx0 := C0.vx
  let vx1 := C1.vx
  let vx2 := C2.vx
  let vy0 := C0.vy
  let vy1 := C1.vy
  let vy2 := C2.vy
  let f0 := U0.f
  let f1 := U1.f
  let f2 := U2.f
  let Ex0 := U0.Ex
  let Ex1 := U1.Ex
  let Ex2 := U2.Ex
  let Ey0 := U0.Ey
  let Ey1 := U1.Ey
  let Ey2 := U2.Ey
  let f0_rhs := U0_RHS.f
  let f1_rhs := U1_RHS.f
  let f2_rhs := U2_RHS.f
  let Ex0_rhs := U0_RHS.Ex
  let Ex1_rhs := U1_RHS.Ex
  let Ex2_rhs := U2_RHS.Ex
  let Ey0_rhs := U0_RHS.Ey
  let Ey1_rhs := U1_RHS.Ey
  let Ey2_rhs := U2_RHS.Ey
  let q := P.q
  let m := P.m
  {
    stage1 :=
      {
        stage_f := (f0 + (dt * f0_rhs))
        stage_Ex := (Ex0 + (dt * Ex0_rhs))
        stage_Ey := (Ey0 + (dt * Ey0_rhs))
      }
    stage2 :=
      {
        stage_f := (((3 / 4 : Real) * f0) + ((1 / 4 : Real) * (f1 + (dt * f1_rhs))))
        stage_Ex := (((3 / 4 : Real) * Ex0) + ((1 / 4 : Real) * (Ex1 + (dt * Ex1_rhs))))
        stage_Ey := (((3 / 4 : Real) * Ey0) + ((1 / 4 : Real) * (Ey1 + (dt * Ey1_rhs))))
      }
    stage3 :=
      {
        stage_f := (((1 / 3) * f0) + ((2 / 3) * (f2 + (dt * f2_rhs))))
        stage_Ex := (((1 / 3) * Ex0) + ((2 / 3) * (Ex2 + (dt * Ex2_rhs))))
        stage_Ey := (((1 / 3) * Ey0) + ((2 / 3) * (Ey2 + (dt * Ey2_rhs))))
      }
  }

noncomputable def yStageFamilyExprs (C0 : Coordinates) (C1 : Coordinates) (C2 : Coordinates)
    (U0 : State) (U1 : State) (U2 : State) (U0_RHS : State) (U1_RHS : State) (U2_RHS : State)
    (P : Parameters) (dt : Real) : StageFamily :=  let x0 := C0.x
  let x1 := C1.x
  let x2 := C2.x
  let y0 := C0.y
  let y1 := C1.y
  let y2 := C2.y
  let vx0 := C0.vx
  let vx1 := C1.vx
  let vx2 := C2.vx
  let vy0 := C0.vy
  let vy1 := C1.vy
  let vy2 := C2.vy
  let f0 := U0.f
  let f1 := U1.f
  let f2 := U2.f
  let Ex0 := U0.Ex
  let Ex1 := U1.Ex
  let Ex2 := U2.Ex
  let Ey0 := U0.Ey
  let Ey1 := U1.Ey
  let Ey2 := U2.Ey
  let f0_rhs := U0_RHS.f
  let f1_rhs := U1_RHS.f
  let f2_rhs := U2_RHS.f
  let Ex0_rhs := U0_RHS.Ex
  let Ex1_rhs := U1_RHS.Ex
  let Ex2_rhs := U2_RHS.Ex
  let Ey0_rhs := U0_RHS.Ey
  let Ey1_rhs := U1_RHS.Ey
  let Ey2_rhs := U2_RHS.Ey
  let q := P.q
  let m := P.m
  {
    stage1 :=
      {
        stage_f := (f0 + (dt * f0_rhs))
        stage_Ex := (Ex0 + (dt * Ex0_rhs))
        stage_Ey := (Ey0 + (dt * Ey0_rhs))
      }
    stage2 :=
      {
        stage_f := (((3 / 4 : Real) * f0) + ((1 / 4 : Real) * (f1 + (dt * f1_rhs))))
        stage_Ex := (((3 / 4 : Real) * Ex0) + ((1 / 4 : Real) * (Ex1 + (dt * Ex1_rhs))))
        stage_Ey := (((3 / 4 : Real) * Ey0) + ((1 / 4 : Real) * (Ey1 + (dt * Ey1_rhs))))
      }
    stage3 :=
      {
        stage_f := (((1 / 3) * f0) + ((2 / 3) * (f2 + (dt * f2_rhs))))
        stage_Ex := (((1 / 3) * Ex0) + ((2 / 3) * (Ex2 + (dt * Ex2_rhs))))
        stage_Ey := (((1 / 3) * Ey0) + ((2 / 3) * (Ey2 + (dt * Ey2_rhs))))
      }
  }

noncomputable def vxStageFamilyExprs (C0 : Coordinates) (C1 : Coordinates) (C2 : Coordinates)
    (U0 : State) (U1 : State) (U2 : State) (U0_RHS : State) (U1_RHS : State) (U2_RHS : State)
    (P : Parameters) (dt : Real) : StageFamily :=  let x0 := C0.x
  let x1 := C1.x
  let x2 := C2.x
  let y0 := C0.y
  let y1 := C1.y
  let y2 := C2.y
  let vx0 := C0.vx
  let vx1 := C1.vx
  let vx2 := C2.vx
  let vy0 := C0.vy
  let vy1 := C1.vy
  let vy2 := C2.vy
  let f0 := U0.f
  let f1 := U1.f
  let f2 := U2.f
  let Ex0 := U0.Ex
  let Ex1 := U1.Ex
  let Ex2 := U2.Ex
  let Ey0 := U0.Ey
  let Ey1 := U1.Ey
  let Ey2 := U2.Ey
  let f0_rhs := U0_RHS.f
  let f1_rhs := U1_RHS.f
  let f2_rhs := U2_RHS.f
  let Ex0_rhs := U0_RHS.Ex
  let Ex1_rhs := U1_RHS.Ex
  let Ex2_rhs := U2_RHS.Ex
  let Ey0_rhs := U0_RHS.Ey
  let Ey1_rhs := U1_RHS.Ey
  let Ey2_rhs := U2_RHS.Ey
  let q := P.q
  let m := P.m
  {
    stage1 :=
      {
        stage_f := (f0 + (dt * f0_rhs))
        stage_Ex := (Ex0 + (dt * Ex0_rhs))
        stage_Ey := (Ey0 + (dt * Ey0_rhs))
      }
    stage2 :=
      {
        stage_f := (((3 / 4 : Real) * f0) + ((1 / 4 : Real) * (f1 + (dt * f1_rhs))))
        stage_Ex := (((3 / 4 : Real) * Ex0) + ((1 / 4 : Real) * (Ex1 + (dt * Ex1_rhs))))
        stage_Ey := (((3 / 4 : Real) * Ey0) + ((1 / 4 : Real) * (Ey1 + (dt * Ey1_rhs))))
      }
    stage3 :=
      {
        stage_f := (((1 / 3) * f0) + ((2 / 3) * (f2 + (dt * f2_rhs))))
        stage_Ex := (((1 / 3) * Ex0) + ((2 / 3) * (Ex2 + (dt * Ex2_rhs))))
        stage_Ey := (((1 / 3) * Ey0) + ((2 / 3) * (Ey2 + (dt * Ey2_rhs))))
      }
  }

noncomputable def vyStageFamilyExprs (C0 : Coordinates) (C1 : Coordinates) (C2 : Coordinates)
    (U0 : State) (U1 : State) (U2 : State) (U0_RHS : State) (U1_RHS : State) (U2_RHS : State)
    (P : Parameters) (dt : Real) : StageFamily :=  let x0 := C0.x
  let x1 := C1.x
  let x2 := C2.x
  let y0 := C0.y
  let y1 := C1.y
  let y2 := C2.y
  let vx0 := C0.vx
  let vx1 := C1.vx
  let vx2 := C2.vx
  let vy0 := C0.vy
  let vy1 := C1.vy
  let vy2 := C2.vy
  let f0 := U0.f
  let f1 := U1.f
  let f2 := U2.f
  let Ex0 := U0.Ex
  let Ex1 := U1.Ex
  let Ex2 := U2.Ex
  let Ey0 := U0.Ey
  let Ey1 := U1.Ey
  let Ey2 := U2.Ey
  let f0_rhs := U0_RHS.f
  let f1_rhs := U1_RHS.f
  let f2_rhs := U2_RHS.f
  let Ex0_rhs := U0_RHS.Ex
  let Ex1_rhs := U1_RHS.Ex
  let Ex2_rhs := U2_RHS.Ex
  let Ey0_rhs := U0_RHS.Ey
  let Ey1_rhs := U1_RHS.Ey
  let Ey2_rhs := U2_RHS.Ey
  let q := P.q
  let m := P.m
  {
    stage1 :=
      {
        stage_f := (f0 + (dt * f0_rhs))
        stage_Ex := (Ex0 + (dt * Ex0_rhs))
        stage_Ey := (Ey0 + (dt * Ey0_rhs))
      }
    stage2 :=
      {
        stage_f := (((3 / 4 : Real) * f0) + ((1 / 4 : Real) * (f1 + (dt * f1_rhs))))
        stage_Ex := (((3 / 4 : Real) * Ex0) + ((1 / 4 : Real) * (Ex1 + (dt * Ex1_rhs))))
        stage_Ey := (((3 / 4 : Real) * Ey0) + ((1 / 4 : Real) * (Ey1 + (dt * Ey1_rhs))))
      }
    stage3 :=
      {
        stage_f := (((1 / 3) * f0) + ((2 / 3) * (f2 + (dt * f2_rhs))))
        stage_Ex := (((1 / 3) * Ex0) + ((2 / 3) * (Ex2 + (dt * Ex2_rhs))))
        stage_Ey := (((1 / 3) * Ey0) + ((2 / 3) * (Ey2 + (dt * Ey2_rhs))))
      }
  }

noncomputable def sourceStageFamilyExprs (C0 : Coordinates) (C1 : Coordinates) (C2 : Coordinates)
    (U0 : State) (U1 : State) (U2 : State) (U0_RHS : State) (U1_RHS : State) (U2_RHS : State)
    (P : Parameters) (dt : Real) : StageFamily :=  let x0 := C0.x
  let x1 := C1.x
  let x2 := C2.x
  let y0 := C0.y
  let y1 := C1.y
  let y2 := C2.y
  let vx0 := C0.vx
  let vx1 := C1.vx
  let vx2 := C2.vx
  let vy0 := C0.vy
  let vy1 := C1.vy
  let vy2 := C2.vy
  let f0 := U0.f
  let f1 := U1.f
  let f2 := U2.f
  let Ex0 := U0.Ex
  let Ex1 := U1.Ex
  let Ex2 := U2.Ex
  let Ey0 := U0.Ey
  let Ey1 := U1.Ey
  let Ey2 := U2.Ey
  let f0_rhs := U0_RHS.f
  let f1_rhs := U1_RHS.f
  let f2_rhs := U2_RHS.f
  let Ex0_rhs := U0_RHS.Ex
  let Ex1_rhs := U1_RHS.Ex
  let Ex2_rhs := U2_RHS.Ex
  let Ey0_rhs := U0_RHS.Ey
  let Ey1_rhs := U1_RHS.Ey
  let Ey2_rhs := U2_RHS.Ey
  let q := P.q
  let m := P.m
  {
    stage1 :=
      {
        stage_f := (f0 + (dt * f0_rhs))
        stage_Ex := (Ex0 + (dt * Ex0_rhs))
        stage_Ey := (Ey0 + (dt * Ey0_rhs))
      }
    stage2 :=
      {
        stage_f := (((3 / 4 : Real) * f0) + ((1 / 4 : Real) * (f1 + (dt * f1_rhs))))
        stage_Ex := (((3 / 4 : Real) * Ex0) + ((1 / 4 : Real) * (Ex1 + (dt * Ex1_rhs))))
        stage_Ey := (((3 / 4 : Real) * Ey0) + ((1 / 4 : Real) * (Ey1 + (dt * Ey1_rhs))))
      }
    stage3 :=
      {
        stage_f := (((1 / 3) * f0) + ((2 / 3) * (f2 + (dt * f2_rhs))))
        stage_Ex := (((1 / 3) * Ex0) + ((2 / 3) * (Ex2 + (dt * Ex2_rhs))))
        stage_Ey := (((1 / 3) * Ey0) + ((2 / 3) * (Ey2 + (dt * Ey2_rhs))))
      }
  }

noncomputable def stages (C0 : Coordinates) (C1 : Coordinates) (C2 : Coordinates) (U0 : State) (U1 : State) (U2 : State)
    (U0_RHS : State) (U1_RHS : State) (U2_RHS : State)
    (P : Parameters) (dt : Real) : Stages4D :=
  {
    xStageFamily := xStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt
    yStageFamily := yStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt
    vxStageFamily := vxStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt
    vyStageFamily := vyStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt
    sourceStageFamily := sourceStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt
  }

theorem xStageConsistency (C : Coordinates) (U : State) (U_RHS : State) (P : Parameters) :
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_f) = U.f ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_f) = U.f ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_f) = U.f ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Ex) = U.Ex ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Ex) = U.Ex ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Ex) = U.Ex ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Ey) = U.Ey ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Ey) = U.Ey ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Ey) = U.Ey := by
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
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  . simp [xStageFamilyExprs] <;> ring_nf

theorem yStageConsistency (C : Coordinates) (U : State) (U_RHS : State) (P : Parameters) :
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_f) = U.f ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_f) = U.f ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_f) = U.f ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Ex) = U.Ex ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Ex) = U.Ex ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Ex) = U.Ex ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Ey) = U.Ey ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Ey) = U.Ey ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Ey) = U.Ey := by
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  . simp [yStageFamilyExprs] <;> ring_nf

theorem vxStageConsistency (C : Coordinates) (U : State) (U_RHS : State) (P : Parameters) :
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_f) = U.f ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_f) = U.f ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_f) = U.f ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Ex) = U.Ex ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Ex) = U.Ex ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Ex) = U.Ex ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Ey) = U.Ey ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Ey) = U.Ey ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Ey) = U.Ey := by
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
  constructor
  . simp [vxStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vxStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vxStageFamilyExprs] <;> ring_nf
  . simp [vxStageFamilyExprs] <;> ring_nf

theorem vyStageConsistency (C : Coordinates) (U : State) (U_RHS : State) (P : Parameters) :
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_f) = U.f ∧
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_f) = U.f ∧
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_f) = U.f ∧
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Ex) = U.Ex ∧
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Ex) = U.Ex ∧
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Ex) = U.Ex ∧
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Ey) = U.Ey ∧
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Ey) = U.Ey ∧
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Ey) = U.Ey := by
  constructor
  . simp [vyStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vyStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vyStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vyStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vyStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vyStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vyStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vyStageFamilyExprs] <;> ring_nf
  . simp [vyStageFamilyExprs] <;> ring_nf

theorem sourceStageConsistency (C : Coordinates) (U : State) (U_RHS : State) (P : Parameters) :
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_f) = U.f ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_f) = U.f ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_f) = U.f ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Ex) = U.Ex ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Ex) = U.Ex ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Ex) = U.Ex ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Ey) = U.Ey ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Ey) = U.Ey ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Ey) = U.Ey := by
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
        Ey := 0
      }
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_f) = U.f ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_f) = U.f ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_f) = U.f ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Ex) = U.Ex ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Ex) = U.Ex ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Ex) = U.Ex ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Ey) = U.Ey ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Ey) = U.Ey ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Ey) = U.Ey := by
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
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  . simp [xStageFamilyExprs] <;> ring_nf

theorem yStageEquilibriumPreservation (C : Coordinates) (U : State) (P : Parameters) (dt : Real) :
    let U_RHS : State :=
      {
        f := 0
        Ex := 0
        Ey := 0
      }
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_f) = U.f ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_f) = U.f ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_f) = U.f ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Ex) = U.Ex ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Ex) = U.Ex ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Ex) = U.Ex ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Ey) = U.Ey ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Ey) = U.Ey ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Ey) = U.Ey := by
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  . simp [yStageFamilyExprs] <;> ring_nf

theorem vxStageEquilibriumPreservation (C : Coordinates) (U : State) (P : Parameters) (dt : Real) :
    let U_RHS : State :=
      {
        f := 0
        Ex := 0
        Ey := 0
      }
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_f) = U.f ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_f) = U.f ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_f) = U.f ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Ex) = U.Ex ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Ex) = U.Ex ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Ex) = U.Ex ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Ey) = U.Ey ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Ey) = U.Ey ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Ey) = U.Ey := by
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
  constructor
  . simp [vxStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vxStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vxStageFamilyExprs] <;> ring_nf
  . simp [vxStageFamilyExprs] <;> ring_nf

theorem vyStageEquilibriumPreservation (C : Coordinates) (U : State) (P : Parameters) (dt : Real) :
    let U_RHS : State :=
      {
        f := 0
        Ex := 0
        Ey := 0
      }
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_f) = U.f ∧
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_f) = U.f ∧
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_f) = U.f ∧
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Ex) = U.Ex ∧
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Ex) = U.Ex ∧
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Ex) = U.Ex ∧
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Ey) = U.Ey ∧
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Ey) = U.Ey ∧
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Ey) = U.Ey := by
  constructor
  . simp [vyStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vyStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vyStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vyStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vyStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vyStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vyStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vyStageFamilyExprs] <;> ring_nf
  . simp [vyStageFamilyExprs] <;> ring_nf

theorem sourceStageEquilibriumPreservation (C : Coordinates) (U : State) (P : Parameters) (dt : Real) :
    let U_RHS : State :=
      {
        f := 0
        Ex := 0
        Ey := 0
      }
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_f) = U.f ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_f) = U.f ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_f) = U.f ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Ex) = U.Ex ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Ex) = U.Ex ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Ex) = U.Ex ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Ey) = U.Ey ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Ey) = U.Ey ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Ey) = U.Ey := by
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
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  . simp [sourceStageFamilyExprs] <;> ring_nf

end es_vlasov_2x2v_ssp_rk3