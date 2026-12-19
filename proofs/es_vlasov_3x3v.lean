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

namespace es_vlasov_3x3v

structure Coordinates where
  x : Real
  y : Real
  z : Real
  vx : Real
  vy : Real
  vz : Real

structure State where
  f : Real
  Ex : Real
  Ey : Real
  Ez : Real

structure Parameters where
  q : Real
  m : Real

structure Flux where
  flux_f : Real
  flux_Ex : Real
  flux_Ey : Real
  flux_Ez : Real

structure Fluxes6D where
  xFlux : Flux
  yFlux : Flux
  zFlux : Flux
  vxFlux : Flux
  vyFlux : Flux
  vzFlux : Flux

noncomputable def xFluxExprs (C : Coordinates) (P : Parameters) (U : State) : Flux :=
  let x := C.x
  let y := C.y
  let z := C.z
  let vx := C.vx
  let vy := C.vy
  let vz := C.vz
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez

  {
    flux_f := (vx * f)
    flux_Ex := 0
    flux_Ey := 0
    flux_Ez := 0
  }

noncomputable def yFluxExprs (C : Coordinates) (P : Parameters) (U : State) : Flux :=
  let x := C.x
  let y := C.y
  let z := C.z
  let vx := C.vx
  let vy := C.vy
  let vz := C.vz
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez

  {
    flux_f := (vy * f)
    flux_Ex := 0
    flux_Ey := 0
    flux_Ez := 0
  }

noncomputable def zFluxExprs (C : Coordinates) (P : Parameters) (U : State) : Flux :=
  let x := C.x
  let y := C.y
  let z := C.z
  let vx := C.vx
  let vy := C.vy
  let vz := C.vz
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez

  {
    flux_f := (vz * f)
    flux_Ex := 0
    flux_Ey := 0
    flux_Ez := 0
  }

noncomputable def vxFluxExprs (C : Coordinates) (P : Parameters) (U : State) : Flux :=
  let x := C.x
  let y := C.y
  let z := C.z
  let vx := C.vx
  let vy := C.vy
  let vz := C.vz
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez

  {
    flux_f := (((q * Ex) * f) / m)
    flux_Ex := 0
    flux_Ey := 0
    flux_Ez := 0
  }

noncomputable def vyFluxExprs (C : Coordinates) (P : Parameters) (U : State) : Flux :=
  let x := C.x
  let y := C.y
  let z := C.z
  let vx := C.vx
  let vy := C.vy
  let vz := C.vz
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez

  {
    flux_f := (((q * Ey) * f) / m)
    flux_Ex := 0
    flux_Ey := 0
    flux_Ez := 0
  }

noncomputable def vzFluxExprs (C : Coordinates) (P : Parameters) (U : State) : Flux :=
  let x := C.x
  let y := C.y
  let z := C.z
  let vx := C.vx
  let vy := C.vy
  let vz := C.vz
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez

  {
    flux_f := (((q * Ez) * f) / m)
    flux_Ex := 0
    flux_Ey := 0
    flux_Ez := 0
  }

noncomputable def fluxes (C : Coordinates) (P : Parameters) (U : State) : Fluxes6D :=
  {
    xFlux := xFluxExprs C P U
    yFlux := yFluxExprs C P U
    zFlux := zFluxExprs C P U
    vxFlux := vxFluxExprs C P U
    vyFlux := vyFluxExprs C P U
    vzFlux := vzFluxExprs C P U
  }

structure WaveSpeed where
  mu1 : Real
  mu2 : Real
  mu3 : Real
  mu4 : Real

structure WaveSpeedEstimate6D where
  xWaveSpeed : WaveSpeed
  yWaveSpeed : WaveSpeed
  zWaveSpeed : WaveSpeed
  vxWaveSpeed : WaveSpeed
  vyWaveSpeed : WaveSpeed
  vzWaveSpeed : WaveSpeed

noncomputable def xWaveSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : WaveSpeed :=
  let x := C.x
  let y := C.y
  let z := C.z
  let vx := C.vx
  let vy := C.vy
  let vz := C.vz
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez

  {
    mu1 := vx
    mu2 := 0
    mu3 := 0
    mu4 := 0
  }

noncomputable def yWaveSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : WaveSpeed :=
  let x := C.x
  let y := C.y
  let z := C.z
  let vx := C.vx
  let vy := C.vy
  let vz := C.vz
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez

  {
    mu1 := vy
    mu2 := 0
    mu3 := 0
    mu4 := 0
  }

noncomputable def zWaveSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : WaveSpeed :=
  let x := C.x
  let y := C.y
  let z := C.z
  let vx := C.vx
  let vy := C.vy
  let vz := C.vz
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez

  {
    mu1 := vz
    mu2 := 0
    mu3 := 0
    mu4 := 0
  }

noncomputable def vxWaveSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : WaveSpeed :=
  let x := C.x
  let y := C.y
  let z := C.z
  let vx := C.vx
  let vy := C.vy
  let vz := C.vz
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez

  {
    mu1 := ((q * Ex) / m)
    mu2 := 0
    mu3 := 0
    mu4 := 0
  }

noncomputable def vyWaveSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : WaveSpeed :=
  let x := C.x
  let y := C.y
  let z := C.z
  let vx := C.vx
  let vy := C.vy
  let vz := C.vz
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez

  {
    mu1 := ((q * Ey) / m)
    mu2 := 0
    mu3 := 0
    mu4 := 0
  }

noncomputable def vzWaveSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : WaveSpeed :=
  let x := C.x
  let y := C.y
  let z := C.z
  let vx := C.vx
  let vy := C.vy
  let vz := C.vz
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez

  {
    mu1 := ((q * Ez) / m)
    mu2 := 0
    mu3 := 0
    mu4 := 0
  }

noncomputable def wavespeeds (C : Coordinates) (P : Parameters) (U : State) : WaveSpeedEstimate6D :=
  {
    xWaveSpeed := xWaveSpeedExprs C P U
    yWaveSpeed := yWaveSpeedExprs C P U
    zWaveSpeed := zWaveSpeedExprs C P U
    vxWaveSpeed := vxWaveSpeedExprs C P U
    vyWaveSpeed := vyWaveSpeedExprs C P U
    vzWaveSpeed := vzWaveSpeedExprs C P U
  }

structure StateGradient where
  d_f : Real
  d_Ex : Real
  d_Ey : Real
  d_Ez : Real

structure FluxJacobian where
  flux_f : StateGradient
  flux_Ex : StateGradient
  flux_Ey : StateGradient
  flux_Ez : StateGradient

structure FluxJacobians6D where
  xFluxJacobian : FluxJacobian
  yFluxJacobian : FluxJacobian
  zFluxJacobian : FluxJacobian
  vxFluxJacobian : FluxJacobian
  vyFluxJacobian : FluxJacobian
  vzFluxJacobian : FluxJacobian

noncomputable def xFluxJacobianExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobian :=
  let x := C.x
  let y := C.y
  let z := C.z
  let vx := C.vx
  let vy := C.vy
  let vz := C.vz
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez

  {
    flux_f :=
      {
        d_f := vx
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
      }
    flux_Ex :=
      {
        d_f := 0
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
      }
    flux_Ey :=
      {
        d_f := 0
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
      }
    flux_Ez :=
      {
        d_f := 0
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
      }
  }

noncomputable def yFluxJacobianExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobian :=
  let x := C.x
  let y := C.y
  let z := C.z
  let vx := C.vx
  let vy := C.vy
  let vz := C.vz
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez

  {
    flux_f :=
      {
        d_f := vy
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
      }
    flux_Ex :=
      {
        d_f := 0
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
      }
    flux_Ey :=
      {
        d_f := 0
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
      }
    flux_Ez :=
      {
        d_f := 0
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
      }
  }

noncomputable def zFluxJacobianExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobian :=
  let x := C.x
  let y := C.y
  let z := C.z
  let vx := C.vx
  let vy := C.vy
  let vz := C.vz
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez

  {
    flux_f :=
      {
        d_f := vz
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
      }
    flux_Ex :=
      {
        d_f := 0
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
      }
    flux_Ey :=
      {
        d_f := 0
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
      }
    flux_Ez :=
      {
        d_f := 0
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
      }
  }

noncomputable def vxFluxJacobianExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobian :=
  let x := C.x
  let y := C.y
  let z := C.z
  let vx := C.vx
  let vy := C.vy
  let vz := C.vz
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let expr1 := (m * m)
  {
    flux_f :=
      {
        d_f := ((m * (q * Ex)) / expr1)
        d_Ex := ((m * (q * f)) / expr1)
        d_Ey := 0
        d_Ez := 0
      }
    flux_Ex :=
      {
        d_f := 0
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
      }
    flux_Ey :=
      {
        d_f := 0
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
      }
    flux_Ez :=
      {
        d_f := 0
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
      }
  }

noncomputable def vyFluxJacobianExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobian :=
  let x := C.x
  let y := C.y
  let z := C.z
  let vx := C.vx
  let vy := C.vy
  let vz := C.vz
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let expr1 := (m * m)
  {
    flux_f :=
      {
        d_f := ((m * (q * Ey)) / expr1)
        d_Ex := 0
        d_Ey := ((m * (q * f)) / expr1)
        d_Ez := 0
      }
    flux_Ex :=
      {
        d_f := 0
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
      }
    flux_Ey :=
      {
        d_f := 0
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
      }
    flux_Ez :=
      {
        d_f := 0
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
      }
  }

noncomputable def vzFluxJacobianExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobian :=
  let x := C.x
  let y := C.y
  let z := C.z
  let vx := C.vx
  let vy := C.vy
  let vz := C.vz
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let expr1 := (m * m)
  {
    flux_f :=
      {
        d_f := ((m * (q * Ez)) / expr1)
        d_Ex := 0
        d_Ey := 0
        d_Ez := ((m * (q * f)) / expr1)
      }
    flux_Ex :=
      {
        d_f := 0
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
      }
    flux_Ey :=
      {
        d_f := 0
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
      }
    flux_Ez :=
      {
        d_f := 0
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
      }
  }

noncomputable def fluxJacobians (C : Coordinates) (P : Parameters) (U : State) : FluxJacobians6D :=
  {
    xFluxJacobian := xFluxJacobianExprs C P U
    yFluxJacobian := yFluxJacobianExprs C P U
    zFluxJacobian := zFluxJacobianExprs C P U
    vxFluxJacobian := vxFluxJacobianExprs C P U
    vyFluxJacobian := vyFluxJacobianExprs C P U
    vzFluxJacobian := vzFluxJacobianExprs C P U
  }

structure FluxJacobianEigen where
  lambda1 : Real
  lambda2 : Real
  lambda3 : Real
  lambda4 : Real

structure FluxJacobianEigendecomposition6D where
  xFluxJacobianEigen : FluxJacobianEigen
  yFluxJacobianEigen : FluxJacobianEigen
  zFluxJacobianEigen : FluxJacobianEigen
  vxFluxJacobianEigen : FluxJacobianEigen
  vyFluxJacobianEigen : FluxJacobianEigen
  vzFluxJacobianEigen : FluxJacobianEigen

noncomputable def xFluxJacobianEigenExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigen :=
  let x := C.x
  let y := C.y
  let z := C.z
  let vx := C.vx
  let vy := C.vy
  let vz := C.vz
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez

  {
    lambda1 := vx
    lambda2 := 0
    lambda3 := 0
    lambda4 := 0
  }

noncomputable def yFluxJacobianEigenExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigen :=
  let x := C.x
  let y := C.y
  let z := C.z
  let vx := C.vx
  let vy := C.vy
  let vz := C.vz
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez

  {
    lambda1 := vy
    lambda2 := 0
    lambda3 := 0
    lambda4 := 0
  }

noncomputable def zFluxJacobianEigenExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigen :=
  let x := C.x
  let y := C.y
  let z := C.z
  let vx := C.vx
  let vy := C.vy
  let vz := C.vz
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez

  {
    lambda1 := vz
    lambda2 := 0
    lambda3 := 0
    lambda4 := 0
  }

noncomputable def vxFluxJacobianEigenExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigen :=
  let x := C.x
  let y := C.y
  let z := C.z
  let vx := C.vx
  let vy := C.vy
  let vz := C.vz
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez

  {
    lambda1 := ((q * Ex) / m)
    lambda2 := 0
    lambda3 := 0
    lambda4 := 0
  }

noncomputable def vyFluxJacobianEigenExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigen :=
  let x := C.x
  let y := C.y
  let z := C.z
  let vx := C.vx
  let vy := C.vy
  let vz := C.vz
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez

  {
    lambda1 := ((q * Ey) / m)
    lambda2 := 0
    lambda3 := 0
    lambda4 := 0
  }

noncomputable def vzFluxJacobianEigenExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigen :=
  let x := C.x
  let y := C.y
  let z := C.z
  let vx := C.vx
  let vy := C.vy
  let vz := C.vz
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez

  {
    lambda1 := ((q * Ez) / m)
    lambda2 := 0
    lambda3 := 0
    lambda4 := 0
  }

noncomputable def fluxJacobianEigenvalues (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigendecomposition6D :=
  {
    xFluxJacobianEigen := xFluxJacobianEigenExprs C P U
    yFluxJacobianEigen := yFluxJacobianEigenExprs C P U
    zFluxJacobianEigen := zFluxJacobianEigenExprs C P U
    vxFluxJacobianEigen := vxFluxJacobianEigenExprs C P U
    vyFluxJacobianEigen := vyFluxJacobianEigenExprs C P U
    vzFluxJacobianEigen := vzFluxJacobianEigenExprs C P U
  }

theorem xHyperbolicity (C : Coordinates) (P : Parameters) (U : State) :
    (∃ r1 : Real, r1 = (xFluxJacobianEigenExprs C P U).lambda1) ∧
    (∃ r2 : Real, r2 = (xFluxJacobianEigenExprs C P U).lambda2) ∧
    (∃ r3 : Real, r3 = (xFluxJacobianEigenExprs C P U).lambda3) ∧
    (∃ r4 : Real, r4 = (xFluxJacobianEigenExprs C P U).lambda4) := by
  constructor
  . refine ⟨(xFluxJacobianEigenExprs C P U).lambda1, rfl⟩
  constructor
  . refine ⟨(xFluxJacobianEigenExprs C P U).lambda2, rfl⟩
  constructor
  . refine ⟨(xFluxJacobianEigenExprs C P U).lambda3, rfl⟩
  . refine ⟨(xFluxJacobianEigenExprs C P U).lambda4, rfl⟩

theorem yHyperbolicity (C : Coordinates) (P : Parameters) (U : State) :
    (∃ r1 : Real, r1 = (yFluxJacobianEigenExprs C P U).lambda1) ∧
    (∃ r2 : Real, r2 = (yFluxJacobianEigenExprs C P U).lambda2) ∧
    (∃ r3 : Real, r3 = (yFluxJacobianEigenExprs C P U).lambda3) ∧
    (∃ r4 : Real, r4 = (yFluxJacobianEigenExprs C P U).lambda4) := by
  constructor
  . refine ⟨(yFluxJacobianEigenExprs C P U).lambda1, rfl⟩
  constructor
  . refine ⟨(yFluxJacobianEigenExprs C P U).lambda2, rfl⟩
  constructor
  . refine ⟨(yFluxJacobianEigenExprs C P U).lambda3, rfl⟩
  . refine ⟨(yFluxJacobianEigenExprs C P U).lambda4, rfl⟩

theorem zHyperbolicity (C : Coordinates) (P : Parameters) (U : State) :
    (∃ r1 : Real, r1 = (zFluxJacobianEigenExprs C P U).lambda1) ∧
    (∃ r2 : Real, r2 = (zFluxJacobianEigenExprs C P U).lambda2) ∧
    (∃ r3 : Real, r3 = (zFluxJacobianEigenExprs C P U).lambda3) ∧
    (∃ r4 : Real, r4 = (zFluxJacobianEigenExprs C P U).lambda4) := by
  constructor
  . refine ⟨(zFluxJacobianEigenExprs C P U).lambda1, rfl⟩
  constructor
  . refine ⟨(zFluxJacobianEigenExprs C P U).lambda2, rfl⟩
  constructor
  . refine ⟨(zFluxJacobianEigenExprs C P U).lambda3, rfl⟩
  . refine ⟨(zFluxJacobianEigenExprs C P U).lambda4, rfl⟩

theorem vxHyperbolicity (C : Coordinates) (P : Parameters) (U : State) :
    (∃ r1 : Real, r1 = (vxFluxJacobianEigenExprs C P U).lambda1) ∧
    (∃ r2 : Real, r2 = (vxFluxJacobianEigenExprs C P U).lambda2) ∧
    (∃ r3 : Real, r3 = (vxFluxJacobianEigenExprs C P U).lambda3) ∧
    (∃ r4 : Real, r4 = (vxFluxJacobianEigenExprs C P U).lambda4) := by
  constructor
  . refine ⟨(vxFluxJacobianEigenExprs C P U).lambda1, rfl⟩
  constructor
  . refine ⟨(vxFluxJacobianEigenExprs C P U).lambda2, rfl⟩
  constructor
  . refine ⟨(vxFluxJacobianEigenExprs C P U).lambda3, rfl⟩
  . refine ⟨(vxFluxJacobianEigenExprs C P U).lambda4, rfl⟩

theorem vyHyperbolicity (C : Coordinates) (P : Parameters) (U : State) :
    (∃ r1 : Real, r1 = (vyFluxJacobianEigenExprs C P U).lambda1) ∧
    (∃ r2 : Real, r2 = (vyFluxJacobianEigenExprs C P U).lambda2) ∧
    (∃ r3 : Real, r3 = (vyFluxJacobianEigenExprs C P U).lambda3) ∧
    (∃ r4 : Real, r4 = (vyFluxJacobianEigenExprs C P U).lambda4) := by
  constructor
  . refine ⟨(vyFluxJacobianEigenExprs C P U).lambda1, rfl⟩
  constructor
  . refine ⟨(vyFluxJacobianEigenExprs C P U).lambda2, rfl⟩
  constructor
  . refine ⟨(vyFluxJacobianEigenExprs C P U).lambda3, rfl⟩
  . refine ⟨(vyFluxJacobianEigenExprs C P U).lambda4, rfl⟩

theorem vzHyperbolicity (C : Coordinates) (P : Parameters) (U : State) :
    (∃ r1 : Real, r1 = (vzFluxJacobianEigenExprs C P U).lambda1) ∧
    (∃ r2 : Real, r2 = (vzFluxJacobianEigenExprs C P U).lambda2) ∧
    (∃ r3 : Real, r3 = (vzFluxJacobianEigenExprs C P U).lambda3) ∧
    (∃ r4 : Real, r4 = (vzFluxJacobianEigenExprs C P U).lambda4) := by
  constructor
  . refine ⟨(vzFluxJacobianEigenExprs C P U).lambda1, rfl⟩
  constructor
  . refine ⟨(vzFluxJacobianEigenExprs C P U).lambda2, rfl⟩
  constructor
  . refine ⟨(vzFluxJacobianEigenExprs C P U).lambda3, rfl⟩
  . refine ⟨(vzFluxJacobianEigenExprs C P U).lambda4, rfl⟩

theorem xWaveStability (C : Coordinates) (P : Parameters) (U : State) :
    ((abs (xWaveSpeedExprs C P U).mu1) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda1)) ∧
    ((abs (xWaveSpeedExprs C P U).mu2) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda2)) ∧
    ((abs (xWaveSpeedExprs C P U).mu3) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda3)) ∧
    ((abs (xWaveSpeedExprs C P U).mu4) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda4)) := by
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs] <;> ring_nf
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs] <;> ring_nf

theorem yWaveStability (C : Coordinates) (P : Parameters) (U : State) :
    ((abs (yWaveSpeedExprs C P U).mu1) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda1)) ∧
    ((abs (yWaveSpeedExprs C P U).mu2) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda2)) ∧
    ((abs (yWaveSpeedExprs C P U).mu3) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda3)) ∧
    ((abs (yWaveSpeedExprs C P U).mu4) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda4)) := by
  constructor
  . simp [yWaveSpeedExprs, yFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [yWaveSpeedExprs, yFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [yWaveSpeedExprs, yFluxJacobianEigenExprs] <;> ring_nf
  . simp [yWaveSpeedExprs, yFluxJacobianEigenExprs] <;> ring_nf

theorem zWaveStability (C : Coordinates) (P : Parameters) (U : State) :
    ((abs (zWaveSpeedExprs C P U).mu1) ≥ (abs (zFluxJacobianEigenExprs C P U).lambda1)) ∧
    ((abs (zWaveSpeedExprs C P U).mu2) ≥ (abs (zFluxJacobianEigenExprs C P U).lambda2)) ∧
    ((abs (zWaveSpeedExprs C P U).mu3) ≥ (abs (zFluxJacobianEigenExprs C P U).lambda3)) ∧
    ((abs (zWaveSpeedExprs C P U).mu4) ≥ (abs (zFluxJacobianEigenExprs C P U).lambda4)) := by
  constructor
  . simp [zWaveSpeedExprs, zFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [zWaveSpeedExprs, zFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [zWaveSpeedExprs, zFluxJacobianEigenExprs] <;> ring_nf
  . simp [zWaveSpeedExprs, zFluxJacobianEigenExprs] <;> ring_nf

theorem vxWaveStability (C : Coordinates) (P : Parameters) (U : State) :
    ((abs (vxWaveSpeedExprs C P U).mu1) ≥ (abs (vxFluxJacobianEigenExprs C P U).lambda1)) ∧
    ((abs (vxWaveSpeedExprs C P U).mu2) ≥ (abs (vxFluxJacobianEigenExprs C P U).lambda2)) ∧
    ((abs (vxWaveSpeedExprs C P U).mu3) ≥ (abs (vxFluxJacobianEigenExprs C P U).lambda3)) ∧
    ((abs (vxWaveSpeedExprs C P U).mu4) ≥ (abs (vxFluxJacobianEigenExprs C P U).lambda4)) := by
  constructor
  . simp [vxWaveSpeedExprs, vxFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [vxWaveSpeedExprs, vxFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [vxWaveSpeedExprs, vxFluxJacobianEigenExprs] <;> ring_nf
  . simp [vxWaveSpeedExprs, vxFluxJacobianEigenExprs] <;> ring_nf

theorem vyWaveStability (C : Coordinates) (P : Parameters) (U : State) :
    ((abs (vyWaveSpeedExprs C P U).mu1) ≥ (abs (vyFluxJacobianEigenExprs C P U).lambda1)) ∧
    ((abs (vyWaveSpeedExprs C P U).mu2) ≥ (abs (vyFluxJacobianEigenExprs C P U).lambda2)) ∧
    ((abs (vyWaveSpeedExprs C P U).mu3) ≥ (abs (vyFluxJacobianEigenExprs C P U).lambda3)) ∧
    ((abs (vyWaveSpeedExprs C P U).mu4) ≥ (abs (vyFluxJacobianEigenExprs C P U).lambda4)) := by
  constructor
  . simp [vyWaveSpeedExprs, vyFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [vyWaveSpeedExprs, vyFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [vyWaveSpeedExprs, vyFluxJacobianEigenExprs] <;> ring_nf
  . simp [vyWaveSpeedExprs, vyFluxJacobianEigenExprs] <;> ring_nf

theorem vzWaveStability (C : Coordinates) (P : Parameters) (U : State) :
    ((abs (vzWaveSpeedExprs C P U).mu1) ≥ (abs (vzFluxJacobianEigenExprs C P U).lambda1)) ∧
    ((abs (vzWaveSpeedExprs C P U).mu2) ≥ (abs (vzFluxJacobianEigenExprs C P U).lambda2)) ∧
    ((abs (vzWaveSpeedExprs C P U).mu3) ≥ (abs (vzFluxJacobianEigenExprs C P U).lambda3)) ∧
    ((abs (vzWaveSpeedExprs C P U).mu4) ≥ (abs (vzFluxJacobianEigenExprs C P U).lambda4)) := by
  constructor
  . simp [vzWaveSpeedExprs, vzFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [vzWaveSpeedExprs, vzFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [vzWaveSpeedExprs, vzFluxJacobianEigenExprs] <;> ring_nf
  . simp [vzWaveSpeedExprs, vzFluxJacobianEigenExprs] <;> ring_nf

structure SpatialGradient where
  f_x : Real
  Ex_x : Real
  Ey_x : Real
  Ez_x : Real
  f_y : Real
  Ex_y : Real
  Ey_y : Real
  Ez_y : Real
  f_z : Real
  Ex_z : Real
  Ey_z : Real
  Ez_z : Real
  f_vx : Real
  Ex_vx : Real
  Ey_vx : Real
  Ez_vx : Real
  f_vy : Real
  Ex_vy : Real
  Ey_vy : Real
  Ez_vy : Real
  f_vz : Real
  Ex_vz : Real
  Ey_vz : Real
  Ez_vz : Real

structure DiffusiveFlux where
  diffusive_flux_f : Real
  diffusive_flux_Ex : Real
  diffusive_flux_Ey : Real
  diffusive_flux_Ez : Real

structure DiffusiveFluxes6D where
  xDiffusiveFlux : DiffusiveFlux
  yDiffusiveFlux : DiffusiveFlux
  zDiffusiveFlux : DiffusiveFlux
  vxDiffusiveFlux : DiffusiveFlux
  vyDiffusiveFlux : DiffusiveFlux
  vzDiffusiveFlux : DiffusiveFlux

noncomputable def xDiffusiveFluxExprs (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFlux :=
  let x := C.x
  let y := C.y
  let z := C.z
  let vx := C.vx
  let vy := C.vy
  let vz := C.vz
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let f_x := DU.f_x
  let Ex_x := DU.Ex_x
  let Ey_x := DU.Ey_x
  let Ez_x := DU.Ez_x
  let f_y := DU.f_y
  let Ex_y := DU.Ex_y
  let Ey_y := DU.Ey_y
  let Ez_y := DU.Ez_y
  let f_z := DU.f_z
  let Ex_z := DU.Ex_z
  let Ey_z := DU.Ey_z
  let Ez_z := DU.Ez_z
  let f_vx := DU.f_vx
  let Ex_vx := DU.Ex_vx
  let Ey_vx := DU.Ey_vx
  let Ez_vx := DU.Ez_vx
  let f_vy := DU.f_vy
  let Ex_vy := DU.Ex_vy
  let Ey_vy := DU.Ey_vy
  let Ez_vy := DU.Ez_vy
  let f_vz := DU.f_vz
  let Ex_vz := DU.Ex_vz
  let Ey_vz := DU.Ey_vz
  let Ez_vz := DU.Ez_vz

  {
    diffusive_flux_f := 0
    diffusive_flux_Ex := 0
    diffusive_flux_Ey := 0
    diffusive_flux_Ez := 0
  }

noncomputable def yDiffusiveFluxExprs (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFlux :=
  let x := C.x
  let y := C.y
  let z := C.z
  let vx := C.vx
  let vy := C.vy
  let vz := C.vz
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let f_x := DU.f_x
  let Ex_x := DU.Ex_x
  let Ey_x := DU.Ey_x
  let Ez_x := DU.Ez_x
  let f_y := DU.f_y
  let Ex_y := DU.Ex_y
  let Ey_y := DU.Ey_y
  let Ez_y := DU.Ez_y
  let f_z := DU.f_z
  let Ex_z := DU.Ex_z
  let Ey_z := DU.Ey_z
  let Ez_z := DU.Ez_z
  let f_vx := DU.f_vx
  let Ex_vx := DU.Ex_vx
  let Ey_vx := DU.Ey_vx
  let Ez_vx := DU.Ez_vx
  let f_vy := DU.f_vy
  let Ex_vy := DU.Ex_vy
  let Ey_vy := DU.Ey_vy
  let Ez_vy := DU.Ez_vy
  let f_vz := DU.f_vz
  let Ex_vz := DU.Ex_vz
  let Ey_vz := DU.Ey_vz
  let Ez_vz := DU.Ez_vz

  {
    diffusive_flux_f := 0
    diffusive_flux_Ex := 0
    diffusive_flux_Ey := 0
    diffusive_flux_Ez := 0
  }

noncomputable def zDiffusiveFluxExprs (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFlux :=
  let x := C.x
  let y := C.y
  let z := C.z
  let vx := C.vx
  let vy := C.vy
  let vz := C.vz
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let f_x := DU.f_x
  let Ex_x := DU.Ex_x
  let Ey_x := DU.Ey_x
  let Ez_x := DU.Ez_x
  let f_y := DU.f_y
  let Ex_y := DU.Ex_y
  let Ey_y := DU.Ey_y
  let Ez_y := DU.Ez_y
  let f_z := DU.f_z
  let Ex_z := DU.Ex_z
  let Ey_z := DU.Ey_z
  let Ez_z := DU.Ez_z
  let f_vx := DU.f_vx
  let Ex_vx := DU.Ex_vx
  let Ey_vx := DU.Ey_vx
  let Ez_vx := DU.Ez_vx
  let f_vy := DU.f_vy
  let Ex_vy := DU.Ex_vy
  let Ey_vy := DU.Ey_vy
  let Ez_vy := DU.Ez_vy
  let f_vz := DU.f_vz
  let Ex_vz := DU.Ex_vz
  let Ey_vz := DU.Ey_vz
  let Ez_vz := DU.Ez_vz

  {
    diffusive_flux_f := 0
    diffusive_flux_Ex := 0
    diffusive_flux_Ey := 0
    diffusive_flux_Ez := 0
  }

noncomputable def vxDiffusiveFluxExprs (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFlux :=
  let x := C.x
  let y := C.y
  let z := C.z
  let vx := C.vx
  let vy := C.vy
  let vz := C.vz
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let f_x := DU.f_x
  let Ex_x := DU.Ex_x
  let Ey_x := DU.Ey_x
  let Ez_x := DU.Ez_x
  let f_y := DU.f_y
  let Ex_y := DU.Ex_y
  let Ey_y := DU.Ey_y
  let Ez_y := DU.Ez_y
  let f_z := DU.f_z
  let Ex_z := DU.Ex_z
  let Ey_z := DU.Ey_z
  let Ez_z := DU.Ez_z
  let f_vx := DU.f_vx
  let Ex_vx := DU.Ex_vx
  let Ey_vx := DU.Ey_vx
  let Ez_vx := DU.Ez_vx
  let f_vy := DU.f_vy
  let Ex_vy := DU.Ex_vy
  let Ey_vy := DU.Ey_vy
  let Ez_vy := DU.Ez_vy
  let f_vz := DU.f_vz
  let Ex_vz := DU.Ex_vz
  let Ey_vz := DU.Ey_vz
  let Ez_vz := DU.Ez_vz

  {
    diffusive_flux_f := 0
    diffusive_flux_Ex := 0
    diffusive_flux_Ey := 0
    diffusive_flux_Ez := 0
  }

noncomputable def vyDiffusiveFluxExprs (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFlux :=
  let x := C.x
  let y := C.y
  let z := C.z
  let vx := C.vx
  let vy := C.vy
  let vz := C.vz
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let f_x := DU.f_x
  let Ex_x := DU.Ex_x
  let Ey_x := DU.Ey_x
  let Ez_x := DU.Ez_x
  let f_y := DU.f_y
  let Ex_y := DU.Ex_y
  let Ey_y := DU.Ey_y
  let Ez_y := DU.Ez_y
  let f_z := DU.f_z
  let Ex_z := DU.Ex_z
  let Ey_z := DU.Ey_z
  let Ez_z := DU.Ez_z
  let f_vx := DU.f_vx
  let Ex_vx := DU.Ex_vx
  let Ey_vx := DU.Ey_vx
  let Ez_vx := DU.Ez_vx
  let f_vy := DU.f_vy
  let Ex_vy := DU.Ex_vy
  let Ey_vy := DU.Ey_vy
  let Ez_vy := DU.Ez_vy
  let f_vz := DU.f_vz
  let Ex_vz := DU.Ex_vz
  let Ey_vz := DU.Ey_vz
  let Ez_vz := DU.Ez_vz

  {
    diffusive_flux_f := 0
    diffusive_flux_Ex := 0
    diffusive_flux_Ey := 0
    diffusive_flux_Ez := 0
  }

noncomputable def vzDiffusiveFluxExprs (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFlux :=
  let x := C.x
  let y := C.y
  let z := C.z
  let vx := C.vx
  let vy := C.vy
  let vz := C.vz
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let f_x := DU.f_x
  let Ex_x := DU.Ex_x
  let Ey_x := DU.Ey_x
  let Ez_x := DU.Ez_x
  let f_y := DU.f_y
  let Ex_y := DU.Ex_y
  let Ey_y := DU.Ey_y
  let Ez_y := DU.Ez_y
  let f_z := DU.f_z
  let Ex_z := DU.Ex_z
  let Ey_z := DU.Ey_z
  let Ez_z := DU.Ez_z
  let f_vx := DU.f_vx
  let Ex_vx := DU.Ex_vx
  let Ey_vx := DU.Ey_vx
  let Ez_vx := DU.Ez_vx
  let f_vy := DU.f_vy
  let Ex_vy := DU.Ex_vy
  let Ey_vy := DU.Ey_vy
  let Ez_vy := DU.Ez_vy
  let f_vz := DU.f_vz
  let Ex_vz := DU.Ex_vz
  let Ey_vz := DU.Ey_vz
  let Ez_vz := DU.Ez_vz

  {
    diffusive_flux_f := 0
    diffusive_flux_Ex := 0
    diffusive_flux_Ey := 0
    diffusive_flux_Ez := 0
  }

noncomputable def diffusiveFluxes (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFluxes6D :=
  {
    xDiffusiveFlux := xDiffusiveFluxExprs C P U DU
    yDiffusiveFlux := yDiffusiveFluxExprs C P U DU
    zDiffusiveFlux := zDiffusiveFluxExprs C P U DU
    vxDiffusiveFlux := vxDiffusiveFluxExprs C P U DU
    vyDiffusiveFlux := vyDiffusiveFluxExprs C P U DU
    vzDiffusiveFlux := vzDiffusiveFluxExprs C P U DU
  }

theorem xDiffusiveFluxConsistency (C : Coordinates) (U : State) (P : Parameters) :
    let DU : SpatialGradient :=
      {
        f_x := 0
        Ex_x := 0
        Ey_x := 0
        Ez_x := 0
        f_y := 0
        Ex_y := 0
        Ey_y := 0
        Ez_y := 0
        f_z := 0
        Ex_z := 0
        Ey_z := 0
        Ez_z := 0
        f_vx := 0
        Ex_vx := 0
        Ey_vx := 0
        Ez_vx := 0
        f_vy := 0
        Ex_vy := 0
        Ey_vy := 0
        Ez_vy := 0
        f_vz := 0
        Ex_vz := 0
        Ey_vz := 0
        Ez_vz := 0
      }
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_f) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_Ex) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_Ey) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_Ez) = 0 := by
  constructor
  . simp only [xDiffusiveFluxExprs] <;> ring_nf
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
        Ez_x := 0
        f_y := 0
        Ex_y := 0
        Ey_y := 0
        Ez_y := 0
        f_z := 0
        Ex_z := 0
        Ey_z := 0
        Ez_z := 0
        f_vx := 0
        Ex_vx := 0
        Ey_vx := 0
        Ez_vx := 0
        f_vy := 0
        Ex_vy := 0
        Ey_vy := 0
        Ez_vy := 0
        f_vz := 0
        Ex_vz := 0
        Ey_vz := 0
        Ez_vz := 0
      }
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_f) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_Ex) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_Ey) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_Ez) = 0 := by
  constructor
  . simp only [yDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [yDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [yDiffusiveFluxExprs] <;> ring_nf
  . simp only [yDiffusiveFluxExprs] <;> ring_nf

theorem zDiffusiveFluxConsistency (C : Coordinates) (U : State) (P : Parameters) :
    let DU : SpatialGradient :=
      {
        f_x := 0
        Ex_x := 0
        Ey_x := 0
        Ez_x := 0
        f_y := 0
        Ex_y := 0
        Ey_y := 0
        Ez_y := 0
        f_z := 0
        Ex_z := 0
        Ey_z := 0
        Ez_z := 0
        f_vx := 0
        Ex_vx := 0
        Ey_vx := 0
        Ez_vx := 0
        f_vy := 0
        Ex_vy := 0
        Ey_vy := 0
        Ez_vy := 0
        f_vz := 0
        Ex_vz := 0
        Ey_vz := 0
        Ez_vz := 0
      }
    ((zDiffusiveFluxExprs C P U DU).diffusive_flux_f) = 0 ∧
    ((zDiffusiveFluxExprs C P U DU).diffusive_flux_Ex) = 0 ∧
    ((zDiffusiveFluxExprs C P U DU).diffusive_flux_Ey) = 0 ∧
    ((zDiffusiveFluxExprs C P U DU).diffusive_flux_Ez) = 0 := by
  constructor
  . simp only [zDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [zDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [zDiffusiveFluxExprs] <;> ring_nf
  . simp only [zDiffusiveFluxExprs] <;> ring_nf

theorem vxDiffusiveFluxConsistency (C : Coordinates) (U : State) (P : Parameters) :
    let DU : SpatialGradient :=
      {
        f_x := 0
        Ex_x := 0
        Ey_x := 0
        Ez_x := 0
        f_y := 0
        Ex_y := 0
        Ey_y := 0
        Ez_y := 0
        f_z := 0
        Ex_z := 0
        Ey_z := 0
        Ez_z := 0
        f_vx := 0
        Ex_vx := 0
        Ey_vx := 0
        Ez_vx := 0
        f_vy := 0
        Ex_vy := 0
        Ey_vy := 0
        Ez_vy := 0
        f_vz := 0
        Ex_vz := 0
        Ey_vz := 0
        Ez_vz := 0
      }
    ((vxDiffusiveFluxExprs C P U DU).diffusive_flux_f) = 0 ∧
    ((vxDiffusiveFluxExprs C P U DU).diffusive_flux_Ex) = 0 ∧
    ((vxDiffusiveFluxExprs C P U DU).diffusive_flux_Ey) = 0 ∧
    ((vxDiffusiveFluxExprs C P U DU).diffusive_flux_Ez) = 0 := by
  constructor
  . simp only [vxDiffusiveFluxExprs] <;> ring_nf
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
        Ez_x := 0
        f_y := 0
        Ex_y := 0
        Ey_y := 0
        Ez_y := 0
        f_z := 0
        Ex_z := 0
        Ey_z := 0
        Ez_z := 0
        f_vx := 0
        Ex_vx := 0
        Ey_vx := 0
        Ez_vx := 0
        f_vy := 0
        Ex_vy := 0
        Ey_vy := 0
        Ez_vy := 0
        f_vz := 0
        Ex_vz := 0
        Ey_vz := 0
        Ez_vz := 0
      }
    ((vyDiffusiveFluxExprs C P U DU).diffusive_flux_f) = 0 ∧
    ((vyDiffusiveFluxExprs C P U DU).diffusive_flux_Ex) = 0 ∧
    ((vyDiffusiveFluxExprs C P U DU).diffusive_flux_Ey) = 0 ∧
    ((vyDiffusiveFluxExprs C P U DU).diffusive_flux_Ez) = 0 := by
  constructor
  . simp only [vyDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [vyDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [vyDiffusiveFluxExprs] <;> ring_nf
  . simp only [vyDiffusiveFluxExprs] <;> ring_nf

theorem vzDiffusiveFluxConsistency (C : Coordinates) (U : State) (P : Parameters) :
    let DU : SpatialGradient :=
      {
        f_x := 0
        Ex_x := 0
        Ey_x := 0
        Ez_x := 0
        f_y := 0
        Ex_y := 0
        Ey_y := 0
        Ez_y := 0
        f_z := 0
        Ex_z := 0
        Ey_z := 0
        Ez_z := 0
        f_vx := 0
        Ex_vx := 0
        Ey_vx := 0
        Ez_vx := 0
        f_vy := 0
        Ex_vy := 0
        Ey_vy := 0
        Ez_vy := 0
        f_vz := 0
        Ex_vz := 0
        Ey_vz := 0
        Ez_vz := 0
      }
    ((vzDiffusiveFluxExprs C P U DU).diffusive_flux_f) = 0 ∧
    ((vzDiffusiveFluxExprs C P U DU).diffusive_flux_Ex) = 0 ∧
    ((vzDiffusiveFluxExprs C P U DU).diffusive_flux_Ey) = 0 ∧
    ((vzDiffusiveFluxExprs C P U DU).diffusive_flux_Ez) = 0 := by
  constructor
  . simp only [vzDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [vzDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [vzDiffusiveFluxExprs] <;> ring_nf
  . simp only [vzDiffusiveFluxExprs] <;> ring_nf

structure Source where
  source_f : Real
  source_Ex : Real
  source_Ey : Real
  source_Ez : Real

noncomputable def SourceExprs (C : Coordinates) (P : Parameters) (U : State) : Source :=
  let x := C.x
  let y := C.y
  let z := C.z
  let vx := C.vx
  let vy := C.vy
  let vz := C.vz
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez

  {
    source_f := 0
    source_Ex := 0
    source_Ey := 0
    source_Ez := 0
  }

structure SourceSpeed where
  mu1 : Real
  mu2 : Real
  mu3 : Real
  mu4 : Real

noncomputable def SourceSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : SourceSpeed :=
  let x := C.x
  let y := C.y
  let z := C.z
  let vx := C.vx
  let vy := C.vy
  let vz := C.vz
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez

  {
    mu1 := 0
    mu2 := 0
    mu3 := 0
    mu4 := 0
  }

structure SourceJacobian where
  source_f : StateGradient
  source_Ex : StateGradient
  source_Ey : StateGradient
  source_Ez : StateGradient

noncomputable def SourceJacobianExprs (C : Coordinates) (P : Parameters) (U : State) : SourceJacobian :=
  let x := C.x
  let y := C.y
  let z := C.z
  let vx := C.vx
  let vy := C.vy
  let vz := C.vz
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez

  {
    source_f :=
      {
        d_f := 0
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
      }
    source_Ex :=
      {
        d_f := 0
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
      }
    source_Ey :=
      {
        d_f := 0
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
      }
    source_Ez :=
      {
        d_f := 0
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
      }
  }

structure SourceJacobianEigen where
  lambda1 : Real
  lambda2 : Real
  lambda3 : Real
  lambda4 : Real

noncomputable def SourceJacobianEigenExprs (C : Coordinates) (P : Parameters) (U : State) : SourceJacobianEigen :=
  let x := C.x
  let y := C.y
  let z := C.z
  let vx := C.vx
  let vy := C.vy
  let vz := C.vz
  let q := P.q
  let m := P.m
  let f := U.f
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez

  {
    lambda1 := 0
    lambda2 := 0
    lambda3 := 0
    lambda4 := 0
  }

theorem SourceHyperbolicity (C : Coordinates) (P : Parameters) (U : State) :
    (∃ r1 : Real, r1 = (SourceJacobianEigenExprs C P U).lambda1) ∧
    (∃ r2 : Real, r2 = (SourceJacobianEigenExprs C P U).lambda2) ∧
    (∃ r3 : Real, r3 = (SourceJacobianEigenExprs C P U).lambda3) ∧
    (∃ r4 : Real, r4 = (SourceJacobianEigenExprs C P U).lambda4) := by
  constructor
  . refine ⟨(SourceJacobianEigenExprs C P U).lambda1, rfl⟩
  constructor
  . refine ⟨(SourceJacobianEigenExprs C P U).lambda2, rfl⟩
  constructor
  . refine ⟨(SourceJacobianEigenExprs C P U).lambda3, rfl⟩
  . refine ⟨(SourceJacobianEigenExprs C P U).lambda4, rfl⟩

theorem SourceStability (C : Coordinates) (P : Parameters) (U : State) :
    ((abs (SourceSpeedExprs C P U).mu1) ≥ (abs (SourceJacobianEigenExprs C P U).lambda1)) ∧
    ((abs (SourceSpeedExprs C P U).mu2) ≥ (abs (SourceJacobianEigenExprs C P U).lambda2)) ∧
    ((abs (SourceSpeedExprs C P U).mu3) ≥ (abs (SourceJacobianEigenExprs C P U).lambda3)) ∧
    ((abs (SourceSpeedExprs C P U).mu4) ≥ (abs (SourceJacobianEigenExprs C P U).lambda4)) := by
  constructor
  . simp [SourceSpeedExprs, SourceJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [SourceSpeedExprs, SourceJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [SourceSpeedExprs, SourceJacobianEigenExprs] <;> ring_nf
  . simp [SourceSpeedExprs, SourceJacobianEigenExprs] <;> ring_nf

end es_vlasov_3x3v

namespace es_vlasov_3x3v_lax_friedrichs

open es_vlasov_3x3v

structure Wave where
  wave_f : Real
  wave_Ex : Real
  wave_Ey : Real
  wave_Ez : Real

structure WaveFamily where
  wave1 : Wave
  wave2 : Wave

structure Waves6D where
  xWaveFamily : WaveFamily
  yWaveFamily : WaveFamily
  zWaveFamily : WaveFamily
  vxWaveFamily : WaveFamily
  vyWaveFamily : WaveFamily
  vzWaveFamily : WaveFamily

noncomputable def xWaveFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let z_L := CL.z
  let z_R := CR.z
  let vx_L := CL.vx
  let vx_R := CR.vx
  let vy_L := CL.vy
  let vy_R := CR.vy
  let vz_L := CL.vz
  let vz_R := CR.vz
  let f_L := UL.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey_R := UR.Ey
  let Ez_L := UL.Ez
  let Ez_R := UR.Ez
  let q := P.q
  let m := P.m
  let expr1 := (f_R - f_L)
  let expr2 := (max (abs vx_L) (abs vx_R))
  let expr3 := (((vx_R * f_R) - (vx_L * f_L)) / expr2)
  let expr4 := (Ex_R - Ex_L)
  let expr5 := (0 - 0)
  let expr6 := (expr5 / expr2)
  let expr7 := (Ey_R - Ey_L)
  let expr8 := (Ez_R - Ez_L)
  let expr9 := (max (abs vy_L) (abs vy_R))
  let expr10 := (((vy_R * f_R) - (vy_L * f_L)) / expr9)
  let expr11 := (expr5 / expr9)
  let expr12 := (max (abs vz_L) (abs vz_R))
  let expr13 := (((vz_R * f_R) - (vz_L * f_L)) / expr12)
  let expr14 := (expr5 / expr12)
  let expr15 := (q * Ex_R)
  let expr16 := (q * Ex_L)
  let expr17 := (max (abs (expr16 / m)) (abs (expr15 / m)))
  let expr18 := ((((expr15 * f_R) / m) - ((expr16 * f_L) / m)) / expr17)
  let expr19 := (expr5 / expr17)
  let expr20 := (q * Ey_R)
  let expr21 := (q * Ey_L)
  let expr22 := (max (abs (expr21 / m)) (abs (expr20 / m)))
  let expr23 := ((((expr20 * f_R) / m) - ((expr21 * f_L) / m)) / expr22)
  let expr24 := (expr5 / expr22)
  let expr25 := (q * Ez_R)
  let expr26 := (q * Ez_L)
  let expr27 := (max (abs (expr26 / m)) (abs (expr25 / m)))
  let expr28 := ((((expr25 * f_R) / m) - ((expr26 * f_L) / m)) / expr27)
  let expr29 := (expr5 / expr27)
  {
    wave1 :=
      {
        wave_f := ((1 / 2 : Real) * (expr1 - expr3))
        wave_Ex := ((1 / 2 : Real) * (expr4 - expr6))
        wave_Ey := ((1 / 2 : Real) * (expr7 - expr6))
        wave_Ez := ((1 / 2 : Real) * (expr8 - expr6))
      }
    wave2 :=
      {
        wave_f := ((1 / 2 : Real) * (expr1 + expr3))
        wave_Ex := ((1 / 2 : Real) * (expr4 + expr6))
        wave_Ey := ((1 / 2 : Real) * (expr7 + expr6))
        wave_Ez := ((1 / 2 : Real) * (expr8 + expr6))
      }
  }

noncomputable def yWaveFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let z_L := CL.z
  let z_R := CR.z
  let vx_L := CL.vx
  let vx_R := CR.vx
  let vy_L := CL.vy
  let vy_R := CR.vy
  let vz_L := CL.vz
  let vz_R := CR.vz
  let f_L := UL.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey_R := UR.Ey
  let Ez_L := UL.Ez
  let Ez_R := UR.Ez
  let q := P.q
  let m := P.m
  let expr1 := (f_R - f_L)
  let expr2 := (max (abs vx_L) (abs vx_R))
  let expr3 := (((vx_R * f_R) - (vx_L * f_L)) / expr2)
  let expr4 := (Ex_R - Ex_L)
  let expr5 := (0 - 0)
  let expr6 := (expr5 / expr2)
  let expr7 := (Ey_R - Ey_L)
  let expr8 := (Ez_R - Ez_L)
  let expr9 := (max (abs vy_L) (abs vy_R))
  let expr10 := (((vy_R * f_R) - (vy_L * f_L)) / expr9)
  let expr11 := (expr5 / expr9)
  let expr12 := (max (abs vz_L) (abs vz_R))
  let expr13 := (((vz_R * f_R) - (vz_L * f_L)) / expr12)
  let expr14 := (expr5 / expr12)
  let expr15 := (q * Ex_R)
  let expr16 := (q * Ex_L)
  let expr17 := (max (abs (expr16 / m)) (abs (expr15 / m)))
  let expr18 := ((((expr15 * f_R) / m) - ((expr16 * f_L) / m)) / expr17)
  let expr19 := (expr5 / expr17)
  let expr20 := (q * Ey_R)
  let expr21 := (q * Ey_L)
  let expr22 := (max (abs (expr21 / m)) (abs (expr20 / m)))
  let expr23 := ((((expr20 * f_R) / m) - ((expr21 * f_L) / m)) / expr22)
  let expr24 := (expr5 / expr22)
  let expr25 := (q * Ez_R)
  let expr26 := (q * Ez_L)
  let expr27 := (max (abs (expr26 / m)) (abs (expr25 / m)))
  let expr28 := ((((expr25 * f_R) / m) - ((expr26 * f_L) / m)) / expr27)
  let expr29 := (expr5 / expr27)
  {
    wave1 :=
      {
        wave_f := ((1 / 2 : Real) * (expr1 - expr10))
        wave_Ex := ((1 / 2 : Real) * (expr4 - expr11))
        wave_Ey := ((1 / 2 : Real) * (expr7 - expr11))
        wave_Ez := ((1 / 2 : Real) * (expr8 - expr11))
      }
    wave2 :=
      {
        wave_f := ((1 / 2 : Real) * (expr1 + expr10))
        wave_Ex := ((1 / 2 : Real) * (expr4 + expr11))
        wave_Ey := ((1 / 2 : Real) * (expr7 + expr11))
        wave_Ez := ((1 / 2 : Real) * (expr8 + expr11))
      }
  }

noncomputable def zWaveFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let z_L := CL.z
  let z_R := CR.z
  let vx_L := CL.vx
  let vx_R := CR.vx
  let vy_L := CL.vy
  let vy_R := CR.vy
  let vz_L := CL.vz
  let vz_R := CR.vz
  let f_L := UL.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey_R := UR.Ey
  let Ez_L := UL.Ez
  let Ez_R := UR.Ez
  let q := P.q
  let m := P.m
  let expr1 := (f_R - f_L)
  let expr2 := (max (abs vx_L) (abs vx_R))
  let expr3 := (((vx_R * f_R) - (vx_L * f_L)) / expr2)
  let expr4 := (Ex_R - Ex_L)
  let expr5 := (0 - 0)
  let expr6 := (expr5 / expr2)
  let expr7 := (Ey_R - Ey_L)
  let expr8 := (Ez_R - Ez_L)
  let expr9 := (max (abs vy_L) (abs vy_R))
  let expr10 := (((vy_R * f_R) - (vy_L * f_L)) / expr9)
  let expr11 := (expr5 / expr9)
  let expr12 := (max (abs vz_L) (abs vz_R))
  let expr13 := (((vz_R * f_R) - (vz_L * f_L)) / expr12)
  let expr14 := (expr5 / expr12)
  let expr15 := (q * Ex_R)
  let expr16 := (q * Ex_L)
  let expr17 := (max (abs (expr16 / m)) (abs (expr15 / m)))
  let expr18 := ((((expr15 * f_R) / m) - ((expr16 * f_L) / m)) / expr17)
  let expr19 := (expr5 / expr17)
  let expr20 := (q * Ey_R)
  let expr21 := (q * Ey_L)
  let expr22 := (max (abs (expr21 / m)) (abs (expr20 / m)))
  let expr23 := ((((expr20 * f_R) / m) - ((expr21 * f_L) / m)) / expr22)
  let expr24 := (expr5 / expr22)
  let expr25 := (q * Ez_R)
  let expr26 := (q * Ez_L)
  let expr27 := (max (abs (expr26 / m)) (abs (expr25 / m)))
  let expr28 := ((((expr25 * f_R) / m) - ((expr26 * f_L) / m)) / expr27)
  let expr29 := (expr5 / expr27)
  {
    wave1 :=
      {
        wave_f := ((1 / 2 : Real) * (expr1 - expr13))
        wave_Ex := ((1 / 2 : Real) * (expr4 - expr14))
        wave_Ey := ((1 / 2 : Real) * (expr7 - expr14))
        wave_Ez := ((1 / 2 : Real) * (expr8 - expr14))
      }
    wave2 :=
      {
        wave_f := ((1 / 2 : Real) * (expr1 + expr13))
        wave_Ex := ((1 / 2 : Real) * (expr4 + expr14))
        wave_Ey := ((1 / 2 : Real) * (expr7 + expr14))
        wave_Ez := ((1 / 2 : Real) * (expr8 + expr14))
      }
  }

noncomputable def vxWaveFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let z_L := CL.z
  let z_R := CR.z
  let vx_L := CL.vx
  let vx_R := CR.vx
  let vy_L := CL.vy
  let vy_R := CR.vy
  let vz_L := CL.vz
  let vz_R := CR.vz
  let f_L := UL.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey_R := UR.Ey
  let Ez_L := UL.Ez
  let Ez_R := UR.Ez
  let q := P.q
  let m := P.m
  let expr1 := (f_R - f_L)
  let expr2 := (max (abs vx_L) (abs vx_R))
  let expr3 := (((vx_R * f_R) - (vx_L * f_L)) / expr2)
  let expr4 := (Ex_R - Ex_L)
  let expr5 := (0 - 0)
  let expr6 := (expr5 / expr2)
  let expr7 := (Ey_R - Ey_L)
  let expr8 := (Ez_R - Ez_L)
  let expr9 := (max (abs vy_L) (abs vy_R))
  let expr10 := (((vy_R * f_R) - (vy_L * f_L)) / expr9)
  let expr11 := (expr5 / expr9)
  let expr12 := (max (abs vz_L) (abs vz_R))
  let expr13 := (((vz_R * f_R) - (vz_L * f_L)) / expr12)
  let expr14 := (expr5 / expr12)
  let expr15 := (q * Ex_R)
  let expr16 := (q * Ex_L)
  let expr17 := (max (abs (expr16 / m)) (abs (expr15 / m)))
  let expr18 := ((((expr15 * f_R) / m) - ((expr16 * f_L) / m)) / expr17)
  let expr19 := (expr5 / expr17)
  let expr20 := (q * Ey_R)
  let expr21 := (q * Ey_L)
  let expr22 := (max (abs (expr21 / m)) (abs (expr20 / m)))
  let expr23 := ((((expr20 * f_R) / m) - ((expr21 * f_L) / m)) / expr22)
  let expr24 := (expr5 / expr22)
  let expr25 := (q * Ez_R)
  let expr26 := (q * Ez_L)
  let expr27 := (max (abs (expr26 / m)) (abs (expr25 / m)))
  let expr28 := ((((expr25 * f_R) / m) - ((expr26 * f_L) / m)) / expr27)
  let expr29 := (expr5 / expr27)
  {
    wave1 :=
      {
        wave_f := ((1 / 2 : Real) * (expr1 - expr18))
        wave_Ex := ((1 / 2 : Real) * (expr4 - expr19))
        wave_Ey := ((1 / 2 : Real) * (expr7 - expr19))
        wave_Ez := ((1 / 2 : Real) * (expr8 - expr19))
      }
    wave2 :=
      {
        wave_f := ((1 / 2 : Real) * (expr1 + expr18))
        wave_Ex := ((1 / 2 : Real) * (expr4 + expr19))
        wave_Ey := ((1 / 2 : Real) * (expr7 + expr19))
        wave_Ez := ((1 / 2 : Real) * (expr8 + expr19))
      }
  }

noncomputable def vyWaveFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let z_L := CL.z
  let z_R := CR.z
  let vx_L := CL.vx
  let vx_R := CR.vx
  let vy_L := CL.vy
  let vy_R := CR.vy
  let vz_L := CL.vz
  let vz_R := CR.vz
  let f_L := UL.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey_R := UR.Ey
  let Ez_L := UL.Ez
  let Ez_R := UR.Ez
  let q := P.q
  let m := P.m
  let expr1 := (f_R - f_L)
  let expr2 := (max (abs vx_L) (abs vx_R))
  let expr3 := (((vx_R * f_R) - (vx_L * f_L)) / expr2)
  let expr4 := (Ex_R - Ex_L)
  let expr5 := (0 - 0)
  let expr6 := (expr5 / expr2)
  let expr7 := (Ey_R - Ey_L)
  let expr8 := (Ez_R - Ez_L)
  let expr9 := (max (abs vy_L) (abs vy_R))
  let expr10 := (((vy_R * f_R) - (vy_L * f_L)) / expr9)
  let expr11 := (expr5 / expr9)
  let expr12 := (max (abs vz_L) (abs vz_R))
  let expr13 := (((vz_R * f_R) - (vz_L * f_L)) / expr12)
  let expr14 := (expr5 / expr12)
  let expr15 := (q * Ex_R)
  let expr16 := (q * Ex_L)
  let expr17 := (max (abs (expr16 / m)) (abs (expr15 / m)))
  let expr18 := ((((expr15 * f_R) / m) - ((expr16 * f_L) / m)) / expr17)
  let expr19 := (expr5 / expr17)
  let expr20 := (q * Ey_R)
  let expr21 := (q * Ey_L)
  let expr22 := (max (abs (expr21 / m)) (abs (expr20 / m)))
  let expr23 := ((((expr20 * f_R) / m) - ((expr21 * f_L) / m)) / expr22)
  let expr24 := (expr5 / expr22)
  let expr25 := (q * Ez_R)
  let expr26 := (q * Ez_L)
  let expr27 := (max (abs (expr26 / m)) (abs (expr25 / m)))
  let expr28 := ((((expr25 * f_R) / m) - ((expr26 * f_L) / m)) / expr27)
  let expr29 := (expr5 / expr27)
  {
    wave1 :=
      {
        wave_f := ((1 / 2 : Real) * (expr1 - expr23))
        wave_Ex := ((1 / 2 : Real) * (expr4 - expr24))
        wave_Ey := ((1 / 2 : Real) * (expr7 - expr24))
        wave_Ez := ((1 / 2 : Real) * (expr8 - expr24))
      }
    wave2 :=
      {
        wave_f := ((1 / 2 : Real) * (expr1 + expr23))
        wave_Ex := ((1 / 2 : Real) * (expr4 + expr24))
        wave_Ey := ((1 / 2 : Real) * (expr7 + expr24))
        wave_Ez := ((1 / 2 : Real) * (expr8 + expr24))
      }
  }

noncomputable def vzWaveFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let z_L := CL.z
  let z_R := CR.z
  let vx_L := CL.vx
  let vx_R := CR.vx
  let vy_L := CL.vy
  let vy_R := CR.vy
  let vz_L := CL.vz
  let vz_R := CR.vz
  let f_L := UL.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey_R := UR.Ey
  let Ez_L := UL.Ez
  let Ez_R := UR.Ez
  let q := P.q
  let m := P.m
  let expr1 := (f_R - f_L)
  let expr2 := (max (abs vx_L) (abs vx_R))
  let expr3 := (((vx_R * f_R) - (vx_L * f_L)) / expr2)
  let expr4 := (Ex_R - Ex_L)
  let expr5 := (0 - 0)
  let expr6 := (expr5 / expr2)
  let expr7 := (Ey_R - Ey_L)
  let expr8 := (Ez_R - Ez_L)
  let expr9 := (max (abs vy_L) (abs vy_R))
  let expr10 := (((vy_R * f_R) - (vy_L * f_L)) / expr9)
  let expr11 := (expr5 / expr9)
  let expr12 := (max (abs vz_L) (abs vz_R))
  let expr13 := (((vz_R * f_R) - (vz_L * f_L)) / expr12)
  let expr14 := (expr5 / expr12)
  let expr15 := (q * Ex_R)
  let expr16 := (q * Ex_L)
  let expr17 := (max (abs (expr16 / m)) (abs (expr15 / m)))
  let expr18 := ((((expr15 * f_R) / m) - ((expr16 * f_L) / m)) / expr17)
  let expr19 := (expr5 / expr17)
  let expr20 := (q * Ey_R)
  let expr21 := (q * Ey_L)
  let expr22 := (max (abs (expr21 / m)) (abs (expr20 / m)))
  let expr23 := ((((expr20 * f_R) / m) - ((expr21 * f_L) / m)) / expr22)
  let expr24 := (expr5 / expr22)
  let expr25 := (q * Ez_R)
  let expr26 := (q * Ez_L)
  let expr27 := (max (abs (expr26 / m)) (abs (expr25 / m)))
  let expr28 := ((((expr25 * f_R) / m) - ((expr26 * f_L) / m)) / expr27)
  let expr29 := (expr5 / expr27)
  {
    wave1 :=
      {
        wave_f := ((1 / 2 : Real) * (expr1 - expr28))
        wave_Ex := ((1 / 2 : Real) * (expr4 - expr29))
        wave_Ey := ((1 / 2 : Real) * (expr7 - expr29))
        wave_Ez := ((1 / 2 : Real) * (expr8 - expr29))
      }
    wave2 :=
      {
        wave_f := ((1 / 2 : Real) * (expr1 + expr28))
        wave_Ex := ((1 / 2 : Real) * (expr4 + expr29))
        wave_Ey := ((1 / 2 : Real) * (expr7 + expr29))
        wave_Ez := ((1 / 2 : Real) * (expr8 + expr29))
      }
  }

noncomputable def waves (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Waves6D :=
  {
    xWaveFamily := xWaveFamilyExprs CL CR UL UR P
    yWaveFamily := yWaveFamilyExprs CL CR UL UR P
    zWaveFamily := zWaveFamilyExprs CL CR UL UR P
    vxWaveFamily := vxWaveFamilyExprs CL CR UL UR P
    vyWaveFamily := vyWaveFamilyExprs CL CR UL UR P
    vzWaveFamily := vzWaveFamilyExprs CL CR UL UR P
  }

theorem xWaveConsistency (C : Coordinates) (U : State) (P : Parameters) :
    ((xWaveFamilyExprs C C U U P).wave1.wave_f) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_f) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_Ex) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_Ex) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_Ey) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_Ey) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_Ez) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_Ez) = 0 := by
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
    ((yWaveFamilyExprs C C U U P).wave2.wave_Ey) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave1.wave_Ez) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave2.wave_Ez) = 0 := by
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
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp

theorem zWaveConsistency (C : Coordinates) (U : State) (P : Parameters) :
    ((zWaveFamilyExprs C C U U P).wave1.wave_f) = 0 ∧
    ((zWaveFamilyExprs C C U U P).wave2.wave_f) = 0 ∧
    ((zWaveFamilyExprs C C U U P).wave1.wave_Ex) = 0 ∧
    ((zWaveFamilyExprs C C U U P).wave2.wave_Ex) = 0 ∧
    ((zWaveFamilyExprs C C U U P).wave1.wave_Ey) = 0 ∧
    ((zWaveFamilyExprs C C U U P).wave2.wave_Ey) = 0 ∧
    ((zWaveFamilyExprs C C U U P).wave1.wave_Ez) = 0 ∧
    ((zWaveFamilyExprs C C U U P).wave2.wave_Ez) = 0 := by
  constructor
  . simp [zWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zWaveFamilyExprs] <;> ring_nf <;> field_simp
  . simp [zWaveFamilyExprs] <;> ring_nf <;> field_simp

theorem vxWaveConsistency (C : Coordinates) (U : State) (P : Parameters) :
    ((vxWaveFamilyExprs C C U U P).wave1.wave_f) = 0 ∧
    ((vxWaveFamilyExprs C C U U P).wave2.wave_f) = 0 ∧
    ((vxWaveFamilyExprs C C U U P).wave1.wave_Ex) = 0 ∧
    ((vxWaveFamilyExprs C C U U P).wave2.wave_Ex) = 0 ∧
    ((vxWaveFamilyExprs C C U U P).wave1.wave_Ey) = 0 ∧
    ((vxWaveFamilyExprs C C U U P).wave2.wave_Ey) = 0 ∧
    ((vxWaveFamilyExprs C C U U P).wave1.wave_Ez) = 0 ∧
    ((vxWaveFamilyExprs C C U U P).wave2.wave_Ez) = 0 := by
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
    ((vyWaveFamilyExprs C C U U P).wave2.wave_Ey) = 0 ∧
    ((vyWaveFamilyExprs C C U U P).wave1.wave_Ez) = 0 ∧
    ((vyWaveFamilyExprs C C U U P).wave2.wave_Ez) = 0 := by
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
  constructor
  . simp [vyWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [vyWaveFamilyExprs] <;> ring_nf <;> field_simp
  . simp [vyWaveFamilyExprs] <;> ring_nf <;> field_simp

theorem vzWaveConsistency (C : Coordinates) (U : State) (P : Parameters) :
    ((vzWaveFamilyExprs C C U U P).wave1.wave_f) = 0 ∧
    ((vzWaveFamilyExprs C C U U P).wave2.wave_f) = 0 ∧
    ((vzWaveFamilyExprs C C U U P).wave1.wave_Ex) = 0 ∧
    ((vzWaveFamilyExprs C C U U P).wave2.wave_Ex) = 0 ∧
    ((vzWaveFamilyExprs C C U U P).wave1.wave_Ey) = 0 ∧
    ((vzWaveFamilyExprs C C U U P).wave2.wave_Ey) = 0 ∧
    ((vzWaveFamilyExprs C C U U P).wave1.wave_Ez) = 0 ∧
    ((vzWaveFamilyExprs C C U U P).wave2.wave_Ez) = 0 := by
  constructor
  . simp [vzWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [vzWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [vzWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [vzWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [vzWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [vzWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [vzWaveFamilyExprs] <;> ring_nf <;> field_simp
  . simp [vzWaveFamilyExprs] <;> ring_nf <;> field_simp

structure StateJump where
  jump_f : Real
  jump_Ex : Real
  jump_Ey : Real
  jump_Ez : Real

structure StateJumps6D where
  xStateJump : StateJump
  yStateJump : StateJump
  zStateJump : StateJump
  vxStateJump : StateJump
  vyStateJump : StateJump
  vzStateJump : StateJump

noncomputable def xStateJumpExprs (UL : State) (UR : State) : StateJump :=
  let f_L := UL.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey_R := UR.Ey
  let Ez_L := UL.Ez
  let Ez_R := UR.Ez
  {
    jump_f := f_R - f_L
    jump_Ex := Ex_R - Ex_L
    jump_Ey := Ey_R - Ey_L
    jump_Ez := Ez_R - Ez_L
  }

noncomputable def yStateJumpExprs (UL : State) (UR : State) : StateJump :=
  let f_L := UL.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey_R := UR.Ey
  let Ez_L := UL.Ez
  let Ez_R := UR.Ez
  {
    jump_f := f_R - f_L
    jump_Ex := Ex_R - Ex_L
    jump_Ey := Ey_R - Ey_L
    jump_Ez := Ez_R - Ez_L
  }

noncomputable def zStateJumpExprs (UL : State) (UR : State) : StateJump :=
  let f_L := UL.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey_R := UR.Ey
  let Ez_L := UL.Ez
  let Ez_R := UR.Ez
  {
    jump_f := f_R - f_L
    jump_Ex := Ex_R - Ex_L
    jump_Ey := Ey_R - Ey_L
    jump_Ez := Ez_R - Ez_L
  }

noncomputable def vxStateJumpExprs (UL : State) (UR : State) : StateJump :=
  let f_L := UL.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey_R := UR.Ey
  let Ez_L := UL.Ez
  let Ez_R := UR.Ez
  {
    jump_f := f_R - f_L
    jump_Ex := Ex_R - Ex_L
    jump_Ey := Ey_R - Ey_L
    jump_Ez := Ez_R - Ez_L
  }

noncomputable def vyStateJumpExprs (UL : State) (UR : State) : StateJump :=
  let f_L := UL.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey_R := UR.Ey
  let Ez_L := UL.Ez
  let Ez_R := UR.Ez
  {
    jump_f := f_R - f_L
    jump_Ex := Ex_R - Ex_L
    jump_Ey := Ey_R - Ey_L
    jump_Ez := Ez_R - Ez_L
  }

noncomputable def vzStateJumpExprs (UL : State) (UR : State) : StateJump :=
  let f_L := UL.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey_R := UR.Ey
  let Ez_L := UL.Ez
  let Ez_R := UR.Ez
  {
    jump_f := f_R - f_L
    jump_Ex := Ex_R - Ex_L
    jump_Ey := Ey_R - Ey_L
    jump_Ez := Ez_R - Ez_L
  }

noncomputable def stateJumps (UL : State) (UR : State) : StateJumps6D :=
  {
    xStateJump := xStateJumpExprs UL UR
    yStateJump := yStateJumpExprs UL UR
    zStateJump := zStateJumpExprs UL UR
    vxStateJump := vxStateJumpExprs UL UR
    vyStateJump := vyStateJumpExprs UL UR
    vzStateJump := vzStateJumpExprs UL UR
  }

structure WaveSum where
  wave_sum_f : Real
  wave_sum_Ex : Real
  wave_sum_Ey : Real
  wave_sum_Ez : Real

structure WaveSums6D where
  xWaveSum : WaveSum
  yWaveSum : WaveSum
  zWaveSum : WaveSum
  vxWaveSum : WaveSum
  vyWaveSum : WaveSum
  vzWaveSum : WaveSum

noncomputable def xWaveSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveSum :=
  {
    wave_sum_f := (xWaveFamilyExprs CL CR UL UR P).wave1.wave_f + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_f
    wave_sum_Ex := (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex
    wave_sum_Ey := (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey
    wave_sum_Ez := (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Ez + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Ez
  }

noncomputable def yWaveSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveSum :=
  {
    wave_sum_f := (yWaveFamilyExprs CL CR UL UR P).wave1.wave_f + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_f
    wave_sum_Ex := (yWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex
    wave_sum_Ey := (yWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey
    wave_sum_Ez := (yWaveFamilyExprs CL CR UL UR P).wave1.wave_Ez + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_Ez
  }

noncomputable def zWaveSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveSum :=
  {
    wave_sum_f := (zWaveFamilyExprs CL CR UL UR P).wave1.wave_f + (zWaveFamilyExprs CL CR UL UR P).wave2.wave_f
    wave_sum_Ex := (zWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex + (zWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex
    wave_sum_Ey := (zWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey + (zWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey
    wave_sum_Ez := (zWaveFamilyExprs CL CR UL UR P).wave1.wave_Ez + (zWaveFamilyExprs CL CR UL UR P).wave2.wave_Ez
  }

noncomputable def vxWaveSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveSum :=
  {
    wave_sum_f := (vxWaveFamilyExprs CL CR UL UR P).wave1.wave_f + (vxWaveFamilyExprs CL CR UL UR P).wave2.wave_f
    wave_sum_Ex := (vxWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex + (vxWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex
    wave_sum_Ey := (vxWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey + (vxWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey
    wave_sum_Ez := (vxWaveFamilyExprs CL CR UL UR P).wave1.wave_Ez + (vxWaveFamilyExprs CL CR UL UR P).wave2.wave_Ez
  }

noncomputable def vyWaveSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveSum :=
  {
    wave_sum_f := (vyWaveFamilyExprs CL CR UL UR P).wave1.wave_f + (vyWaveFamilyExprs CL CR UL UR P).wave2.wave_f
    wave_sum_Ex := (vyWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex + (vyWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex
    wave_sum_Ey := (vyWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey + (vyWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey
    wave_sum_Ez := (vyWaveFamilyExprs CL CR UL UR P).wave1.wave_Ez + (vyWaveFamilyExprs CL CR UL UR P).wave2.wave_Ez
  }

noncomputable def vzWaveSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveSum :=
  {
    wave_sum_f := (vzWaveFamilyExprs CL CR UL UR P).wave1.wave_f + (vzWaveFamilyExprs CL CR UL UR P).wave2.wave_f
    wave_sum_Ex := (vzWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex + (vzWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex
    wave_sum_Ey := (vzWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey + (vzWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey
    wave_sum_Ez := (vzWaveFamilyExprs CL CR UL UR P).wave1.wave_Ez + (vzWaveFamilyExprs CL CR UL UR P).wave2.wave_Ez
  }

noncomputable def waveSums (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveSums6D :=
  {
    xWaveSum := xWaveSumExprs CL CR UL UR P
    yWaveSum := yWaveSumExprs CL CR UL UR P
    zWaveSum := zWaveSumExprs CL CR UL UR P
    vxWaveSum := vxWaveSumExprs CL CR UL UR P
    vyWaveSum := vyWaveSumExprs CL CR UL UR P
    vzWaveSum := vzWaveSumExprs CL CR UL UR P
  }

theorem xWaveJumpCondition (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) :
    ((xStateJumpExprs UL UR).jump_f = (xWaveSumExprs CL CR UL UR P).wave_sum_f) ∧
    ((xStateJumpExprs UL UR).jump_Ex = (xWaveSumExprs CL CR UL UR P).wave_sum_Ex) ∧
    ((xStateJumpExprs UL UR).jump_Ey = (xWaveSumExprs CL CR UL UR P).wave_sum_Ey) ∧
    ((xStateJumpExprs UL UR).jump_Ez = (xWaveSumExprs CL CR UL UR P).wave_sum_Ez) := by
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs] <;> (ring_nf)
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs] <;> (ring_nf)

theorem yWaveJumpCondition (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) :
    ((yStateJumpExprs UL UR).jump_f = (yWaveSumExprs CL CR UL UR P).wave_sum_f) ∧
    ((yStateJumpExprs UL UR).jump_Ex = (yWaveSumExprs CL CR UL UR P).wave_sum_Ex) ∧
    ((yStateJumpExprs UL UR).jump_Ey = (yWaveSumExprs CL CR UL UR P).wave_sum_Ey) ∧
    ((yStateJumpExprs UL UR).jump_Ez = (yWaveSumExprs CL CR UL UR P).wave_sum_Ez) := by
  constructor
  . simp [yStateJumpExprs, yWaveSumExprs, yWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [yStateJumpExprs, yWaveSumExprs, yWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [yStateJumpExprs, yWaveSumExprs, yWaveFamilyExprs] <;> (ring_nf)
  . simp [yStateJumpExprs, yWaveSumExprs, yWaveFamilyExprs] <;> (ring_nf)

theorem zWaveJumpCondition (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) :
    ((zStateJumpExprs UL UR).jump_f = (zWaveSumExprs CL CR UL UR P).wave_sum_f) ∧
    ((zStateJumpExprs UL UR).jump_Ex = (zWaveSumExprs CL CR UL UR P).wave_sum_Ex) ∧
    ((zStateJumpExprs UL UR).jump_Ey = (zWaveSumExprs CL CR UL UR P).wave_sum_Ey) ∧
    ((zStateJumpExprs UL UR).jump_Ez = (zWaveSumExprs CL CR UL UR P).wave_sum_Ez) := by
  constructor
  . simp [zStateJumpExprs, zWaveSumExprs, zWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [zStateJumpExprs, zWaveSumExprs, zWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [zStateJumpExprs, zWaveSumExprs, zWaveFamilyExprs] <;> (ring_nf)
  . simp [zStateJumpExprs, zWaveSumExprs, zWaveFamilyExprs] <;> (ring_nf)

theorem vxWaveJumpCondition (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) :
    ((vxStateJumpExprs UL UR).jump_f = (vxWaveSumExprs CL CR UL UR P).wave_sum_f) ∧
    ((vxStateJumpExprs UL UR).jump_Ex = (vxWaveSumExprs CL CR UL UR P).wave_sum_Ex) ∧
    ((vxStateJumpExprs UL UR).jump_Ey = (vxWaveSumExprs CL CR UL UR P).wave_sum_Ey) ∧
    ((vxStateJumpExprs UL UR).jump_Ez = (vxWaveSumExprs CL CR UL UR P).wave_sum_Ez) := by
  constructor
  . simp [vxStateJumpExprs, vxWaveSumExprs, vxWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [vxStateJumpExprs, vxWaveSumExprs, vxWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [vxStateJumpExprs, vxWaveSumExprs, vxWaveFamilyExprs] <;> (ring_nf)
  . simp [vxStateJumpExprs, vxWaveSumExprs, vxWaveFamilyExprs] <;> (ring_nf)

theorem vyWaveJumpCondition (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) :
    ((vyStateJumpExprs UL UR).jump_f = (vyWaveSumExprs CL CR UL UR P).wave_sum_f) ∧
    ((vyStateJumpExprs UL UR).jump_Ex = (vyWaveSumExprs CL CR UL UR P).wave_sum_Ex) ∧
    ((vyStateJumpExprs UL UR).jump_Ey = (vyWaveSumExprs CL CR UL UR P).wave_sum_Ey) ∧
    ((vyStateJumpExprs UL UR).jump_Ez = (vyWaveSumExprs CL CR UL UR P).wave_sum_Ez) := by
  constructor
  . simp [vyStateJumpExprs, vyWaveSumExprs, vyWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [vyStateJumpExprs, vyWaveSumExprs, vyWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [vyStateJumpExprs, vyWaveSumExprs, vyWaveFamilyExprs] <;> (ring_nf)
  . simp [vyStateJumpExprs, vyWaveSumExprs, vyWaveFamilyExprs] <;> (ring_nf)

theorem vzWaveJumpCondition (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) :
    ((vzStateJumpExprs UL UR).jump_f = (vzWaveSumExprs CL CR UL UR P).wave_sum_f) ∧
    ((vzStateJumpExprs UL UR).jump_Ex = (vzWaveSumExprs CL CR UL UR P).wave_sum_Ex) ∧
    ((vzStateJumpExprs UL UR).jump_Ey = (vzWaveSumExprs CL CR UL UR P).wave_sum_Ey) ∧
    ((vzStateJumpExprs UL UR).jump_Ez = (vzWaveSumExprs CL CR UL UR P).wave_sum_Ez) := by
  constructor
  . simp [vzStateJumpExprs, vzWaveSumExprs, vzWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [vzStateJumpExprs, vzWaveSumExprs, vzWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [vzStateJumpExprs, vzWaveSumExprs, vzWaveFamilyExprs] <;> (ring_nf)
  . simp [vzStateJumpExprs, vzWaveSumExprs, vzWaveFamilyExprs] <;> (ring_nf)

structure SpeedFamily where
  speed1 : Real
  speed2 : Real

structure Speeds6D where
  xSpeedFamily : SpeedFamily
  ySpeedFamily : SpeedFamily
  zSpeedFamily : SpeedFamily
  vxSpeedFamily : SpeedFamily
  vySpeedFamily : SpeedFamily
  vzSpeedFamily : SpeedFamily

noncomputable def xSpeedFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : SpeedFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let z_L := CL.z
  let z_R := CR.z
  let vx_L := CL.vx
  let vx_R := CR.vx
  let vy_L := CL.vy
  let vy_R := CR.vy
  let vz_L := CL.vz
  let vz_R := CR.vz
  let f_L := UL.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey_R := UR.Ey
  let Ez_L := UL.Ez
  let Ez_R := UR.Ez
  let q := P.q
  let m := P.m
  let expr1 := (max (abs vx_L) (abs vx_R))
  let expr2 := (max (abs vy_L) (abs vy_R))
  let expr3 := (max (abs vz_L) (abs vz_R))
  let expr4 := (max (abs ((q * Ex_L) / m)) (abs ((q * Ex_R) / m)))
  let expr5 := (max (abs ((q * Ey_L) / m)) (abs ((q * Ey_R) / m)))
  let expr6 := (max (abs ((q * Ez_L) / m)) (abs ((q * Ez_R) / m)))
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
  let z_L := CL.z
  let z_R := CR.z
  let vx_L := CL.vx
  let vx_R := CR.vx
  let vy_L := CL.vy
  let vy_R := CR.vy
  let vz_L := CL.vz
  let vz_R := CR.vz
  let f_L := UL.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey_R := UR.Ey
  let Ez_L := UL.Ez
  let Ez_R := UR.Ez
  let q := P.q
  let m := P.m
  let expr1 := (max (abs vx_L) (abs vx_R))
  let expr2 := (max (abs vy_L) (abs vy_R))
  let expr3 := (max (abs vz_L) (abs vz_R))
  let expr4 := (max (abs ((q * Ex_L) / m)) (abs ((q * Ex_R) / m)))
  let expr5 := (max (abs ((q * Ey_L) / m)) (abs ((q * Ey_R) / m)))
  let expr6 := (max (abs ((q * Ez_L) / m)) (abs ((q * Ez_R) / m)))
  {
    speed1 := (-(expr2))
    speed2 := expr2
  }

noncomputable def zSpeedFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : SpeedFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let z_L := CL.z
  let z_R := CR.z
  let vx_L := CL.vx
  let vx_R := CR.vx
  let vy_L := CL.vy
  let vy_R := CR.vy
  let vz_L := CL.vz
  let vz_R := CR.vz
  let f_L := UL.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey_R := UR.Ey
  let Ez_L := UL.Ez
  let Ez_R := UR.Ez
  let q := P.q
  let m := P.m
  let expr1 := (max (abs vx_L) (abs vx_R))
  let expr2 := (max (abs vy_L) (abs vy_R))
  let expr3 := (max (abs vz_L) (abs vz_R))
  let expr4 := (max (abs ((q * Ex_L) / m)) (abs ((q * Ex_R) / m)))
  let expr5 := (max (abs ((q * Ey_L) / m)) (abs ((q * Ey_R) / m)))
  let expr6 := (max (abs ((q * Ez_L) / m)) (abs ((q * Ez_R) / m)))
  {
    speed1 := (-(expr3))
    speed2 := expr3
  }

noncomputable def vxSpeedFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : SpeedFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let z_L := CL.z
  let z_R := CR.z
  let vx_L := CL.vx
  let vx_R := CR.vx
  let vy_L := CL.vy
  let vy_R := CR.vy
  let vz_L := CL.vz
  let vz_R := CR.vz
  let f_L := UL.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey_R := UR.Ey
  let Ez_L := UL.Ez
  let Ez_R := UR.Ez
  let q := P.q
  let m := P.m
  let expr1 := (max (abs vx_L) (abs vx_R))
  let expr2 := (max (abs vy_L) (abs vy_R))
  let expr3 := (max (abs vz_L) (abs vz_R))
  let expr4 := (max (abs ((q * Ex_L) / m)) (abs ((q * Ex_R) / m)))
  let expr5 := (max (abs ((q * Ey_L) / m)) (abs ((q * Ey_R) / m)))
  let expr6 := (max (abs ((q * Ez_L) / m)) (abs ((q * Ez_R) / m)))
  {
    speed1 := (-(expr4))
    speed2 := expr4
  }

noncomputable def vySpeedFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : SpeedFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let z_L := CL.z
  let z_R := CR.z
  let vx_L := CL.vx
  let vx_R := CR.vx
  let vy_L := CL.vy
  let vy_R := CR.vy
  let vz_L := CL.vz
  let vz_R := CR.vz
  let f_L := UL.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey_R := UR.Ey
  let Ez_L := UL.Ez
  let Ez_R := UR.Ez
  let q := P.q
  let m := P.m
  let expr1 := (max (abs vx_L) (abs vx_R))
  let expr2 := (max (abs vy_L) (abs vy_R))
  let expr3 := (max (abs vz_L) (abs vz_R))
  let expr4 := (max (abs ((q * Ex_L) / m)) (abs ((q * Ex_R) / m)))
  let expr5 := (max (abs ((q * Ey_L) / m)) (abs ((q * Ey_R) / m)))
  let expr6 := (max (abs ((q * Ez_L) / m)) (abs ((q * Ez_R) / m)))
  {
    speed1 := (-(expr5))
    speed2 := expr5
  }

noncomputable def vzSpeedFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : SpeedFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let z_L := CL.z
  let z_R := CR.z
  let vx_L := CL.vx
  let vx_R := CR.vx
  let vy_L := CL.vy
  let vy_R := CR.vy
  let vz_L := CL.vz
  let vz_R := CR.vz
  let f_L := UL.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey_R := UR.Ey
  let Ez_L := UL.Ez
  let Ez_R := UR.Ez
  let q := P.q
  let m := P.m
  let expr1 := (max (abs vx_L) (abs vx_R))
  let expr2 := (max (abs vy_L) (abs vy_R))
  let expr3 := (max (abs vz_L) (abs vz_R))
  let expr4 := (max (abs ((q * Ex_L) / m)) (abs ((q * Ex_R) / m)))
  let expr5 := (max (abs ((q * Ey_L) / m)) (abs ((q * Ey_R) / m)))
  let expr6 := (max (abs ((q * Ez_L) / m)) (abs ((q * Ez_R) / m)))
  {
    speed1 := (-(expr6))
    speed2 := expr6
  }

noncomputable def speeds (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Speeds6D :=
  {
    xSpeedFamily := xSpeedFamilyExprs CL CR UL UR P
    ySpeedFamily := ySpeedFamilyExprs CL CR UL UR P
    zSpeedFamily := zSpeedFamilyExprs CL CR UL UR P
    vxSpeedFamily := vxSpeedFamilyExprs CL CR UL UR P
    vySpeedFamily := vySpeedFamilyExprs CL CR UL UR P
    vzSpeedFamily := vzSpeedFamilyExprs CL CR UL UR P
  }

structure Fluctuation where
  fluctuation_f : Real
  fluctuation_Ex : Real
  fluctuation_Ey : Real
  fluctuation_Ez : Real

structure Fluctuations6D where
  xFluctuation : Fluctuation
  yFluctuation : Fluctuation
  zFluctuation : Fluctuation
  vxFluctuation : Fluctuation
  vyFluctuation : Fluctuation
  vzFluctuation : Fluctuation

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

    fluctuation_Ez := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Ez * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Ez * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0))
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

    fluctuation_Ez := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_Ez * (min (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_Ez * (min (ySpeedFamilyExprs CL CR UL UR P).speed2 0))
  }

noncomputable def zLeftFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_f := 
      ((zWaveFamilyExprs CL CR UL UR P).wave1.wave_f * (min (zSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((zWaveFamilyExprs CL CR UL UR P).wave2.wave_f * (min (zSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Ex := 
      ((zWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex * (min (zSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((zWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex * (min (zSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Ey := 
      ((zWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey * (min (zSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((zWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey * (min (zSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Ez := 
      ((zWaveFamilyExprs CL CR UL UR P).wave1.wave_Ez * (min (zSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((zWaveFamilyExprs CL CR UL UR P).wave2.wave_Ez * (min (zSpeedFamilyExprs CL CR UL UR P).speed2 0))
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

    fluctuation_Ez := 
      ((vxWaveFamilyExprs CL CR UL UR P).wave1.wave_Ez * (min (vxSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((vxWaveFamilyExprs CL CR UL UR P).wave2.wave_Ez * (min (vxSpeedFamilyExprs CL CR UL UR P).speed2 0))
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

    fluctuation_Ez := 
      ((vyWaveFamilyExprs CL CR UL UR P).wave1.wave_Ez * (min (vySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((vyWaveFamilyExprs CL CR UL UR P).wave2.wave_Ez * (min (vySpeedFamilyExprs CL CR UL UR P).speed2 0))
  }

noncomputable def vzLeftFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_f := 
      ((vzWaveFamilyExprs CL CR UL UR P).wave1.wave_f * (min (vzSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((vzWaveFamilyExprs CL CR UL UR P).wave2.wave_f * (min (vzSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Ex := 
      ((vzWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex * (min (vzSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((vzWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex * (min (vzSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Ey := 
      ((vzWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey * (min (vzSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((vzWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey * (min (vzSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Ez := 
      ((vzWaveFamilyExprs CL CR UL UR P).wave1.wave_Ez * (min (vzSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((vzWaveFamilyExprs CL CR UL UR P).wave2.wave_Ez * (min (vzSpeedFamilyExprs CL CR UL UR P).speed2 0))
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

    fluctuation_Ez := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Ez * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Ez * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0))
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

    fluctuation_Ez := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_Ez * (max (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_Ez * (max (ySpeedFamilyExprs CL CR UL UR P).speed2 0))
  }

noncomputable def zRightFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_f := 
      ((zWaveFamilyExprs CL CR UL UR P).wave1.wave_f * (max (zSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((zWaveFamilyExprs CL CR UL UR P).wave2.wave_f * (max (zSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Ex := 
      ((zWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex * (max (zSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((zWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex * (max (zSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Ey := 
      ((zWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey * (max (zSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((zWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey * (max (zSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Ez := 
      ((zWaveFamilyExprs CL CR UL UR P).wave1.wave_Ez * (max (zSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((zWaveFamilyExprs CL CR UL UR P).wave2.wave_Ez * (max (zSpeedFamilyExprs CL CR UL UR P).speed2 0))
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

    fluctuation_Ez := 
      ((vxWaveFamilyExprs CL CR UL UR P).wave1.wave_Ez * (max (vxSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((vxWaveFamilyExprs CL CR UL UR P).wave2.wave_Ez * (max (vxSpeedFamilyExprs CL CR UL UR P).speed2 0))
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

    fluctuation_Ez := 
      ((vyWaveFamilyExprs CL CR UL UR P).wave1.wave_Ez * (max (vySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((vyWaveFamilyExprs CL CR UL UR P).wave2.wave_Ez * (max (vySpeedFamilyExprs CL CR UL UR P).speed2 0))
  }

noncomputable def vzRightFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_f := 
      ((vzWaveFamilyExprs CL CR UL UR P).wave1.wave_f * (max (vzSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((vzWaveFamilyExprs CL CR UL UR P).wave2.wave_f * (max (vzSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Ex := 
      ((vzWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex * (max (vzSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((vzWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex * (max (vzSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Ey := 
      ((vzWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey * (max (vzSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((vzWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey * (max (vzSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Ez := 
      ((vzWaveFamilyExprs CL CR UL UR P).wave1.wave_Ez * (max (vzSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((vzWaveFamilyExprs CL CR UL UR P).wave2.wave_Ez * (max (vzSpeedFamilyExprs CL CR UL UR P).speed2 0))
  }

noncomputable def leftFluctuations (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuations6D :=
  {
    xFluctuation := xLeftFluctuationExprs CL CR UL UR P
    yFluctuation := yLeftFluctuationExprs CL CR UL UR P
    zFluctuation := zLeftFluctuationExprs CL CR UL UR P
    vxFluctuation := vxLeftFluctuationExprs CL CR UL UR P
    vyFluctuation := vyLeftFluctuationExprs CL CR UL UR P
    vzFluctuation := vzLeftFluctuationExprs CL CR UL UR P
  }

noncomputable def rightFluctuations (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuations6D :=
  {
    xFluctuation := xRightFluctuationExprs CL CR UL UR P
    yFluctuation := yRightFluctuationExprs CL CR UL UR P
    zFluctuation := zRightFluctuationExprs CL CR UL UR P
    vxFluctuation := vxRightFluctuationExprs CL CR UL UR P
    vyFluctuation := vyRightFluctuationExprs CL CR UL UR P
    vzFluctuation := vzRightFluctuationExprs CL CR UL UR P
  }

theorem xLeftFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((xLeftFluctuationExprs C C U U P).fluctuation_f) = 0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_Ex) = 0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_Ey) = 0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_Ez) = 0 := by
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp

theorem yLeftFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((yLeftFluctuationExprs C C U U P).fluctuation_f) = 0 ∧
    ((yLeftFluctuationExprs C C U U P).fluctuation_Ex) = 0 ∧
    ((yLeftFluctuationExprs C C U U P).fluctuation_Ey) = 0 ∧
    ((yLeftFluctuationExprs C C U U P).fluctuation_Ez) = 0 := by
  constructor
  . simp [yLeftFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  . simp [yLeftFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp

theorem zLeftFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((zLeftFluctuationExprs C C U U P).fluctuation_f) = 0 ∧
    ((zLeftFluctuationExprs C C U U P).fluctuation_Ex) = 0 ∧
    ((zLeftFluctuationExprs C C U U P).fluctuation_Ey) = 0 ∧
    ((zLeftFluctuationExprs C C U U P).fluctuation_Ez) = 0 := by
  constructor
  . simp [zLeftFluctuationExprs, zWaveFamilyExprs, zSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zLeftFluctuationExprs, zWaveFamilyExprs, zSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zLeftFluctuationExprs, zWaveFamilyExprs, zSpeedFamilyExprs] <;> ring_nf <;> field_simp
  . simp [zLeftFluctuationExprs, zWaveFamilyExprs, zSpeedFamilyExprs] <;> ring_nf <;> field_simp

theorem vxLeftFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((vxLeftFluctuationExprs C C U U P).fluctuation_f) = 0 ∧
    ((vxLeftFluctuationExprs C C U U P).fluctuation_Ex) = 0 ∧
    ((vxLeftFluctuationExprs C C U U P).fluctuation_Ey) = 0 ∧
    ((vxLeftFluctuationExprs C C U U P).fluctuation_Ez) = 0 := by
  constructor
  . simp [vxLeftFluctuationExprs, vxWaveFamilyExprs, vxSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [vxLeftFluctuationExprs, vxWaveFamilyExprs, vxSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [vxLeftFluctuationExprs, vxWaveFamilyExprs, vxSpeedFamilyExprs] <;> ring_nf <;> field_simp
  . simp [vxLeftFluctuationExprs, vxWaveFamilyExprs, vxSpeedFamilyExprs] <;> ring_nf <;> field_simp

theorem vyLeftFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((vyLeftFluctuationExprs C C U U P).fluctuation_f) = 0 ∧
    ((vyLeftFluctuationExprs C C U U P).fluctuation_Ex) = 0 ∧
    ((vyLeftFluctuationExprs C C U U P).fluctuation_Ey) = 0 ∧
    ((vyLeftFluctuationExprs C C U U P).fluctuation_Ez) = 0 := by
  constructor
  . simp [vyLeftFluctuationExprs, vyWaveFamilyExprs, vySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [vyLeftFluctuationExprs, vyWaveFamilyExprs, vySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [vyLeftFluctuationExprs, vyWaveFamilyExprs, vySpeedFamilyExprs] <;> ring_nf <;> field_simp
  . simp [vyLeftFluctuationExprs, vyWaveFamilyExprs, vySpeedFamilyExprs] <;> ring_nf <;> field_simp

theorem vzLeftFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((vzLeftFluctuationExprs C C U U P).fluctuation_f) = 0 ∧
    ((vzLeftFluctuationExprs C C U U P).fluctuation_Ex) = 0 ∧
    ((vzLeftFluctuationExprs C C U U P).fluctuation_Ey) = 0 ∧
    ((vzLeftFluctuationExprs C C U U P).fluctuation_Ez) = 0 := by
  constructor
  . simp [vzLeftFluctuationExprs, vzWaveFamilyExprs, vzSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [vzLeftFluctuationExprs, vzWaveFamilyExprs, vzSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [vzLeftFluctuationExprs, vzWaveFamilyExprs, vzSpeedFamilyExprs] <;> ring_nf <;> field_simp
  . simp [vzLeftFluctuationExprs, vzWaveFamilyExprs, vzSpeedFamilyExprs] <;> ring_nf <;> field_simp

theorem xRightFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((xRightFluctuationExprs C C U U P).fluctuation_f) = 0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_Ex) = 0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_Ey) = 0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_Ez) = 0 := by
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp

theorem yRightFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((yRightFluctuationExprs C C U U P).fluctuation_f) = 0 ∧
    ((yRightFluctuationExprs C C U U P).fluctuation_Ex) = 0 ∧
    ((yRightFluctuationExprs C C U U P).fluctuation_Ey) = 0 ∧
    ((yRightFluctuationExprs C C U U P).fluctuation_Ez) = 0 := by
  constructor
  . simp [yRightFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  . simp [yRightFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp

theorem zRightFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((zRightFluctuationExprs C C U U P).fluctuation_f) = 0 ∧
    ((zRightFluctuationExprs C C U U P).fluctuation_Ex) = 0 ∧
    ((zRightFluctuationExprs C C U U P).fluctuation_Ey) = 0 ∧
    ((zRightFluctuationExprs C C U U P).fluctuation_Ez) = 0 := by
  constructor
  . simp [zRightFluctuationExprs, zWaveFamilyExprs, zSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zRightFluctuationExprs, zWaveFamilyExprs, zSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zRightFluctuationExprs, zWaveFamilyExprs, zSpeedFamilyExprs] <;> ring_nf <;> field_simp
  . simp [zRightFluctuationExprs, zWaveFamilyExprs, zSpeedFamilyExprs] <;> ring_nf <;> field_simp

theorem vxRightFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((vxRightFluctuationExprs C C U U P).fluctuation_f) = 0 ∧
    ((vxRightFluctuationExprs C C U U P).fluctuation_Ex) = 0 ∧
    ((vxRightFluctuationExprs C C U U P).fluctuation_Ey) = 0 ∧
    ((vxRightFluctuationExprs C C U U P).fluctuation_Ez) = 0 := by
  constructor
  . simp [vxRightFluctuationExprs, vxWaveFamilyExprs, vxSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [vxRightFluctuationExprs, vxWaveFamilyExprs, vxSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [vxRightFluctuationExprs, vxWaveFamilyExprs, vxSpeedFamilyExprs] <;> ring_nf <;> field_simp
  . simp [vxRightFluctuationExprs, vxWaveFamilyExprs, vxSpeedFamilyExprs] <;> ring_nf <;> field_simp

theorem vyRightFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((vyRightFluctuationExprs C C U U P).fluctuation_f) = 0 ∧
    ((vyRightFluctuationExprs C C U U P).fluctuation_Ex) = 0 ∧
    ((vyRightFluctuationExprs C C U U P).fluctuation_Ey) = 0 ∧
    ((vyRightFluctuationExprs C C U U P).fluctuation_Ez) = 0 := by
  constructor
  . simp [vyRightFluctuationExprs, vyWaveFamilyExprs, vySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [vyRightFluctuationExprs, vyWaveFamilyExprs, vySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [vyRightFluctuationExprs, vyWaveFamilyExprs, vySpeedFamilyExprs] <;> ring_nf <;> field_simp
  . simp [vyRightFluctuationExprs, vyWaveFamilyExprs, vySpeedFamilyExprs] <;> ring_nf <;> field_simp

theorem vzRightFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((vzRightFluctuationExprs C C U U P).fluctuation_f) = 0 ∧
    ((vzRightFluctuationExprs C C U U P).fluctuation_Ex) = 0 ∧
    ((vzRightFluctuationExprs C C U U P).fluctuation_Ey) = 0 ∧
    ((vzRightFluctuationExprs C C U U P).fluctuation_Ez) = 0 := by
  constructor
  . simp [vzRightFluctuationExprs, vzWaveFamilyExprs, vzSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [vzRightFluctuationExprs, vzWaveFamilyExprs, vzSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [vzRightFluctuationExprs, vzWaveFamilyExprs, vzSpeedFamilyExprs] <;> ring_nf <;> field_simp
  . simp [vzRightFluctuationExprs, vzWaveFamilyExprs, vzSpeedFamilyExprs] <;> ring_nf <;> field_simp

structure FluxJump where
  flux_jump_f : Real
  flux_jump_Ex : Real
  flux_jump_Ey : Real
  flux_jump_Ez : Real

structure FluxJumps6D where
  xFluxJump : FluxJump
  yFluxJump : FluxJump
  zFluxJump : FluxJump
  vxFluxJump : FluxJump
  vyFluxJump : FluxJump
  vzFluxJump : FluxJump

noncomputable def xFluxJumpExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluxJump :=
  {
    flux_jump_f := (xFluxExprs CR P UR).flux_f - (xFluxExprs CL P UL).flux_f
    flux_jump_Ex := (xFluxExprs CR P UR).flux_Ex - (xFluxExprs CL P UL).flux_Ex
    flux_jump_Ey := (xFluxExprs CR P UR).flux_Ey - (xFluxExprs CL P UL).flux_Ey
    flux_jump_Ez := (xFluxExprs CR P UR).flux_Ez - (xFluxExprs CL P UL).flux_Ez
  }

noncomputable def yFluxJumpExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluxJump :=
  {
    flux_jump_f := (yFluxExprs CR P UR).flux_f - (yFluxExprs CL P UL).flux_f
    flux_jump_Ex := (yFluxExprs CR P UR).flux_Ex - (yFluxExprs CL P UL).flux_Ex
    flux_jump_Ey := (yFluxExprs CR P UR).flux_Ey - (yFluxExprs CL P UL).flux_Ey
    flux_jump_Ez := (yFluxExprs CR P UR).flux_Ez - (yFluxExprs CL P UL).flux_Ez
  }

noncomputable def zFluxJumpExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluxJump :=
  {
    flux_jump_f := (zFluxExprs CR P UR).flux_f - (zFluxExprs CL P UL).flux_f
    flux_jump_Ex := (zFluxExprs CR P UR).flux_Ex - (zFluxExprs CL P UL).flux_Ex
    flux_jump_Ey := (zFluxExprs CR P UR).flux_Ey - (zFluxExprs CL P UL).flux_Ey
    flux_jump_Ez := (zFluxExprs CR P UR).flux_Ez - (zFluxExprs CL P UL).flux_Ez
  }

noncomputable def vxFluxJumpExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluxJump :=
  {
    flux_jump_f := (vxFluxExprs CR P UR).flux_f - (vxFluxExprs CL P UL).flux_f
    flux_jump_Ex := (vxFluxExprs CR P UR).flux_Ex - (vxFluxExprs CL P UL).flux_Ex
    flux_jump_Ey := (vxFluxExprs CR P UR).flux_Ey - (vxFluxExprs CL P UL).flux_Ey
    flux_jump_Ez := (vxFluxExprs CR P UR).flux_Ez - (vxFluxExprs CL P UL).flux_Ez
  }

noncomputable def vyFluxJumpExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluxJump :=
  {
    flux_jump_f := (vyFluxExprs CR P UR).flux_f - (vyFluxExprs CL P UL).flux_f
    flux_jump_Ex := (vyFluxExprs CR P UR).flux_Ex - (vyFluxExprs CL P UL).flux_Ex
    flux_jump_Ey := (vyFluxExprs CR P UR).flux_Ey - (vyFluxExprs CL P UL).flux_Ey
    flux_jump_Ez := (vyFluxExprs CR P UR).flux_Ez - (vyFluxExprs CL P UL).flux_Ez
  }

noncomputable def vzFluxJumpExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluxJump :=
  {
    flux_jump_f := (vzFluxExprs CR P UR).flux_f - (vzFluxExprs CL P UL).flux_f
    flux_jump_Ex := (vzFluxExprs CR P UR).flux_Ex - (vzFluxExprs CL P UL).flux_Ex
    flux_jump_Ey := (vzFluxExprs CR P UR).flux_Ey - (vzFluxExprs CL P UL).flux_Ey
    flux_jump_Ez := (vzFluxExprs CR P UR).flux_Ez - (vzFluxExprs CL P UL).flux_Ez
  }

noncomputable def fluxJumps (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters): FluxJumps6D :=
  {
    xFluxJump := xFluxJumpExprs CL CR UL UR P
    yFluxJump := yFluxJumpExprs CL CR UL UR P
    zFluxJump := zFluxJumpExprs CL CR UL UR P
    vxFluxJump := vxFluxJumpExprs CL CR UL UR P
    vyFluxJump := vyFluxJumpExprs CL CR UL UR P
    vzFluxJump := vzFluxJumpExprs CL CR UL UR P
  }

structure FluctuationSum where
  fluctuation_sum_f : Real
  fluctuation_sum_Ex : Real
  fluctuation_sum_Ey : Real
  fluctuation_sum_Ez : Real

structure FluctuationSums6D where
  xFluctuationSum : FluctuationSum
  yFluctuationSum : FluctuationSum
  zFluctuationSum : FluctuationSum
  vxFluctuationSum : FluctuationSum
  vyFluctuationSum : FluctuationSum
  vzFluctuationSum : FluctuationSum

noncomputable def xFluctuationSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluctuationSum :=
  {
    fluctuation_sum_f := (xLeftFluctuationExprs CL CR UL UR P).fluctuation_f + (xRightFluctuationExprs CL CR UL UR P).fluctuation_f
    fluctuation_sum_Ex := (xLeftFluctuationExprs CL CR UL UR P).fluctuation_Ex + (xRightFluctuationExprs CL CR UL UR P).fluctuation_Ex
    fluctuation_sum_Ey := (xLeftFluctuationExprs CL CR UL UR P).fluctuation_Ey + (xRightFluctuationExprs CL CR UL UR P).fluctuation_Ey
    fluctuation_sum_Ez := (xLeftFluctuationExprs CL CR UL UR P).fluctuation_Ez + (xRightFluctuationExprs CL CR UL UR P).fluctuation_Ez
  }

noncomputable def yFluctuationSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluctuationSum :=
  {
    fluctuation_sum_f := (yLeftFluctuationExprs CL CR UL UR P).fluctuation_f + (yRightFluctuationExprs CL CR UL UR P).fluctuation_f
    fluctuation_sum_Ex := (yLeftFluctuationExprs CL CR UL UR P).fluctuation_Ex + (yRightFluctuationExprs CL CR UL UR P).fluctuation_Ex
    fluctuation_sum_Ey := (yLeftFluctuationExprs CL CR UL UR P).fluctuation_Ey + (yRightFluctuationExprs CL CR UL UR P).fluctuation_Ey
    fluctuation_sum_Ez := (yLeftFluctuationExprs CL CR UL UR P).fluctuation_Ez + (yRightFluctuationExprs CL CR UL UR P).fluctuation_Ez
  }

noncomputable def zFluctuationSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluctuationSum :=
  {
    fluctuation_sum_f := (zLeftFluctuationExprs CL CR UL UR P).fluctuation_f + (zRightFluctuationExprs CL CR UL UR P).fluctuation_f
    fluctuation_sum_Ex := (zLeftFluctuationExprs CL CR UL UR P).fluctuation_Ex + (zRightFluctuationExprs CL CR UL UR P).fluctuation_Ex
    fluctuation_sum_Ey := (zLeftFluctuationExprs CL CR UL UR P).fluctuation_Ey + (zRightFluctuationExprs CL CR UL UR P).fluctuation_Ey
    fluctuation_sum_Ez := (zLeftFluctuationExprs CL CR UL UR P).fluctuation_Ez + (zRightFluctuationExprs CL CR UL UR P).fluctuation_Ez
  }

noncomputable def vxFluctuationSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluctuationSum :=
  {
    fluctuation_sum_f := (vxLeftFluctuationExprs CL CR UL UR P).fluctuation_f + (vxRightFluctuationExprs CL CR UL UR P).fluctuation_f
    fluctuation_sum_Ex := (vxLeftFluctuationExprs CL CR UL UR P).fluctuation_Ex + (vxRightFluctuationExprs CL CR UL UR P).fluctuation_Ex
    fluctuation_sum_Ey := (vxLeftFluctuationExprs CL CR UL UR P).fluctuation_Ey + (vxRightFluctuationExprs CL CR UL UR P).fluctuation_Ey
    fluctuation_sum_Ez := (vxLeftFluctuationExprs CL CR UL UR P).fluctuation_Ez + (vxRightFluctuationExprs CL CR UL UR P).fluctuation_Ez
  }

noncomputable def vyFluctuationSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluctuationSum :=
  {
    fluctuation_sum_f := (vyLeftFluctuationExprs CL CR UL UR P).fluctuation_f + (vyRightFluctuationExprs CL CR UL UR P).fluctuation_f
    fluctuation_sum_Ex := (vyLeftFluctuationExprs CL CR UL UR P).fluctuation_Ex + (vyRightFluctuationExprs CL CR UL UR P).fluctuation_Ex
    fluctuation_sum_Ey := (vyLeftFluctuationExprs CL CR UL UR P).fluctuation_Ey + (vyRightFluctuationExprs CL CR UL UR P).fluctuation_Ey
    fluctuation_sum_Ez := (vyLeftFluctuationExprs CL CR UL UR P).fluctuation_Ez + (vyRightFluctuationExprs CL CR UL UR P).fluctuation_Ez
  }

noncomputable def vzFluctuationSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluctuationSum :=
  {
    fluctuation_sum_f := (vzLeftFluctuationExprs CL CR UL UR P).fluctuation_f + (vzRightFluctuationExprs CL CR UL UR P).fluctuation_f
    fluctuation_sum_Ex := (vzLeftFluctuationExprs CL CR UL UR P).fluctuation_Ex + (vzRightFluctuationExprs CL CR UL UR P).fluctuation_Ex
    fluctuation_sum_Ey := (vzLeftFluctuationExprs CL CR UL UR P).fluctuation_Ey + (vzRightFluctuationExprs CL CR UL UR P).fluctuation_Ey
    fluctuation_sum_Ez := (vzLeftFluctuationExprs CL CR UL UR P).fluctuation_Ez + (vzRightFluctuationExprs CL CR UL UR P).fluctuation_Ez
  }

noncomputable def fluctuationSums (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluctuationSums6D :=
  {
    xFluctuationSum := xFluctuationSumExprs CL CR UL UR P
    yFluctuationSum := yFluctuationSumExprs CL CR UL UR P
    zFluctuationSum := zFluctuationSumExprs CL CR UL UR P
    vxFluctuationSum := vxFluctuationSumExprs CL CR UL UR P
    vyFluctuationSum := vyFluctuationSumExprs CL CR UL UR P
    vzFluctuationSum := vzFluctuationSumExprs CL CR UL UR P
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
      let z_L := CL.z
      let z_R := CR.z
      let vx_L := CL.vx
      let vx_R := CR.vx
      let vy_L := CL.vy
      let vy_R := CR.vy
      let vz_L := CL.vz
      let vz_R := CR.vz
      let f_L := UL.f
      let f_R := UR.f
      let Ex_L := UL.Ex
      let Ex_R := UR.Ex
      let Ey_L := UL.Ey
      let Ey_R := UR.Ey
      let Ez_L := UL.Ez
      let Ez_R := UR.Ez
      let q := P.q
      let m := P.m
      let expr1 := (max (abs vx_L) (abs vx_R))
      let expr2 := (max (abs vy_L) (abs vy_R))
      let expr3 := (max (abs vz_L) (abs vz_R))
      let expr4 := (max (abs ((q * Ex_L) / m)) (abs ((q * Ex_R) / m)))
      let expr5 := (max (abs ((q * Ey_L) / m)) (abs ((q * Ey_R) / m)))
      let expr6 := (max (abs ((q * Ez_L) / m)) (abs ((q * Ez_R) / m)))
      (expr1 - (-(expr1)) ≠ 0))) :    ((xFluxJumpExprs CL CR UL UR P).flux_jump_f = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_f) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_Ex = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ex) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_Ey = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ey) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_Ez = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ez) := by 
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
    constructor
    . calc (xFluxJumpExprs CL CR UL UR P).flux_jump_Ey
        = (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey * sL + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey * sR :=
              two_wave_flux_jump sL sR (xStateJumpExprs UL UR).jump_Ey _ _ _ gap
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ey :=
                  (fluctuationSum _ _).symm
    . calc (xFluxJumpExprs CL CR UL UR P).flux_jump_Ez
        = (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Ez * sL + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Ez * sR :=
              two_wave_flux_jump sL sR (xStateJumpExprs UL UR).jump_Ez _ _ _ gap
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ez :=
                  (fluctuationSum _ _).symm

theorem yFluxConservative (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) (SpeedGapNondegenerate : (
      let x_L := CL.x
      let x_R := CR.x
      let y_L := CL.y
      let y_R := CR.y
      let z_L := CL.z
      let z_R := CR.z
      let vx_L := CL.vx
      let vx_R := CR.vx
      let vy_L := CL.vy
      let vy_R := CR.vy
      let vz_L := CL.vz
      let vz_R := CR.vz
      let f_L := UL.f
      let f_R := UR.f
      let Ex_L := UL.Ex
      let Ex_R := UR.Ex
      let Ey_L := UL.Ey
      let Ey_R := UR.Ey
      let Ez_L := UL.Ez
      let Ez_R := UR.Ez
      let q := P.q
      let m := P.m
      let expr1 := (max (abs vx_L) (abs vx_R))
      let expr2 := (max (abs vy_L) (abs vy_R))
      let expr3 := (max (abs vz_L) (abs vz_R))
      let expr4 := (max (abs ((q * Ex_L) / m)) (abs ((q * Ex_R) / m)))
      let expr5 := (max (abs ((q * Ey_L) / m)) (abs ((q * Ey_R) / m)))
      let expr6 := (max (abs ((q * Ez_L) / m)) (abs ((q * Ez_R) / m)))
      (expr2 - (-(expr2)) ≠ 0))) :    ((yFluxJumpExprs CL CR UL UR P).flux_jump_f = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_f) ∧
    ((yFluxJumpExprs CL CR UL UR P).flux_jump_Ex = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ex) ∧
    ((yFluxJumpExprs CL CR UL UR P).flux_jump_Ey = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ey) ∧
    ((yFluxJumpExprs CL CR UL UR P).flux_jump_Ez = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ez) := by 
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
    constructor
    . calc (yFluxJumpExprs CL CR UL UR P).flux_jump_Ey
        = (yWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey * sL + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey * sR :=
              two_wave_flux_jump sL sR (yStateJumpExprs UL UR).jump_Ey _ _ _ gap
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ey :=
                  (fluctuationSum _ _).symm
    . calc (yFluxJumpExprs CL CR UL UR P).flux_jump_Ez
        = (yWaveFamilyExprs CL CR UL UR P).wave1.wave_Ez * sL + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_Ez * sR :=
              two_wave_flux_jump sL sR (yStateJumpExprs UL UR).jump_Ez _ _ _ gap
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ez :=
                  (fluctuationSum _ _).symm

theorem zFluxConservative (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) (SpeedGapNondegenerate : (
      let x_L := CL.x
      let x_R := CR.x
      let y_L := CL.y
      let y_R := CR.y
      let z_L := CL.z
      let z_R := CR.z
      let vx_L := CL.vx
      let vx_R := CR.vx
      let vy_L := CL.vy
      let vy_R := CR.vy
      let vz_L := CL.vz
      let vz_R := CR.vz
      let f_L := UL.f
      let f_R := UR.f
      let Ex_L := UL.Ex
      let Ex_R := UR.Ex
      let Ey_L := UL.Ey
      let Ey_R := UR.Ey
      let Ez_L := UL.Ez
      let Ez_R := UR.Ez
      let q := P.q
      let m := P.m
      let expr1 := (max (abs vx_L) (abs vx_R))
      let expr2 := (max (abs vy_L) (abs vy_R))
      let expr3 := (max (abs vz_L) (abs vz_R))
      let expr4 := (max (abs ((q * Ex_L) / m)) (abs ((q * Ex_R) / m)))
      let expr5 := (max (abs ((q * Ey_L) / m)) (abs ((q * Ey_R) / m)))
      let expr6 := (max (abs ((q * Ez_L) / m)) (abs ((q * Ez_R) / m)))
      (expr3 - (-(expr3)) ≠ 0))) :    ((zFluxJumpExprs CL CR UL UR P).flux_jump_f = (zFluctuationSumExprs CL CR UL UR P).fluctuation_sum_f) ∧
    ((zFluxJumpExprs CL CR UL UR P).flux_jump_Ex = (zFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ex) ∧
    ((zFluxJumpExprs CL CR UL UR P).flux_jump_Ey = (zFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ey) ∧
    ((zFluxJumpExprs CL CR UL UR P).flux_jump_Ez = (zFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ez) := by 
    set sL := (zSpeedFamilyExprs CL CR UL UR P).speed1 with hsL
    set sR := (zSpeedFamilyExprs CL CR UL UR P).speed2 with hsR
    have gap : sR - sL ≠ 0 := by simpa only [hsL, hsR, zSpeedFamilyExprs]
      using SpeedGapNondegenerate
    have fluctuationSum : ∀ w1 w2 : ℝ,
      w1 * min sL 0 + w2 * min sR 0 + (w1 * max sL 0 + w2 * max sR 0)
      = w1 * sL + w2 * sR := by
      intro w1 w2
      linear_combination w1 * min_add_max sL 0 + w2 * min_add_max sR 0
    constructor
    . calc (zFluxJumpExprs CL CR UL UR P).flux_jump_f
        = (zWaveFamilyExprs CL CR UL UR P).wave1.wave_f * sL + (zWaveFamilyExprs CL CR UL UR P).wave2.wave_f * sR :=
              two_wave_flux_jump sL sR (zStateJumpExprs UL UR).jump_f _ _ _ gap
                (by simp only [hsL, hsR, zWaveFamilyExprs, zSpeedFamilyExprs, zStateJumpExprs,
                      zFluxJumpExprs, zFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, zWaveFamilyExprs, zSpeedFamilyExprs, zStateJumpExprs,
                      zFluxJumpExprs, zFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (zFluctuationSumExprs CL CR UL UR P).fluctuation_sum_f :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (zFluxJumpExprs CL CR UL UR P).flux_jump_Ex
        = (zWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex * sL + (zWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex * sR :=
              two_wave_flux_jump sL sR (zStateJumpExprs UL UR).jump_Ex _ _ _ gap
                (by simp only [hsL, hsR, zWaveFamilyExprs, zSpeedFamilyExprs, zStateJumpExprs,
                      zFluxJumpExprs, zFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, zWaveFamilyExprs, zSpeedFamilyExprs, zStateJumpExprs,
                      zFluxJumpExprs, zFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (zFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ex :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (zFluxJumpExprs CL CR UL UR P).flux_jump_Ey
        = (zWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey * sL + (zWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey * sR :=
              two_wave_flux_jump sL sR (zStateJumpExprs UL UR).jump_Ey _ _ _ gap
                (by simp only [hsL, hsR, zWaveFamilyExprs, zSpeedFamilyExprs, zStateJumpExprs,
                      zFluxJumpExprs, zFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, zWaveFamilyExprs, zSpeedFamilyExprs, zStateJumpExprs,
                      zFluxJumpExprs, zFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (zFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ey :=
                  (fluctuationSum _ _).symm
    . calc (zFluxJumpExprs CL CR UL UR P).flux_jump_Ez
        = (zWaveFamilyExprs CL CR UL UR P).wave1.wave_Ez * sL + (zWaveFamilyExprs CL CR UL UR P).wave2.wave_Ez * sR :=
              two_wave_flux_jump sL sR (zStateJumpExprs UL UR).jump_Ez _ _ _ gap
                (by simp only [hsL, hsR, zWaveFamilyExprs, zSpeedFamilyExprs, zStateJumpExprs,
                      zFluxJumpExprs, zFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, zWaveFamilyExprs, zSpeedFamilyExprs, zStateJumpExprs,
                      zFluxJumpExprs, zFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (zFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ez :=
                  (fluctuationSum _ _).symm

theorem vxFluxConservative (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) (SpeedGapNondegenerate : (
      let x_L := CL.x
      let x_R := CR.x
      let y_L := CL.y
      let y_R := CR.y
      let z_L := CL.z
      let z_R := CR.z
      let vx_L := CL.vx
      let vx_R := CR.vx
      let vy_L := CL.vy
      let vy_R := CR.vy
      let vz_L := CL.vz
      let vz_R := CR.vz
      let f_L := UL.f
      let f_R := UR.f
      let Ex_L := UL.Ex
      let Ex_R := UR.Ex
      let Ey_L := UL.Ey
      let Ey_R := UR.Ey
      let Ez_L := UL.Ez
      let Ez_R := UR.Ez
      let q := P.q
      let m := P.m
      let expr1 := (max (abs vx_L) (abs vx_R))
      let expr2 := (max (abs vy_L) (abs vy_R))
      let expr3 := (max (abs vz_L) (abs vz_R))
      let expr4 := (max (abs ((q * Ex_L) / m)) (abs ((q * Ex_R) / m)))
      let expr5 := (max (abs ((q * Ey_L) / m)) (abs ((q * Ey_R) / m)))
      let expr6 := (max (abs ((q * Ez_L) / m)) (abs ((q * Ez_R) / m)))
      (expr4 - (-(expr4)) ≠ 0))) :    ((vxFluxJumpExprs CL CR UL UR P).flux_jump_f = (vxFluctuationSumExprs CL CR UL UR P).fluctuation_sum_f) ∧
    ((vxFluxJumpExprs CL CR UL UR P).flux_jump_Ex = (vxFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ex) ∧
    ((vxFluxJumpExprs CL CR UL UR P).flux_jump_Ey = (vxFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ey) ∧
    ((vxFluxJumpExprs CL CR UL UR P).flux_jump_Ez = (vxFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ez) := by 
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
    constructor
    . calc (vxFluxJumpExprs CL CR UL UR P).flux_jump_Ey
        = (vxWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey * sL + (vxWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey * sR :=
              two_wave_flux_jump sL sR (vxStateJumpExprs UL UR).jump_Ey _ _ _ gap
                (by simp only [hsL, hsR, vxWaveFamilyExprs, vxSpeedFamilyExprs, vxStateJumpExprs,
                      vxFluxJumpExprs, vxFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, vxWaveFamilyExprs, vxSpeedFamilyExprs, vxStateJumpExprs,
                      vxFluxJumpExprs, vxFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (vxFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ey :=
                  (fluctuationSum _ _).symm
    . calc (vxFluxJumpExprs CL CR UL UR P).flux_jump_Ez
        = (vxWaveFamilyExprs CL CR UL UR P).wave1.wave_Ez * sL + (vxWaveFamilyExprs CL CR UL UR P).wave2.wave_Ez * sR :=
              two_wave_flux_jump sL sR (vxStateJumpExprs UL UR).jump_Ez _ _ _ gap
                (by simp only [hsL, hsR, vxWaveFamilyExprs, vxSpeedFamilyExprs, vxStateJumpExprs,
                      vxFluxJumpExprs, vxFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, vxWaveFamilyExprs, vxSpeedFamilyExprs, vxStateJumpExprs,
                      vxFluxJumpExprs, vxFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (vxFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ez :=
                  (fluctuationSum _ _).symm

theorem vyFluxConservative (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) (SpeedGapNondegenerate : (
      let x_L := CL.x
      let x_R := CR.x
      let y_L := CL.y
      let y_R := CR.y
      let z_L := CL.z
      let z_R := CR.z
      let vx_L := CL.vx
      let vx_R := CR.vx
      let vy_L := CL.vy
      let vy_R := CR.vy
      let vz_L := CL.vz
      let vz_R := CR.vz
      let f_L := UL.f
      let f_R := UR.f
      let Ex_L := UL.Ex
      let Ex_R := UR.Ex
      let Ey_L := UL.Ey
      let Ey_R := UR.Ey
      let Ez_L := UL.Ez
      let Ez_R := UR.Ez
      let q := P.q
      let m := P.m
      let expr1 := (max (abs vx_L) (abs vx_R))
      let expr2 := (max (abs vy_L) (abs vy_R))
      let expr3 := (max (abs vz_L) (abs vz_R))
      let expr4 := (max (abs ((q * Ex_L) / m)) (abs ((q * Ex_R) / m)))
      let expr5 := (max (abs ((q * Ey_L) / m)) (abs ((q * Ey_R) / m)))
      let expr6 := (max (abs ((q * Ez_L) / m)) (abs ((q * Ez_R) / m)))
      (expr5 - (-(expr5)) ≠ 0))) :    ((vyFluxJumpExprs CL CR UL UR P).flux_jump_f = (vyFluctuationSumExprs CL CR UL UR P).fluctuation_sum_f) ∧
    ((vyFluxJumpExprs CL CR UL UR P).flux_jump_Ex = (vyFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ex) ∧
    ((vyFluxJumpExprs CL CR UL UR P).flux_jump_Ey = (vyFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ey) ∧
    ((vyFluxJumpExprs CL CR UL UR P).flux_jump_Ez = (vyFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ez) := by 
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
    constructor
    . calc (vyFluxJumpExprs CL CR UL UR P).flux_jump_Ey
        = (vyWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey * sL + (vyWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey * sR :=
              two_wave_flux_jump sL sR (vyStateJumpExprs UL UR).jump_Ey _ _ _ gap
                (by simp only [hsL, hsR, vyWaveFamilyExprs, vySpeedFamilyExprs, vyStateJumpExprs,
                      vyFluxJumpExprs, vyFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, vyWaveFamilyExprs, vySpeedFamilyExprs, vyStateJumpExprs,
                      vyFluxJumpExprs, vyFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (vyFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ey :=
                  (fluctuationSum _ _).symm
    . calc (vyFluxJumpExprs CL CR UL UR P).flux_jump_Ez
        = (vyWaveFamilyExprs CL CR UL UR P).wave1.wave_Ez * sL + (vyWaveFamilyExprs CL CR UL UR P).wave2.wave_Ez * sR :=
              two_wave_flux_jump sL sR (vyStateJumpExprs UL UR).jump_Ez _ _ _ gap
                (by simp only [hsL, hsR, vyWaveFamilyExprs, vySpeedFamilyExprs, vyStateJumpExprs,
                      vyFluxJumpExprs, vyFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, vyWaveFamilyExprs, vySpeedFamilyExprs, vyStateJumpExprs,
                      vyFluxJumpExprs, vyFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (vyFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ez :=
                  (fluctuationSum _ _).symm

theorem vzFluxConservative (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) (SpeedGapNondegenerate : (
      let x_L := CL.x
      let x_R := CR.x
      let y_L := CL.y
      let y_R := CR.y
      let z_L := CL.z
      let z_R := CR.z
      let vx_L := CL.vx
      let vx_R := CR.vx
      let vy_L := CL.vy
      let vy_R := CR.vy
      let vz_L := CL.vz
      let vz_R := CR.vz
      let f_L := UL.f
      let f_R := UR.f
      let Ex_L := UL.Ex
      let Ex_R := UR.Ex
      let Ey_L := UL.Ey
      let Ey_R := UR.Ey
      let Ez_L := UL.Ez
      let Ez_R := UR.Ez
      let q := P.q
      let m := P.m
      let expr1 := (max (abs vx_L) (abs vx_R))
      let expr2 := (max (abs vy_L) (abs vy_R))
      let expr3 := (max (abs vz_L) (abs vz_R))
      let expr4 := (max (abs ((q * Ex_L) / m)) (abs ((q * Ex_R) / m)))
      let expr5 := (max (abs ((q * Ey_L) / m)) (abs ((q * Ey_R) / m)))
      let expr6 := (max (abs ((q * Ez_L) / m)) (abs ((q * Ez_R) / m)))
      (expr6 - (-(expr6)) ≠ 0))) :    ((vzFluxJumpExprs CL CR UL UR P).flux_jump_f = (vzFluctuationSumExprs CL CR UL UR P).fluctuation_sum_f) ∧
    ((vzFluxJumpExprs CL CR UL UR P).flux_jump_Ex = (vzFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ex) ∧
    ((vzFluxJumpExprs CL CR UL UR P).flux_jump_Ey = (vzFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ey) ∧
    ((vzFluxJumpExprs CL CR UL UR P).flux_jump_Ez = (vzFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ez) := by 
    set sL := (vzSpeedFamilyExprs CL CR UL UR P).speed1 with hsL
    set sR := (vzSpeedFamilyExprs CL CR UL UR P).speed2 with hsR
    have gap : sR - sL ≠ 0 := by simpa only [hsL, hsR, vzSpeedFamilyExprs]
      using SpeedGapNondegenerate
    have fluctuationSum : ∀ w1 w2 : ℝ,
      w1 * min sL 0 + w2 * min sR 0 + (w1 * max sL 0 + w2 * max sR 0)
      = w1 * sL + w2 * sR := by
      intro w1 w2
      linear_combination w1 * min_add_max sL 0 + w2 * min_add_max sR 0
    constructor
    . calc (vzFluxJumpExprs CL CR UL UR P).flux_jump_f
        = (vzWaveFamilyExprs CL CR UL UR P).wave1.wave_f * sL + (vzWaveFamilyExprs CL CR UL UR P).wave2.wave_f * sR :=
              two_wave_flux_jump sL sR (vzStateJumpExprs UL UR).jump_f _ _ _ gap
                (by simp only [hsL, hsR, vzWaveFamilyExprs, vzSpeedFamilyExprs, vzStateJumpExprs,
                      vzFluxJumpExprs, vzFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, vzWaveFamilyExprs, vzSpeedFamilyExprs, vzStateJumpExprs,
                      vzFluxJumpExprs, vzFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (vzFluctuationSumExprs CL CR UL UR P).fluctuation_sum_f :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (vzFluxJumpExprs CL CR UL UR P).flux_jump_Ex
        = (vzWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex * sL + (vzWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex * sR :=
              two_wave_flux_jump sL sR (vzStateJumpExprs UL UR).jump_Ex _ _ _ gap
                (by simp only [hsL, hsR, vzWaveFamilyExprs, vzSpeedFamilyExprs, vzStateJumpExprs,
                      vzFluxJumpExprs, vzFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, vzWaveFamilyExprs, vzSpeedFamilyExprs, vzStateJumpExprs,
                      vzFluxJumpExprs, vzFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (vzFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ex :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (vzFluxJumpExprs CL CR UL UR P).flux_jump_Ey
        = (vzWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey * sL + (vzWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey * sR :=
              two_wave_flux_jump sL sR (vzStateJumpExprs UL UR).jump_Ey _ _ _ gap
                (by simp only [hsL, hsR, vzWaveFamilyExprs, vzSpeedFamilyExprs, vzStateJumpExprs,
                      vzFluxJumpExprs, vzFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, vzWaveFamilyExprs, vzSpeedFamilyExprs, vzStateJumpExprs,
                      vzFluxJumpExprs, vzFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (vzFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ey :=
                  (fluctuationSum _ _).symm
    . calc (vzFluxJumpExprs CL CR UL UR P).flux_jump_Ez
        = (vzWaveFamilyExprs CL CR UL UR P).wave1.wave_Ez * sL + (vzWaveFamilyExprs CL CR UL UR P).wave2.wave_Ez * sR :=
              two_wave_flux_jump sL sR (vzStateJumpExprs UL UR).jump_Ez _ _ _ gap
                (by simp only [hsL, hsR, vzWaveFamilyExprs, vzSpeedFamilyExprs, vzStateJumpExprs,
                      vzFluxJumpExprs, vzFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, vzWaveFamilyExprs, vzSpeedFamilyExprs, vzStateJumpExprs,
                      vzFluxJumpExprs, vzFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (vzFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ez :=
                  (fluctuationSum _ _).symm

end es_vlasov_3x3v_lax_friedrichs

namespace es_vlasov_3x3v_minmod

open es_vlasov_3x3v

structure Reconstruction where
  reconstruction_f : Real
  reconstruction_Ex : Real
  reconstruction_Ey : Real
  reconstruction_Ez : Real

structure Reconstruction6D where
  xReconstruction : Reconstruction
  yReconstruction : Reconstruction
  zReconstruction : Reconstruction
  vxReconstruction : Reconstruction
  vyReconstruction : Reconstruction
  vzReconstruction : Reconstruction

noncomputable def xLeftReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
  let y_L := CL.y
  let y := C.y
  let y_R := CR.y
  let z_L := CL.z
  let z := C.z
  let z_R := CR.z
  let vx_L := CL.vx
  let vx := C.vx
  let vx_R := CR.vx
  let vy_L := CL.vy
  let vy := C.vy
  let vy_R := CR.vy
  let vz_L := CL.vz
  let vz := C.vz
  let vz_R := CR.vz
  let f_L := UL.f
  let f := U.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex := U.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey := U.Ey
  let Ey_R := UR.Ey
  let Ez_L := UL.Ez
  let Ez := U.Ez
  let Ez_R := UR.Ez
  let q := P.q
  let m := P.m
  {
    reconstruction_f := (f - ((1 / 2 : Real) * ((max 0 (min (f - f_L) (f_R - f))) + (min 0 (max (f - f_L) (f_R - f))))))
    reconstruction_Ex := (Ex - ((1 / 2 : Real) * ((max 0 (min (Ex - Ex_L) (Ex_R - Ex))) + (min 0 (max (Ex - Ex_L) (Ex_R
      - Ex))))))
    reconstruction_Ey := (Ey - ((1 / 2 : Real) * ((max 0 (min (Ey - Ey_L) (Ey_R - Ey))) + (min 0 (max (Ey - Ey_L) (Ey_R
      - Ey))))))
    reconstruction_Ez := (Ez - ((1 / 2 : Real) * ((max 0 (min (Ez - Ez_L) (Ez_R - Ez))) + (min 0 (max (Ez - Ez_L) (Ez_R
      - Ez))))))
  }

noncomputable def yLeftReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
  let y_L := CL.y
  let y := C.y
  let y_R := CR.y
  let z_L := CL.z
  let z := C.z
  let z_R := CR.z
  let vx_L := CL.vx
  let vx := C.vx
  let vx_R := CR.vx
  let vy_L := CL.vy
  let vy := C.vy
  let vy_R := CR.vy
  let vz_L := CL.vz
  let vz := C.vz
  let vz_R := CR.vz
  let f_L := UL.f
  let f := U.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex := U.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey := U.Ey
  let Ey_R := UR.Ey
  let Ez_L := UL.Ez
  let Ez := U.Ez
  let Ez_R := UR.Ez
  let q := P.q
  let m := P.m
  {
    reconstruction_f := (f - ((1 / 2 : Real) * ((max 0 (min (f - f_L) (f_R - f))) + (min 0 (max (f - f_L) (f_R - f))))))
    reconstruction_Ex := (Ex - ((1 / 2 : Real) * ((max 0 (min (Ex - Ex_L) (Ex_R - Ex))) + (min 0 (max (Ex - Ex_L) (Ex_R
      - Ex))))))
    reconstruction_Ey := (Ey - ((1 / 2 : Real) * ((max 0 (min (Ey - Ey_L) (Ey_R - Ey))) + (min 0 (max (Ey - Ey_L) (Ey_R
      - Ey))))))
    reconstruction_Ez := (Ez - ((1 / 2 : Real) * ((max 0 (min (Ez - Ez_L) (Ez_R - Ez))) + (min 0 (max (Ez - Ez_L) (Ez_R
      - Ez))))))
  }

noncomputable def zLeftReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
  let y_L := CL.y
  let y := C.y
  let y_R := CR.y
  let z_L := CL.z
  let z := C.z
  let z_R := CR.z
  let vx_L := CL.vx
  let vx := C.vx
  let vx_R := CR.vx
  let vy_L := CL.vy
  let vy := C.vy
  let vy_R := CR.vy
  let vz_L := CL.vz
  let vz := C.vz
  let vz_R := CR.vz
  let f_L := UL.f
  let f := U.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex := U.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey := U.Ey
  let Ey_R := UR.Ey
  let Ez_L := UL.Ez
  let Ez := U.Ez
  let Ez_R := UR.Ez
  let q := P.q
  let m := P.m
  {
    reconstruction_f := (f - ((1 / 2 : Real) * ((max 0 (min (f - f_L) (f_R - f))) + (min 0 (max (f - f_L) (f_R - f))))))
    reconstruction_Ex := (Ex - ((1 / 2 : Real) * ((max 0 (min (Ex - Ex_L) (Ex_R - Ex))) + (min 0 (max (Ex - Ex_L) (Ex_R
      - Ex))))))
    reconstruction_Ey := (Ey - ((1 / 2 : Real) * ((max 0 (min (Ey - Ey_L) (Ey_R - Ey))) + (min 0 (max (Ey - Ey_L) (Ey_R
      - Ey))))))
    reconstruction_Ez := (Ez - ((1 / 2 : Real) * ((max 0 (min (Ez - Ez_L) (Ez_R - Ez))) + (min 0 (max (Ez - Ez_L) (Ez_R
      - Ez))))))
  }

noncomputable def vxLeftReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
  let y_L := CL.y
  let y := C.y
  let y_R := CR.y
  let z_L := CL.z
  let z := C.z
  let z_R := CR.z
  let vx_L := CL.vx
  let vx := C.vx
  let vx_R := CR.vx
  let vy_L := CL.vy
  let vy := C.vy
  let vy_R := CR.vy
  let vz_L := CL.vz
  let vz := C.vz
  let vz_R := CR.vz
  let f_L := UL.f
  let f := U.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex := U.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey := U.Ey
  let Ey_R := UR.Ey
  let Ez_L := UL.Ez
  let Ez := U.Ez
  let Ez_R := UR.Ez
  let q := P.q
  let m := P.m
  {
    reconstruction_f := (f - ((1 / 2 : Real) * ((max 0 (min (f - f_L) (f_R - f))) + (min 0 (max (f - f_L) (f_R - f))))))
    reconstruction_Ex := (Ex - ((1 / 2 : Real) * ((max 0 (min (Ex - Ex_L) (Ex_R - Ex))) + (min 0 (max (Ex - Ex_L) (Ex_R
      - Ex))))))
    reconstruction_Ey := (Ey - ((1 / 2 : Real) * ((max 0 (min (Ey - Ey_L) (Ey_R - Ey))) + (min 0 (max (Ey - Ey_L) (Ey_R
      - Ey))))))
    reconstruction_Ez := (Ez - ((1 / 2 : Real) * ((max 0 (min (Ez - Ez_L) (Ez_R - Ez))) + (min 0 (max (Ez - Ez_L) (Ez_R
      - Ez))))))
  }

noncomputable def vyLeftReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
  let y_L := CL.y
  let y := C.y
  let y_R := CR.y
  let z_L := CL.z
  let z := C.z
  let z_R := CR.z
  let vx_L := CL.vx
  let vx := C.vx
  let vx_R := CR.vx
  let vy_L := CL.vy
  let vy := C.vy
  let vy_R := CR.vy
  let vz_L := CL.vz
  let vz := C.vz
  let vz_R := CR.vz
  let f_L := UL.f
  let f := U.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex := U.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey := U.Ey
  let Ey_R := UR.Ey
  let Ez_L := UL.Ez
  let Ez := U.Ez
  let Ez_R := UR.Ez
  let q := P.q
  let m := P.m
  {
    reconstruction_f := (f - ((1 / 2 : Real) * ((max 0 (min (f - f_L) (f_R - f))) + (min 0 (max (f - f_L) (f_R - f))))))
    reconstruction_Ex := (Ex - ((1 / 2 : Real) * ((max 0 (min (Ex - Ex_L) (Ex_R - Ex))) + (min 0 (max (Ex - Ex_L) (Ex_R
      - Ex))))))
    reconstruction_Ey := (Ey - ((1 / 2 : Real) * ((max 0 (min (Ey - Ey_L) (Ey_R - Ey))) + (min 0 (max (Ey - Ey_L) (Ey_R
      - Ey))))))
    reconstruction_Ez := (Ez - ((1 / 2 : Real) * ((max 0 (min (Ez - Ez_L) (Ez_R - Ez))) + (min 0 (max (Ez - Ez_L) (Ez_R
      - Ez))))))
  }

noncomputable def vzLeftReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
  let y_L := CL.y
  let y := C.y
  let y_R := CR.y
  let z_L := CL.z
  let z := C.z
  let z_R := CR.z
  let vx_L := CL.vx
  let vx := C.vx
  let vx_R := CR.vx
  let vy_L := CL.vy
  let vy := C.vy
  let vy_R := CR.vy
  let vz_L := CL.vz
  let vz := C.vz
  let vz_R := CR.vz
  let f_L := UL.f
  let f := U.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex := U.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey := U.Ey
  let Ey_R := UR.Ey
  let Ez_L := UL.Ez
  let Ez := U.Ez
  let Ez_R := UR.Ez
  let q := P.q
  let m := P.m
  {
    reconstruction_f := (f - ((1 / 2 : Real) * ((max 0 (min (f - f_L) (f_R - f))) + (min 0 (max (f - f_L) (f_R - f))))))
    reconstruction_Ex := (Ex - ((1 / 2 : Real) * ((max 0 (min (Ex - Ex_L) (Ex_R - Ex))) + (min 0 (max (Ex - Ex_L) (Ex_R
      - Ex))))))
    reconstruction_Ey := (Ey - ((1 / 2 : Real) * ((max 0 (min (Ey - Ey_L) (Ey_R - Ey))) + (min 0 (max (Ey - Ey_L) (Ey_R
      - Ey))))))
    reconstruction_Ez := (Ez - ((1 / 2 : Real) * ((max 0 (min (Ez - Ez_L) (Ez_R - Ez))) + (min 0 (max (Ez - Ez_L) (Ez_R
      - Ez))))))
  }

noncomputable def xRightReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
  let y_L := CL.y
  let y := C.y
  let y_R := CR.y
  let z_L := CL.z
  let z := C.z
  let z_R := CR.z
  let vx_L := CL.vx
  let vx := C.vx
  let vx_R := CR.vx
  let vy_L := CL.vy
  let vy := C.vy
  let vy_R := CR.vy
  let vz_L := CL.vz
  let vz := C.vz
  let vz_R := CR.vz
  let f_L := UL.f
  let f := U.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex := U.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey := U.Ey
  let Ey_R := UR.Ey
  let Ez_L := UL.Ez
  let Ez := U.Ez
  let Ez_R := UR.Ez
  let q := P.q
  let m := P.m
  {
    reconstruction_f := (f + ((1 / 2 : Real) * ((max 0 (min (f - f_L) (f_R - f))) + (min 0 (max (f - f_L) (f_R - f))))))
    reconstruction_Ex := (Ex + ((1 / 2 : Real) * ((max 0 (min (Ex - Ex_L) (Ex_R - Ex))) + (min 0 (max (Ex - Ex_L) (Ex_R
      - Ex))))))
    reconstruction_Ey := (Ey + ((1 / 2 : Real) * ((max 0 (min (Ey - Ey_L) (Ey_R - Ey))) + (min 0 (max (Ey - Ey_L) (Ey_R
      - Ey))))))
    reconstruction_Ez := (Ez + ((1 / 2 : Real) * ((max 0 (min (Ez - Ez_L) (Ez_R - Ez))) + (min 0 (max (Ez - Ez_L) (Ez_R
      - Ez))))))
  }

noncomputable def yRightReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
  let y_L := CL.y
  let y := C.y
  let y_R := CR.y
  let z_L := CL.z
  let z := C.z
  let z_R := CR.z
  let vx_L := CL.vx
  let vx := C.vx
  let vx_R := CR.vx
  let vy_L := CL.vy
  let vy := C.vy
  let vy_R := CR.vy
  let vz_L := CL.vz
  let vz := C.vz
  let vz_R := CR.vz
  let f_L := UL.f
  let f := U.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex := U.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey := U.Ey
  let Ey_R := UR.Ey
  let Ez_L := UL.Ez
  let Ez := U.Ez
  let Ez_R := UR.Ez
  let q := P.q
  let m := P.m
  {
    reconstruction_f := (f + ((1 / 2 : Real) * ((max 0 (min (f - f_L) (f_R - f))) + (min 0 (max (f - f_L) (f_R - f))))))
    reconstruction_Ex := (Ex + ((1 / 2 : Real) * ((max 0 (min (Ex - Ex_L) (Ex_R - Ex))) + (min 0 (max (Ex - Ex_L) (Ex_R
      - Ex))))))
    reconstruction_Ey := (Ey + ((1 / 2 : Real) * ((max 0 (min (Ey - Ey_L) (Ey_R - Ey))) + (min 0 (max (Ey - Ey_L) (Ey_R
      - Ey))))))
    reconstruction_Ez := (Ez + ((1 / 2 : Real) * ((max 0 (min (Ez - Ez_L) (Ez_R - Ez))) + (min 0 (max (Ez - Ez_L) (Ez_R
      - Ez))))))
  }

noncomputable def zRightReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
  let y_L := CL.y
  let y := C.y
  let y_R := CR.y
  let z_L := CL.z
  let z := C.z
  let z_R := CR.z
  let vx_L := CL.vx
  let vx := C.vx
  let vx_R := CR.vx
  let vy_L := CL.vy
  let vy := C.vy
  let vy_R := CR.vy
  let vz_L := CL.vz
  let vz := C.vz
  let vz_R := CR.vz
  let f_L := UL.f
  let f := U.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex := U.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey := U.Ey
  let Ey_R := UR.Ey
  let Ez_L := UL.Ez
  let Ez := U.Ez
  let Ez_R := UR.Ez
  let q := P.q
  let m := P.m
  {
    reconstruction_f := (f + ((1 / 2 : Real) * ((max 0 (min (f - f_L) (f_R - f))) + (min 0 (max (f - f_L) (f_R - f))))))
    reconstruction_Ex := (Ex + ((1 / 2 : Real) * ((max 0 (min (Ex - Ex_L) (Ex_R - Ex))) + (min 0 (max (Ex - Ex_L) (Ex_R
      - Ex))))))
    reconstruction_Ey := (Ey + ((1 / 2 : Real) * ((max 0 (min (Ey - Ey_L) (Ey_R - Ey))) + (min 0 (max (Ey - Ey_L) (Ey_R
      - Ey))))))
    reconstruction_Ez := (Ez + ((1 / 2 : Real) * ((max 0 (min (Ez - Ez_L) (Ez_R - Ez))) + (min 0 (max (Ez - Ez_L) (Ez_R
      - Ez))))))
  }

noncomputable def vxRightReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
  let y_L := CL.y
  let y := C.y
  let y_R := CR.y
  let z_L := CL.z
  let z := C.z
  let z_R := CR.z
  let vx_L := CL.vx
  let vx := C.vx
  let vx_R := CR.vx
  let vy_L := CL.vy
  let vy := C.vy
  let vy_R := CR.vy
  let vz_L := CL.vz
  let vz := C.vz
  let vz_R := CR.vz
  let f_L := UL.f
  let f := U.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex := U.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey := U.Ey
  let Ey_R := UR.Ey
  let Ez_L := UL.Ez
  let Ez := U.Ez
  let Ez_R := UR.Ez
  let q := P.q
  let m := P.m
  {
    reconstruction_f := (f + ((1 / 2 : Real) * ((max 0 (min (f - f_L) (f_R - f))) + (min 0 (max (f - f_L) (f_R - f))))))
    reconstruction_Ex := (Ex + ((1 / 2 : Real) * ((max 0 (min (Ex - Ex_L) (Ex_R - Ex))) + (min 0 (max (Ex - Ex_L) (Ex_R
      - Ex))))))
    reconstruction_Ey := (Ey + ((1 / 2 : Real) * ((max 0 (min (Ey - Ey_L) (Ey_R - Ey))) + (min 0 (max (Ey - Ey_L) (Ey_R
      - Ey))))))
    reconstruction_Ez := (Ez + ((1 / 2 : Real) * ((max 0 (min (Ez - Ez_L) (Ez_R - Ez))) + (min 0 (max (Ez - Ez_L) (Ez_R
      - Ez))))))
  }

noncomputable def vyRightReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
  let y_L := CL.y
  let y := C.y
  let y_R := CR.y
  let z_L := CL.z
  let z := C.z
  let z_R := CR.z
  let vx_L := CL.vx
  let vx := C.vx
  let vx_R := CR.vx
  let vy_L := CL.vy
  let vy := C.vy
  let vy_R := CR.vy
  let vz_L := CL.vz
  let vz := C.vz
  let vz_R := CR.vz
  let f_L := UL.f
  let f := U.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex := U.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey := U.Ey
  let Ey_R := UR.Ey
  let Ez_L := UL.Ez
  let Ez := U.Ez
  let Ez_R := UR.Ez
  let q := P.q
  let m := P.m
  {
    reconstruction_f := (f + ((1 / 2 : Real) * ((max 0 (min (f - f_L) (f_R - f))) + (min 0 (max (f - f_L) (f_R - f))))))
    reconstruction_Ex := (Ex + ((1 / 2 : Real) * ((max 0 (min (Ex - Ex_L) (Ex_R - Ex))) + (min 0 (max (Ex - Ex_L) (Ex_R
      - Ex))))))
    reconstruction_Ey := (Ey + ((1 / 2 : Real) * ((max 0 (min (Ey - Ey_L) (Ey_R - Ey))) + (min 0 (max (Ey - Ey_L) (Ey_R
      - Ey))))))
    reconstruction_Ez := (Ez + ((1 / 2 : Real) * ((max 0 (min (Ez - Ez_L) (Ez_R - Ez))) + (min 0 (max (Ez - Ez_L) (Ez_R
      - Ez))))))
  }

noncomputable def vzRightReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
  let y_L := CL.y
  let y := C.y
  let y_R := CR.y
  let z_L := CL.z
  let z := C.z
  let z_R := CR.z
  let vx_L := CL.vx
  let vx := C.vx
  let vx_R := CR.vx
  let vy_L := CL.vy
  let vy := C.vy
  let vy_R := CR.vy
  let vz_L := CL.vz
  let vz := C.vz
  let vz_R := CR.vz
  let f_L := UL.f
  let f := U.f
  let f_R := UR.f
  let Ex_L := UL.Ex
  let Ex := U.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey := U.Ey
  let Ey_R := UR.Ey
  let Ez_L := UL.Ez
  let Ez := U.Ez
  let Ez_R := UR.Ez
  let q := P.q
  let m := P.m
  {
    reconstruction_f := (f + ((1 / 2 : Real) * ((max 0 (min (f - f_L) (f_R - f))) + (min 0 (max (f - f_L) (f_R - f))))))
    reconstruction_Ex := (Ex + ((1 / 2 : Real) * ((max 0 (min (Ex - Ex_L) (Ex_R - Ex))) + (min 0 (max (Ex - Ex_L) (Ex_R
      - Ex))))))
    reconstruction_Ey := (Ey + ((1 / 2 : Real) * ((max 0 (min (Ey - Ey_L) (Ey_R - Ey))) + (min 0 (max (Ey - Ey_L) (Ey_R
      - Ey))))))
    reconstruction_Ez := (Ez + ((1 / 2 : Real) * ((max 0 (min (Ez - Ez_L) (Ez_R - Ez))) + (min 0 (max (Ez - Ez_L) (Ez_R
      - Ez))))))
  }

noncomputable def leftReconstruction (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction6D :=
  {
    xReconstruction := xLeftReconstructionExprs CL C CR UL U UR P
    yReconstruction := yLeftReconstructionExprs CL C CR UL U UR P
    zReconstruction := zLeftReconstructionExprs CL C CR UL U UR P
    vxReconstruction := vxLeftReconstructionExprs CL C CR UL U UR P
    vyReconstruction := vyLeftReconstructionExprs CL C CR UL U UR P
    vzReconstruction := vzLeftReconstructionExprs CL C CR UL U UR P
  }

noncomputable def rightReconstruction (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction6D :=
  {
    xReconstruction := xRightReconstructionExprs CL C CR UL U UR P
    yReconstruction := yRightReconstructionExprs CL C CR UL U UR P
    zReconstruction := zRightReconstructionExprs CL C CR UL U UR P
    vxReconstruction := vxRightReconstructionExprs CL C CR UL U UR P
    vyReconstruction := vyRightReconstructionExprs CL C CR UL U UR P
    vzReconstruction := vzRightReconstructionExprs CL C CR UL U UR P
  }

theorem xLeftReconstructionConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((xLeftReconstructionExprs C C C U U U P).reconstruction_f) = U.f ∧
    ((xLeftReconstructionExprs C C C U U U P).reconstruction_Ex) = U.Ex ∧
    ((xLeftReconstructionExprs C C C U U U P).reconstruction_Ey) = U.Ey ∧
    ((xLeftReconstructionExprs C C C U U U P).reconstruction_Ez) = U.Ez := by
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp

theorem yLeftReconstructionConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((yLeftReconstructionExprs C C C U U U P).reconstruction_f) = U.f ∧
    ((yLeftReconstructionExprs C C C U U U P).reconstruction_Ex) = U.Ex ∧
    ((yLeftReconstructionExprs C C C U U U P).reconstruction_Ey) = U.Ey ∧
    ((yLeftReconstructionExprs C C C U U U P).reconstruction_Ez) = U.Ez := by
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp

theorem zLeftReconstructionConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((zLeftReconstructionExprs C C C U U U P).reconstruction_f) = U.f ∧
    ((zLeftReconstructionExprs C C C U U U P).reconstruction_Ex) = U.Ex ∧
    ((zLeftReconstructionExprs C C C U U U P).reconstruction_Ey) = U.Ey ∧
    ((zLeftReconstructionExprs C C C U U U P).reconstruction_Ez) = U.Ez := by
  constructor
  . simp [zLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zLeftReconstructionExprs] <;> ring_nf <;> simp
  . simp [zLeftReconstructionExprs] <;> ring_nf <;> simp

theorem vxLeftReconstructionConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((vxLeftReconstructionExprs C C C U U U P).reconstruction_f) = U.f ∧
    ((vxLeftReconstructionExprs C C C U U U P).reconstruction_Ex) = U.Ex ∧
    ((vxLeftReconstructionExprs C C C U U U P).reconstruction_Ey) = U.Ey ∧
    ((vxLeftReconstructionExprs C C C U U U P).reconstruction_Ez) = U.Ez := by
  constructor
  . simp [vxLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [vxLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [vxLeftReconstructionExprs] <;> ring_nf <;> simp
  . simp [vxLeftReconstructionExprs] <;> ring_nf <;> simp

theorem vyLeftReconstructionConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((vyLeftReconstructionExprs C C C U U U P).reconstruction_f) = U.f ∧
    ((vyLeftReconstructionExprs C C C U U U P).reconstruction_Ex) = U.Ex ∧
    ((vyLeftReconstructionExprs C C C U U U P).reconstruction_Ey) = U.Ey ∧
    ((vyLeftReconstructionExprs C C C U U U P).reconstruction_Ez) = U.Ez := by
  constructor
  . simp [vyLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [vyLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [vyLeftReconstructionExprs] <;> ring_nf <;> simp
  . simp [vyLeftReconstructionExprs] <;> ring_nf <;> simp

theorem vzLeftReconstructionConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((vzLeftReconstructionExprs C C C U U U P).reconstruction_f) = U.f ∧
    ((vzLeftReconstructionExprs C C C U U U P).reconstruction_Ex) = U.Ex ∧
    ((vzLeftReconstructionExprs C C C U U U P).reconstruction_Ey) = U.Ey ∧
    ((vzLeftReconstructionExprs C C C U U U P).reconstruction_Ez) = U.Ez := by
  constructor
  . simp [vzLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [vzLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [vzLeftReconstructionExprs] <;> ring_nf <;> simp
  . simp [vzLeftReconstructionExprs] <;> ring_nf <;> simp

theorem xRightReconstructionConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((xRightReconstructionExprs C C C U U U P).reconstruction_f) = U.f ∧
    ((xRightReconstructionExprs C C C U U U P).reconstruction_Ex) = U.Ex ∧
    ((xRightReconstructionExprs C C C U U U P).reconstruction_Ey) = U.Ey ∧
    ((xRightReconstructionExprs C C C U U U P).reconstruction_Ez) = U.Ez := by
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp

theorem yRightReconstructionConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((yRightReconstructionExprs C C C U U U P).reconstruction_f) = U.f ∧
    ((yRightReconstructionExprs C C C U U U P).reconstruction_Ex) = U.Ex ∧
    ((yRightReconstructionExprs C C C U U U P).reconstruction_Ey) = U.Ey ∧
    ((yRightReconstructionExprs C C C U U U P).reconstruction_Ez) = U.Ez := by
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp

theorem zRightReconstructionConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((zRightReconstructionExprs C C C U U U P).reconstruction_f) = U.f ∧
    ((zRightReconstructionExprs C C C U U U P).reconstruction_Ex) = U.Ex ∧
    ((zRightReconstructionExprs C C C U U U P).reconstruction_Ey) = U.Ey ∧
    ((zRightReconstructionExprs C C C U U U P).reconstruction_Ez) = U.Ez := by
  constructor
  . simp [zRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zRightReconstructionExprs] <;> ring_nf <;> simp
  . simp [zRightReconstructionExprs] <;> ring_nf <;> simp

theorem vxRightReconstructionConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((vxRightReconstructionExprs C C C U U U P).reconstruction_f) = U.f ∧
    ((vxRightReconstructionExprs C C C U U U P).reconstruction_Ex) = U.Ex ∧
    ((vxRightReconstructionExprs C C C U U U P).reconstruction_Ey) = U.Ey ∧
    ((vxRightReconstructionExprs C C C U U U P).reconstruction_Ez) = U.Ez := by
  constructor
  . simp [vxRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [vxRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [vxRightReconstructionExprs] <;> ring_nf <;> simp
  . simp [vxRightReconstructionExprs] <;> ring_nf <;> simp

theorem vyRightReconstructionConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((vyRightReconstructionExprs C C C U U U P).reconstruction_f) = U.f ∧
    ((vyRightReconstructionExprs C C C U U U P).reconstruction_Ex) = U.Ex ∧
    ((vyRightReconstructionExprs C C C U U U P).reconstruction_Ey) = U.Ey ∧
    ((vyRightReconstructionExprs C C C U U U P).reconstruction_Ez) = U.Ez := by
  constructor
  . simp [vyRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [vyRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [vyRightReconstructionExprs] <;> ring_nf <;> simp
  . simp [vyRightReconstructionExprs] <;> ring_nf <;> simp

theorem vzRightReconstructionConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((vzRightReconstructionExprs C C C U U U P).reconstruction_f) = U.f ∧
    ((vzRightReconstructionExprs C C C U U U P).reconstruction_Ex) = U.Ex ∧
    ((vzRightReconstructionExprs C C C U U U P).reconstruction_Ey) = U.Ey ∧
    ((vzRightReconstructionExprs C C C U U U P).reconstruction_Ez) = U.Ez := by
  constructor
  . simp [vzRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [vzRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [vzRightReconstructionExprs] <;> ring_nf <;> simp
  . simp [vzRightReconstructionExprs] <;> ring_nf <;> simp

theorem xLeftReconstructionLinearityPreservation (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (U : State) (P : Parameters) (D : Real) :
    let UL : State :=
      {
        f := U.f - D
        Ex := U.Ex - D
        Ey := U.Ey - D
        Ez := U.Ez - D
      }
    let UR : State :=
      {
        f := U.f + D
        Ex := U.Ex + D
        Ey := U.Ey + D
        Ez := U.Ez + D
      }
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_f) = U.f - ((1 / 2 : Real) * D) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = U.Ex - ((1 / 2 : Real) * D) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ey) = U.Ey - ((1 / 2 : Real) * D) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ez) = U.Ez - ((1 / 2 : Real) * D) := by
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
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
        Ez := U.Ez - D
      }
    let UR : State :=
      {
        f := U.f + D
        Ex := U.Ex + D
        Ey := U.Ey + D
        Ez := U.Ez + D
      }
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_f) = U.f - ((1 / 2 : Real) * D) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = U.Ex - ((1 / 2 : Real) * D) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ey) = U.Ey - ((1 / 2 : Real) * D) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ez) = U.Ez - ((1 / 2 : Real) * D) := by
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp

theorem zLeftReconstructionLinearityPreservation (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (U : State) (P : Parameters) (D : Real) :
    let UL : State :=
      {
        f := U.f - D
        Ex := U.Ex - D
        Ey := U.Ey - D
        Ez := U.Ez - D
      }
    let UR : State :=
      {
        f := U.f + D
        Ex := U.Ex + D
        Ey := U.Ey + D
        Ez := U.Ez + D
      }
    ((zLeftReconstructionExprs CL C CR UL U UR P).reconstruction_f) = U.f - ((1 / 2 : Real) * D) ∧
    ((zLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = U.Ex - ((1 / 2 : Real) * D) ∧
    ((zLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ey) = U.Ey - ((1 / 2 : Real) * D) ∧
    ((zLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ez) = U.Ez - ((1 / 2 : Real) * D) := by
  constructor
  . simp [zLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zLeftReconstructionExprs] <;> ring_nf <;> simp
  . simp [zLeftReconstructionExprs] <;> ring_nf <;> simp

theorem vxLeftReconstructionLinearityPreservation (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (U : State) (P : Parameters) (D : Real) :
    let UL : State :=
      {
        f := U.f - D
        Ex := U.Ex - D
        Ey := U.Ey - D
        Ez := U.Ez - D
      }
    let UR : State :=
      {
        f := U.f + D
        Ex := U.Ex + D
        Ey := U.Ey + D
        Ez := U.Ez + D
      }
    ((vxLeftReconstructionExprs CL C CR UL U UR P).reconstruction_f) = U.f - ((1 / 2 : Real) * D) ∧
    ((vxLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = U.Ex - ((1 / 2 : Real) * D) ∧
    ((vxLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ey) = U.Ey - ((1 / 2 : Real) * D) ∧
    ((vxLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ez) = U.Ez - ((1 / 2 : Real) * D) := by
  constructor
  . simp [vxLeftReconstructionExprs] <;> ring_nf <;> simp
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
        Ez := U.Ez - D
      }
    let UR : State :=
      {
        f := U.f + D
        Ex := U.Ex + D
        Ey := U.Ey + D
        Ez := U.Ez + D
      }
    ((vyLeftReconstructionExprs CL C CR UL U UR P).reconstruction_f) = U.f - ((1 / 2 : Real) * D) ∧
    ((vyLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = U.Ex - ((1 / 2 : Real) * D) ∧
    ((vyLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ey) = U.Ey - ((1 / 2 : Real) * D) ∧
    ((vyLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ez) = U.Ez - ((1 / 2 : Real) * D) := by
  constructor
  . simp [vyLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [vyLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [vyLeftReconstructionExprs] <;> ring_nf <;> simp
  . simp [vyLeftReconstructionExprs] <;> ring_nf <;> simp

theorem vzLeftReconstructionLinearityPreservation (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (U : State) (P : Parameters) (D : Real) :
    let UL : State :=
      {
        f := U.f - D
        Ex := U.Ex - D
        Ey := U.Ey - D
        Ez := U.Ez - D
      }
    let UR : State :=
      {
        f := U.f + D
        Ex := U.Ex + D
        Ey := U.Ey + D
        Ez := U.Ez + D
      }
    ((vzLeftReconstructionExprs CL C CR UL U UR P).reconstruction_f) = U.f - ((1 / 2 : Real) * D) ∧
    ((vzLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = U.Ex - ((1 / 2 : Real) * D) ∧
    ((vzLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ey) = U.Ey - ((1 / 2 : Real) * D) ∧
    ((vzLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ez) = U.Ez - ((1 / 2 : Real) * D) := by
  constructor
  . simp [vzLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [vzLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [vzLeftReconstructionExprs] <;> ring_nf <;> simp
  . simp [vzLeftReconstructionExprs] <;> ring_nf <;> simp

theorem xRightReconstructionLinearityPreservation (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (U : State) (P : Parameters) (D : Real) :
    let UL : State :=
      {
        f := U.f - D
        Ex := U.Ex - D
        Ey := U.Ey - D
        Ez := U.Ez - D
      }
    let UR : State :=
      {
        f := U.f + D
        Ex := U.Ex + D
        Ey := U.Ey + D
        Ez := U.Ez + D
      }
    ((xRightReconstructionExprs CL C CR UL U UR P).reconstruction_f) = U.f + ((1 / 2 : Real) * D) ∧
    ((xRightReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = U.Ex + ((1 / 2 : Real) * D) ∧
    ((xRightReconstructionExprs CL C CR UL U UR P).reconstruction_Ey) = U.Ey + ((1 / 2 : Real) * D) ∧
    ((xRightReconstructionExprs CL C CR UL U UR P).reconstruction_Ez) = U.Ez + ((1 / 2 : Real) * D) := by
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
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
        Ez := U.Ez - D
      }
    let UR : State :=
      {
        f := U.f + D
        Ex := U.Ex + D
        Ey := U.Ey + D
        Ez := U.Ez + D
      }
    ((yRightReconstructionExprs CL C CR UL U UR P).reconstruction_f) = U.f + ((1 / 2 : Real) * D) ∧
    ((yRightReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = U.Ex + ((1 / 2 : Real) * D) ∧
    ((yRightReconstructionExprs CL C CR UL U UR P).reconstruction_Ey) = U.Ey + ((1 / 2 : Real) * D) ∧
    ((yRightReconstructionExprs CL C CR UL U UR P).reconstruction_Ez) = U.Ez + ((1 / 2 : Real) * D) := by
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp

theorem zRightReconstructionLinearityPreservation (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (U : State) (P : Parameters) (D : Real) :
    let UL : State :=
      {
        f := U.f - D
        Ex := U.Ex - D
        Ey := U.Ey - D
        Ez := U.Ez - D
      }
    let UR : State :=
      {
        f := U.f + D
        Ex := U.Ex + D
        Ey := U.Ey + D
        Ez := U.Ez + D
      }
    ((zRightReconstructionExprs CL C CR UL U UR P).reconstruction_f) = U.f + ((1 / 2 : Real) * D) ∧
    ((zRightReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = U.Ex + ((1 / 2 : Real) * D) ∧
    ((zRightReconstructionExprs CL C CR UL U UR P).reconstruction_Ey) = U.Ey + ((1 / 2 : Real) * D) ∧
    ((zRightReconstructionExprs CL C CR UL U UR P).reconstruction_Ez) = U.Ez + ((1 / 2 : Real) * D) := by
  constructor
  . simp [zRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zRightReconstructionExprs] <;> ring_nf <;> simp
  . simp [zRightReconstructionExprs] <;> ring_nf <;> simp

theorem vxRightReconstructionLinearityPreservation (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (U : State) (P : Parameters) (D : Real) :
    let UL : State :=
      {
        f := U.f - D
        Ex := U.Ex - D
        Ey := U.Ey - D
        Ez := U.Ez - D
      }
    let UR : State :=
      {
        f := U.f + D
        Ex := U.Ex + D
        Ey := U.Ey + D
        Ez := U.Ez + D
      }
    ((vxRightReconstructionExprs CL C CR UL U UR P).reconstruction_f) = U.f + ((1 / 2 : Real) * D) ∧
    ((vxRightReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = U.Ex + ((1 / 2 : Real) * D) ∧
    ((vxRightReconstructionExprs CL C CR UL U UR P).reconstruction_Ey) = U.Ey + ((1 / 2 : Real) * D) ∧
    ((vxRightReconstructionExprs CL C CR UL U UR P).reconstruction_Ez) = U.Ez + ((1 / 2 : Real) * D) := by
  constructor
  . simp [vxRightReconstructionExprs] <;> ring_nf <;> simp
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
        Ez := U.Ez - D
      }
    let UR : State :=
      {
        f := U.f + D
        Ex := U.Ex + D
        Ey := U.Ey + D
        Ez := U.Ez + D
      }
    ((vyRightReconstructionExprs CL C CR UL U UR P).reconstruction_f) = U.f + ((1 / 2 : Real) * D) ∧
    ((vyRightReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = U.Ex + ((1 / 2 : Real) * D) ∧
    ((vyRightReconstructionExprs CL C CR UL U UR P).reconstruction_Ey) = U.Ey + ((1 / 2 : Real) * D) ∧
    ((vyRightReconstructionExprs CL C CR UL U UR P).reconstruction_Ez) = U.Ez + ((1 / 2 : Real) * D) := by
  constructor
  . simp [vyRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [vyRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [vyRightReconstructionExprs] <;> ring_nf <;> simp
  . simp [vyRightReconstructionExprs] <;> ring_nf <;> simp

theorem vzRightReconstructionLinearityPreservation (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (U : State) (P : Parameters) (D : Real) :
    let UL : State :=
      {
        f := U.f - D
        Ex := U.Ex - D
        Ey := U.Ey - D
        Ez := U.Ez - D
      }
    let UR : State :=
      {
        f := U.f + D
        Ex := U.Ex + D
        Ey := U.Ey + D
        Ez := U.Ez + D
      }
    ((vzRightReconstructionExprs CL C CR UL U UR P).reconstruction_f) = U.f + ((1 / 2 : Real) * D) ∧
    ((vzRightReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = U.Ex + ((1 / 2 : Real) * D) ∧
    ((vzRightReconstructionExprs CL C CR UL U UR P).reconstruction_Ey) = U.Ey + ((1 / 2 : Real) * D) ∧
    ((vzRightReconstructionExprs CL C CR UL U UR P).reconstruction_Ez) = U.Ez + ((1 / 2 : Real) * D) := by
  constructor
  . simp [vzRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [vzRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [vzRightReconstructionExprs] <;> ring_nf <;> simp
  . simp [vzRightReconstructionExprs] <;> ring_nf <;> simp

theorem xReconstructionSymmetric (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) :
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_f) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_f) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_Ex) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ey) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_Ey) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ez) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_Ez) := by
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
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ey) = ((yRightReconstructionExprs CR C CL UR U UL P).reconstruction_Ey) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ez) = ((yRightReconstructionExprs CR C CL UR U UL P).reconstruction_Ez) := by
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

theorem zReconstructionSymmetric (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) :
    ((zLeftReconstructionExprs CL C CR UL U UR P).reconstruction_f) = ((zRightReconstructionExprs CR C CL UR U UL P).reconstruction_f) ∧
    ((zLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = ((zRightReconstructionExprs CR C CL UR U UL P).reconstruction_Ex) ∧
    ((zLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ey) = ((zRightReconstructionExprs CR C CL UR U UL P).reconstruction_Ey) ∧
    ((zLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ez) = ((zRightReconstructionExprs CR C CL UR U UL P).reconstruction_Ez) := by
  constructor
  . simp [zLeftReconstructionExprs, zRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [zLeftReconstructionExprs, zRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [zLeftReconstructionExprs, zRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  . simp [zLeftReconstructionExprs, zRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith

theorem vxReconstructionSymmetric (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) :
    ((vxLeftReconstructionExprs CL C CR UL U UR P).reconstruction_f) = ((vxRightReconstructionExprs CR C CL UR U UL P).reconstruction_f) ∧
    ((vxLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = ((vxRightReconstructionExprs CR C CL UR U UL P).reconstruction_Ex) ∧
    ((vxLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ey) = ((vxRightReconstructionExprs CR C CL UR U UL P).reconstruction_Ey) ∧
    ((vxLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ez) = ((vxRightReconstructionExprs CR C CL UR U UL P).reconstruction_Ez) := by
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
    ((vyLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ey) = ((vyRightReconstructionExprs CR C CL UR U UL P).reconstruction_Ey) ∧
    ((vyLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ez) = ((vyRightReconstructionExprs CR C CL UR U UL P).reconstruction_Ez) := by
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

theorem vzReconstructionSymmetric (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) :
    ((vzLeftReconstructionExprs CL C CR UL U UR P).reconstruction_f) = ((vzRightReconstructionExprs CR C CL UR U UL P).reconstruction_f) ∧
    ((vzLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = ((vzRightReconstructionExprs CR C CL UR U UL P).reconstruction_Ex) ∧
    ((vzLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ey) = ((vzRightReconstructionExprs CR C CL UR U UL P).reconstruction_Ey) ∧
    ((vzLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ez) = ((vzRightReconstructionExprs CR C CL UR U UL P).reconstruction_Ez) := by
  constructor
  . simp [vzLeftReconstructionExprs, vzRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [vzLeftReconstructionExprs, vzRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [vzLeftReconstructionExprs, vzRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  . simp [vzLeftReconstructionExprs, vzRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith

end es_vlasov_3x3v_minmod

namespace es_vlasov_3x3v_ssp_rk3

open es_vlasov_3x3v

structure Stage where
  stage_f : Real
  stage_Ex : Real
  stage_Ey : Real
  stage_Ez : Real

structure StageFamily where
  stage1 : Stage
  stage2 : Stage
  stage3 : Stage

structure Stages6D where
  xStageFamily : StageFamily
  yStageFamily : StageFamily
  zStageFamily : StageFamily
  vxStageFamily : StageFamily
  vyStageFamily : StageFamily
  vzStageFamily : StageFamily
  sourceStageFamily : StageFamily

noncomputable def xStageFamilyExprs (C0 : Coordinates) (C1 : Coordinates) (C2 : Coordinates)
    (U0 : State) (U1 : State) (U2 : State) (U0_RHS : State) (U1_RHS : State) (U2_RHS : State)
    (P : Parameters) (dt : Real) : StageFamily :=  let x0 := C0.x
  let x1 := C1.x
  let x2 := C2.x
  let y0 := C0.y
  let y1 := C1.y
  let y2 := C2.y
  let z0 := C0.z
  let z1 := C1.z
  let z2 := C2.z
  let vx0 := C0.vx
  let vx1 := C1.vx
  let vx2 := C2.vx
  let vy0 := C0.vy
  let vy1 := C1.vy
  let vy2 := C2.vy
  let vz0 := C0.vz
  let vz1 := C1.vz
  let vz2 := C2.vz
  let f0 := U0.f
  let f1 := U1.f
  let f2 := U2.f
  let Ex0 := U0.Ex
  let Ex1 := U1.Ex
  let Ex2 := U2.Ex
  let Ey0 := U0.Ey
  let Ey1 := U1.Ey
  let Ey2 := U2.Ey
  let Ez0 := U0.Ez
  let Ez1 := U1.Ez
  let Ez2 := U2.Ez
  let f0_rhs := U0_RHS.f
  let f1_rhs := U1_RHS.f
  let f2_rhs := U2_RHS.f
  let Ex0_rhs := U0_RHS.Ex
  let Ex1_rhs := U1_RHS.Ex
  let Ex2_rhs := U2_RHS.Ex
  let Ey0_rhs := U0_RHS.Ey
  let Ey1_rhs := U1_RHS.Ey
  let Ey2_rhs := U2_RHS.Ey
  let Ez0_rhs := U0_RHS.Ez
  let Ez1_rhs := U1_RHS.Ez
  let Ez2_rhs := U2_RHS.Ez
  let q := P.q
  let m := P.m
  {
    stage1 :=
      {
        stage_f := (f0 + (dt * f0_rhs))
        stage_Ex := (Ex0 + (dt * Ex0_rhs))
        stage_Ey := (Ey0 + (dt * Ey0_rhs))
        stage_Ez := (Ez0 + (dt * Ez0_rhs))
      }
    stage2 :=
      {
        stage_f := (((3 / 4 : Real) * f0) + ((1 / 4 : Real) * (f1 + (dt * f1_rhs))))
        stage_Ex := (((3 / 4 : Real) * Ex0) + ((1 / 4 : Real) * (Ex1 + (dt * Ex1_rhs))))
        stage_Ey := (((3 / 4 : Real) * Ey0) + ((1 / 4 : Real) * (Ey1 + (dt * Ey1_rhs))))
        stage_Ez := (((3 / 4 : Real) * Ez0) + ((1 / 4 : Real) * (Ez1 + (dt * Ez1_rhs))))
      }
    stage3 :=
      {
        stage_f := (((1 / 3) * f0) + ((2 / 3) * (f2 + (dt * f2_rhs))))
        stage_Ex := (((1 / 3) * Ex0) + ((2 / 3) * (Ex2 + (dt * Ex2_rhs))))
        stage_Ey := (((1 / 3) * Ey0) + ((2 / 3) * (Ey2 + (dt * Ey2_rhs))))
        stage_Ez := (((1 / 3) * Ez0) + ((2 / 3) * (Ez2 + (dt * Ez2_rhs))))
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
  let z0 := C0.z
  let z1 := C1.z
  let z2 := C2.z
  let vx0 := C0.vx
  let vx1 := C1.vx
  let vx2 := C2.vx
  let vy0 := C0.vy
  let vy1 := C1.vy
  let vy2 := C2.vy
  let vz0 := C0.vz
  let vz1 := C1.vz
  let vz2 := C2.vz
  let f0 := U0.f
  let f1 := U1.f
  let f2 := U2.f
  let Ex0 := U0.Ex
  let Ex1 := U1.Ex
  let Ex2 := U2.Ex
  let Ey0 := U0.Ey
  let Ey1 := U1.Ey
  let Ey2 := U2.Ey
  let Ez0 := U0.Ez
  let Ez1 := U1.Ez
  let Ez2 := U2.Ez
  let f0_rhs := U0_RHS.f
  let f1_rhs := U1_RHS.f
  let f2_rhs := U2_RHS.f
  let Ex0_rhs := U0_RHS.Ex
  let Ex1_rhs := U1_RHS.Ex
  let Ex2_rhs := U2_RHS.Ex
  let Ey0_rhs := U0_RHS.Ey
  let Ey1_rhs := U1_RHS.Ey
  let Ey2_rhs := U2_RHS.Ey
  let Ez0_rhs := U0_RHS.Ez
  let Ez1_rhs := U1_RHS.Ez
  let Ez2_rhs := U2_RHS.Ez
  let q := P.q
  let m := P.m
  {
    stage1 :=
      {
        stage_f := (f0 + (dt * f0_rhs))
        stage_Ex := (Ex0 + (dt * Ex0_rhs))
        stage_Ey := (Ey0 + (dt * Ey0_rhs))
        stage_Ez := (Ez0 + (dt * Ez0_rhs))
      }
    stage2 :=
      {
        stage_f := (((3 / 4 : Real) * f0) + ((1 / 4 : Real) * (f1 + (dt * f1_rhs))))
        stage_Ex := (((3 / 4 : Real) * Ex0) + ((1 / 4 : Real) * (Ex1 + (dt * Ex1_rhs))))
        stage_Ey := (((3 / 4 : Real) * Ey0) + ((1 / 4 : Real) * (Ey1 + (dt * Ey1_rhs))))
        stage_Ez := (((3 / 4 : Real) * Ez0) + ((1 / 4 : Real) * (Ez1 + (dt * Ez1_rhs))))
      }
    stage3 :=
      {
        stage_f := (((1 / 3) * f0) + ((2 / 3) * (f2 + (dt * f2_rhs))))
        stage_Ex := (((1 / 3) * Ex0) + ((2 / 3) * (Ex2 + (dt * Ex2_rhs))))
        stage_Ey := (((1 / 3) * Ey0) + ((2 / 3) * (Ey2 + (dt * Ey2_rhs))))
        stage_Ez := (((1 / 3) * Ez0) + ((2 / 3) * (Ez2 + (dt * Ez2_rhs))))
      }
  }

noncomputable def zStageFamilyExprs (C0 : Coordinates) (C1 : Coordinates) (C2 : Coordinates)
    (U0 : State) (U1 : State) (U2 : State) (U0_RHS : State) (U1_RHS : State) (U2_RHS : State)
    (P : Parameters) (dt : Real) : StageFamily :=  let x0 := C0.x
  let x1 := C1.x
  let x2 := C2.x
  let y0 := C0.y
  let y1 := C1.y
  let y2 := C2.y
  let z0 := C0.z
  let z1 := C1.z
  let z2 := C2.z
  let vx0 := C0.vx
  let vx1 := C1.vx
  let vx2 := C2.vx
  let vy0 := C0.vy
  let vy1 := C1.vy
  let vy2 := C2.vy
  let vz0 := C0.vz
  let vz1 := C1.vz
  let vz2 := C2.vz
  let f0 := U0.f
  let f1 := U1.f
  let f2 := U2.f
  let Ex0 := U0.Ex
  let Ex1 := U1.Ex
  let Ex2 := U2.Ex
  let Ey0 := U0.Ey
  let Ey1 := U1.Ey
  let Ey2 := U2.Ey
  let Ez0 := U0.Ez
  let Ez1 := U1.Ez
  let Ez2 := U2.Ez
  let f0_rhs := U0_RHS.f
  let f1_rhs := U1_RHS.f
  let f2_rhs := U2_RHS.f
  let Ex0_rhs := U0_RHS.Ex
  let Ex1_rhs := U1_RHS.Ex
  let Ex2_rhs := U2_RHS.Ex
  let Ey0_rhs := U0_RHS.Ey
  let Ey1_rhs := U1_RHS.Ey
  let Ey2_rhs := U2_RHS.Ey
  let Ez0_rhs := U0_RHS.Ez
  let Ez1_rhs := U1_RHS.Ez
  let Ez2_rhs := U2_RHS.Ez
  let q := P.q
  let m := P.m
  {
    stage1 :=
      {
        stage_f := (f0 + (dt * f0_rhs))
        stage_Ex := (Ex0 + (dt * Ex0_rhs))
        stage_Ey := (Ey0 + (dt * Ey0_rhs))
        stage_Ez := (Ez0 + (dt * Ez0_rhs))
      }
    stage2 :=
      {
        stage_f := (((3 / 4 : Real) * f0) + ((1 / 4 : Real) * (f1 + (dt * f1_rhs))))
        stage_Ex := (((3 / 4 : Real) * Ex0) + ((1 / 4 : Real) * (Ex1 + (dt * Ex1_rhs))))
        stage_Ey := (((3 / 4 : Real) * Ey0) + ((1 / 4 : Real) * (Ey1 + (dt * Ey1_rhs))))
        stage_Ez := (((3 / 4 : Real) * Ez0) + ((1 / 4 : Real) * (Ez1 + (dt * Ez1_rhs))))
      }
    stage3 :=
      {
        stage_f := (((1 / 3) * f0) + ((2 / 3) * (f2 + (dt * f2_rhs))))
        stage_Ex := (((1 / 3) * Ex0) + ((2 / 3) * (Ex2 + (dt * Ex2_rhs))))
        stage_Ey := (((1 / 3) * Ey0) + ((2 / 3) * (Ey2 + (dt * Ey2_rhs))))
        stage_Ez := (((1 / 3) * Ez0) + ((2 / 3) * (Ez2 + (dt * Ez2_rhs))))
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
  let z0 := C0.z
  let z1 := C1.z
  let z2 := C2.z
  let vx0 := C0.vx
  let vx1 := C1.vx
  let vx2 := C2.vx
  let vy0 := C0.vy
  let vy1 := C1.vy
  let vy2 := C2.vy
  let vz0 := C0.vz
  let vz1 := C1.vz
  let vz2 := C2.vz
  let f0 := U0.f
  let f1 := U1.f
  let f2 := U2.f
  let Ex0 := U0.Ex
  let Ex1 := U1.Ex
  let Ex2 := U2.Ex
  let Ey0 := U0.Ey
  let Ey1 := U1.Ey
  let Ey2 := U2.Ey
  let Ez0 := U0.Ez
  let Ez1 := U1.Ez
  let Ez2 := U2.Ez
  let f0_rhs := U0_RHS.f
  let f1_rhs := U1_RHS.f
  let f2_rhs := U2_RHS.f
  let Ex0_rhs := U0_RHS.Ex
  let Ex1_rhs := U1_RHS.Ex
  let Ex2_rhs := U2_RHS.Ex
  let Ey0_rhs := U0_RHS.Ey
  let Ey1_rhs := U1_RHS.Ey
  let Ey2_rhs := U2_RHS.Ey
  let Ez0_rhs := U0_RHS.Ez
  let Ez1_rhs := U1_RHS.Ez
  let Ez2_rhs := U2_RHS.Ez
  let q := P.q
  let m := P.m
  {
    stage1 :=
      {
        stage_f := (f0 + (dt * f0_rhs))
        stage_Ex := (Ex0 + (dt * Ex0_rhs))
        stage_Ey := (Ey0 + (dt * Ey0_rhs))
        stage_Ez := (Ez0 + (dt * Ez0_rhs))
      }
    stage2 :=
      {
        stage_f := (((3 / 4 : Real) * f0) + ((1 / 4 : Real) * (f1 + (dt * f1_rhs))))
        stage_Ex := (((3 / 4 : Real) * Ex0) + ((1 / 4 : Real) * (Ex1 + (dt * Ex1_rhs))))
        stage_Ey := (((3 / 4 : Real) * Ey0) + ((1 / 4 : Real) * (Ey1 + (dt * Ey1_rhs))))
        stage_Ez := (((3 / 4 : Real) * Ez0) + ((1 / 4 : Real) * (Ez1 + (dt * Ez1_rhs))))
      }
    stage3 :=
      {
        stage_f := (((1 / 3) * f0) + ((2 / 3) * (f2 + (dt * f2_rhs))))
        stage_Ex := (((1 / 3) * Ex0) + ((2 / 3) * (Ex2 + (dt * Ex2_rhs))))
        stage_Ey := (((1 / 3) * Ey0) + ((2 / 3) * (Ey2 + (dt * Ey2_rhs))))
        stage_Ez := (((1 / 3) * Ez0) + ((2 / 3) * (Ez2 + (dt * Ez2_rhs))))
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
  let z0 := C0.z
  let z1 := C1.z
  let z2 := C2.z
  let vx0 := C0.vx
  let vx1 := C1.vx
  let vx2 := C2.vx
  let vy0 := C0.vy
  let vy1 := C1.vy
  let vy2 := C2.vy
  let vz0 := C0.vz
  let vz1 := C1.vz
  let vz2 := C2.vz
  let f0 := U0.f
  let f1 := U1.f
  let f2 := U2.f
  let Ex0 := U0.Ex
  let Ex1 := U1.Ex
  let Ex2 := U2.Ex
  let Ey0 := U0.Ey
  let Ey1 := U1.Ey
  let Ey2 := U2.Ey
  let Ez0 := U0.Ez
  let Ez1 := U1.Ez
  let Ez2 := U2.Ez
  let f0_rhs := U0_RHS.f
  let f1_rhs := U1_RHS.f
  let f2_rhs := U2_RHS.f
  let Ex0_rhs := U0_RHS.Ex
  let Ex1_rhs := U1_RHS.Ex
  let Ex2_rhs := U2_RHS.Ex
  let Ey0_rhs := U0_RHS.Ey
  let Ey1_rhs := U1_RHS.Ey
  let Ey2_rhs := U2_RHS.Ey
  let Ez0_rhs := U0_RHS.Ez
  let Ez1_rhs := U1_RHS.Ez
  let Ez2_rhs := U2_RHS.Ez
  let q := P.q
  let m := P.m
  {
    stage1 :=
      {
        stage_f := (f0 + (dt * f0_rhs))
        stage_Ex := (Ex0 + (dt * Ex0_rhs))
        stage_Ey := (Ey0 + (dt * Ey0_rhs))
        stage_Ez := (Ez0 + (dt * Ez0_rhs))
      }
    stage2 :=
      {
        stage_f := (((3 / 4 : Real) * f0) + ((1 / 4 : Real) * (f1 + (dt * f1_rhs))))
        stage_Ex := (((3 / 4 : Real) * Ex0) + ((1 / 4 : Real) * (Ex1 + (dt * Ex1_rhs))))
        stage_Ey := (((3 / 4 : Real) * Ey0) + ((1 / 4 : Real) * (Ey1 + (dt * Ey1_rhs))))
        stage_Ez := (((3 / 4 : Real) * Ez0) + ((1 / 4 : Real) * (Ez1 + (dt * Ez1_rhs))))
      }
    stage3 :=
      {
        stage_f := (((1 / 3) * f0) + ((2 / 3) * (f2 + (dt * f2_rhs))))
        stage_Ex := (((1 / 3) * Ex0) + ((2 / 3) * (Ex2 + (dt * Ex2_rhs))))
        stage_Ey := (((1 / 3) * Ey0) + ((2 / 3) * (Ey2 + (dt * Ey2_rhs))))
        stage_Ez := (((1 / 3) * Ez0) + ((2 / 3) * (Ez2 + (dt * Ez2_rhs))))
      }
  }

noncomputable def vzStageFamilyExprs (C0 : Coordinates) (C1 : Coordinates) (C2 : Coordinates)
    (U0 : State) (U1 : State) (U2 : State) (U0_RHS : State) (U1_RHS : State) (U2_RHS : State)
    (P : Parameters) (dt : Real) : StageFamily :=  let x0 := C0.x
  let x1 := C1.x
  let x2 := C2.x
  let y0 := C0.y
  let y1 := C1.y
  let y2 := C2.y
  let z0 := C0.z
  let z1 := C1.z
  let z2 := C2.z
  let vx0 := C0.vx
  let vx1 := C1.vx
  let vx2 := C2.vx
  let vy0 := C0.vy
  let vy1 := C1.vy
  let vy2 := C2.vy
  let vz0 := C0.vz
  let vz1 := C1.vz
  let vz2 := C2.vz
  let f0 := U0.f
  let f1 := U1.f
  let f2 := U2.f
  let Ex0 := U0.Ex
  let Ex1 := U1.Ex
  let Ex2 := U2.Ex
  let Ey0 := U0.Ey
  let Ey1 := U1.Ey
  let Ey2 := U2.Ey
  let Ez0 := U0.Ez
  let Ez1 := U1.Ez
  let Ez2 := U2.Ez
  let f0_rhs := U0_RHS.f
  let f1_rhs := U1_RHS.f
  let f2_rhs := U2_RHS.f
  let Ex0_rhs := U0_RHS.Ex
  let Ex1_rhs := U1_RHS.Ex
  let Ex2_rhs := U2_RHS.Ex
  let Ey0_rhs := U0_RHS.Ey
  let Ey1_rhs := U1_RHS.Ey
  let Ey2_rhs := U2_RHS.Ey
  let Ez0_rhs := U0_RHS.Ez
  let Ez1_rhs := U1_RHS.Ez
  let Ez2_rhs := U2_RHS.Ez
  let q := P.q
  let m := P.m
  {
    stage1 :=
      {
        stage_f := (f0 + (dt * f0_rhs))
        stage_Ex := (Ex0 + (dt * Ex0_rhs))
        stage_Ey := (Ey0 + (dt * Ey0_rhs))
        stage_Ez := (Ez0 + (dt * Ez0_rhs))
      }
    stage2 :=
      {
        stage_f := (((3 / 4 : Real) * f0) + ((1 / 4 : Real) * (f1 + (dt * f1_rhs))))
        stage_Ex := (((3 / 4 : Real) * Ex0) + ((1 / 4 : Real) * (Ex1 + (dt * Ex1_rhs))))
        stage_Ey := (((3 / 4 : Real) * Ey0) + ((1 / 4 : Real) * (Ey1 + (dt * Ey1_rhs))))
        stage_Ez := (((3 / 4 : Real) * Ez0) + ((1 / 4 : Real) * (Ez1 + (dt * Ez1_rhs))))
      }
    stage3 :=
      {
        stage_f := (((1 / 3) * f0) + ((2 / 3) * (f2 + (dt * f2_rhs))))
        stage_Ex := (((1 / 3) * Ex0) + ((2 / 3) * (Ex2 + (dt * Ex2_rhs))))
        stage_Ey := (((1 / 3) * Ey0) + ((2 / 3) * (Ey2 + (dt * Ey2_rhs))))
        stage_Ez := (((1 / 3) * Ez0) + ((2 / 3) * (Ez2 + (dt * Ez2_rhs))))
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
  let z0 := C0.z
  let z1 := C1.z
  let z2 := C2.z
  let vx0 := C0.vx
  let vx1 := C1.vx
  let vx2 := C2.vx
  let vy0 := C0.vy
  let vy1 := C1.vy
  let vy2 := C2.vy
  let vz0 := C0.vz
  let vz1 := C1.vz
  let vz2 := C2.vz
  let f0 := U0.f
  let f1 := U1.f
  let f2 := U2.f
  let Ex0 := U0.Ex
  let Ex1 := U1.Ex
  let Ex2 := U2.Ex
  let Ey0 := U0.Ey
  let Ey1 := U1.Ey
  let Ey2 := U2.Ey
  let Ez0 := U0.Ez
  let Ez1 := U1.Ez
  let Ez2 := U2.Ez
  let f0_rhs := U0_RHS.f
  let f1_rhs := U1_RHS.f
  let f2_rhs := U2_RHS.f
  let Ex0_rhs := U0_RHS.Ex
  let Ex1_rhs := U1_RHS.Ex
  let Ex2_rhs := U2_RHS.Ex
  let Ey0_rhs := U0_RHS.Ey
  let Ey1_rhs := U1_RHS.Ey
  let Ey2_rhs := U2_RHS.Ey
  let Ez0_rhs := U0_RHS.Ez
  let Ez1_rhs := U1_RHS.Ez
  let Ez2_rhs := U2_RHS.Ez
  let q := P.q
  let m := P.m
  {
    stage1 :=
      {
        stage_f := (f0 + (dt * f0_rhs))
        stage_Ex := (Ex0 + (dt * Ex0_rhs))
        stage_Ey := (Ey0 + (dt * Ey0_rhs))
        stage_Ez := (Ez0 + (dt * Ez0_rhs))
      }
    stage2 :=
      {
        stage_f := (((3 / 4 : Real) * f0) + ((1 / 4 : Real) * (f1 + (dt * f1_rhs))))
        stage_Ex := (((3 / 4 : Real) * Ex0) + ((1 / 4 : Real) * (Ex1 + (dt * Ex1_rhs))))
        stage_Ey := (((3 / 4 : Real) * Ey0) + ((1 / 4 : Real) * (Ey1 + (dt * Ey1_rhs))))
        stage_Ez := (((3 / 4 : Real) * Ez0) + ((1 / 4 : Real) * (Ez1 + (dt * Ez1_rhs))))
      }
    stage3 :=
      {
        stage_f := (((1 / 3) * f0) + ((2 / 3) * (f2 + (dt * f2_rhs))))
        stage_Ex := (((1 / 3) * Ex0) + ((2 / 3) * (Ex2 + (dt * Ex2_rhs))))
        stage_Ey := (((1 / 3) * Ey0) + ((2 / 3) * (Ey2 + (dt * Ey2_rhs))))
        stage_Ez := (((1 / 3) * Ez0) + ((2 / 3) * (Ez2 + (dt * Ez2_rhs))))
      }
  }

noncomputable def stages (C0 : Coordinates) (C1 : Coordinates) (C2 : Coordinates) (U0 : State) (U1 : State) (U2 : State)
    (U0_RHS : State) (U1_RHS : State) (U2_RHS : State)
    (P : Parameters) (dt : Real) : Stages6D :=
  {
    xStageFamily := xStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt
    yStageFamily := yStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt
    zStageFamily := zStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt
    vxStageFamily := vxStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt
    vyStageFamily := vyStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt
    vzStageFamily := vzStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt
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
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Ey) = U.Ey ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Ez) = U.Ez ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Ez) = U.Ez ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Ez) = U.Ez := by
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
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Ey) = U.Ey ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Ez) = U.Ez ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Ez) = U.Ez ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Ez) = U.Ez := by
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
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  . simp [yStageFamilyExprs] <;> ring_nf

theorem zStageConsistency (C : Coordinates) (U : State) (U_RHS : State) (P : Parameters) :
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_f) = U.f ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_f) = U.f ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_f) = U.f ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Ex) = U.Ex ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Ex) = U.Ex ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Ex) = U.Ex ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Ey) = U.Ey ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Ey) = U.Ey ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Ey) = U.Ey ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Ez) = U.Ez ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Ez) = U.Ez ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Ez) = U.Ez := by
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  . simp [zStageFamilyExprs] <;> ring_nf

theorem vxStageConsistency (C : Coordinates) (U : State) (U_RHS : State) (P : Parameters) :
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_f) = U.f ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_f) = U.f ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_f) = U.f ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Ex) = U.Ex ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Ex) = U.Ex ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Ex) = U.Ex ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Ey) = U.Ey ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Ey) = U.Ey ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Ey) = U.Ey ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Ez) = U.Ez ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Ez) = U.Ez ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Ez) = U.Ez := by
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
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Ey) = U.Ey ∧
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Ez) = U.Ez ∧
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Ez) = U.Ez ∧
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Ez) = U.Ez := by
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
  constructor
  . simp [vyStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vyStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vyStageFamilyExprs] <;> ring_nf
  . simp [vyStageFamilyExprs] <;> ring_nf

theorem vzStageConsistency (C : Coordinates) (U : State) (U_RHS : State) (P : Parameters) :
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_f) = U.f ∧
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_f) = U.f ∧
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_f) = U.f ∧
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Ex) = U.Ex ∧
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Ex) = U.Ex ∧
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Ex) = U.Ex ∧
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Ey) = U.Ey ∧
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Ey) = U.Ey ∧
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Ey) = U.Ey ∧
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Ez) = U.Ez ∧
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Ez) = U.Ez ∧
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Ez) = U.Ez := by
  constructor
  . simp [vzStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vzStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vzStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vzStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vzStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vzStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vzStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vzStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vzStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vzStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vzStageFamilyExprs] <;> ring_nf
  . simp [vzStageFamilyExprs] <;> ring_nf

theorem sourceStageConsistency (C : Coordinates) (U : State) (U_RHS : State) (P : Parameters) :
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_f) = U.f ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_f) = U.f ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_f) = U.f ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Ex) = U.Ex ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Ex) = U.Ex ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Ex) = U.Ex ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Ey) = U.Ey ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Ey) = U.Ey ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Ey) = U.Ey ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Ez) = U.Ez ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Ez) = U.Ez ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Ez) = U.Ez := by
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
        Ez := 0
      }
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_f) = U.f ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_f) = U.f ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_f) = U.f ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Ex) = U.Ex ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Ex) = U.Ex ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Ex) = U.Ex ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Ey) = U.Ey ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Ey) = U.Ey ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Ey) = U.Ey ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Ez) = U.Ez ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Ez) = U.Ez ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Ez) = U.Ez := by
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
        Ez := 0
      }
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_f) = U.f ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_f) = U.f ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_f) = U.f ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Ex) = U.Ex ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Ex) = U.Ex ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Ex) = U.Ex ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Ey) = U.Ey ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Ey) = U.Ey ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Ey) = U.Ey ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Ez) = U.Ez ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Ez) = U.Ez ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Ez) = U.Ez := by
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
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  . simp [yStageFamilyExprs] <;> ring_nf

theorem zStageEquilibriumPreservation (C : Coordinates) (U : State) (P : Parameters) (dt : Real) :
    let U_RHS : State :=
      {
        f := 0
        Ex := 0
        Ey := 0
        Ez := 0
      }
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_f) = U.f ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_f) = U.f ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_f) = U.f ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Ex) = U.Ex ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Ex) = U.Ex ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Ex) = U.Ex ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Ey) = U.Ey ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Ey) = U.Ey ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Ey) = U.Ey ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Ez) = U.Ez ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Ez) = U.Ez ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Ez) = U.Ez := by
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  . simp [zStageFamilyExprs] <;> ring_nf

theorem vxStageEquilibriumPreservation (C : Coordinates) (U : State) (P : Parameters) (dt : Real) :
    let U_RHS : State :=
      {
        f := 0
        Ex := 0
        Ey := 0
        Ez := 0
      }
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_f) = U.f ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_f) = U.f ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_f) = U.f ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Ex) = U.Ex ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Ex) = U.Ex ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Ex) = U.Ex ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Ey) = U.Ey ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Ey) = U.Ey ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Ey) = U.Ey ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Ez) = U.Ez ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Ez) = U.Ez ∧
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Ez) = U.Ez := by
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
        Ez := 0
      }
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_f) = U.f ∧
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_f) = U.f ∧
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_f) = U.f ∧
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Ex) = U.Ex ∧
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Ex) = U.Ex ∧
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Ex) = U.Ex ∧
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Ey) = U.Ey ∧
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Ey) = U.Ey ∧
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Ey) = U.Ey ∧
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Ez) = U.Ez ∧
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Ez) = U.Ez ∧
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Ez) = U.Ez := by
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
  constructor
  . simp [vyStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vyStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vyStageFamilyExprs] <;> ring_nf
  . simp [vyStageFamilyExprs] <;> ring_nf

theorem vzStageEquilibriumPreservation (C : Coordinates) (U : State) (P : Parameters) (dt : Real) :
    let U_RHS : State :=
      {
        f := 0
        Ex := 0
        Ey := 0
        Ez := 0
      }
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_f) = U.f ∧
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_f) = U.f ∧
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_f) = U.f ∧
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Ex) = U.Ex ∧
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Ex) = U.Ex ∧
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Ex) = U.Ex ∧
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Ey) = U.Ey ∧
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Ey) = U.Ey ∧
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Ey) = U.Ey ∧
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Ez) = U.Ez ∧
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Ez) = U.Ez ∧
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Ez) = U.Ez := by
  constructor
  . simp [vzStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vzStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vzStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vzStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vzStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vzStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vzStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vzStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vzStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vzStageFamilyExprs] <;> ring_nf
  constructor
  . simp [vzStageFamilyExprs] <;> ring_nf
  . simp [vzStageFamilyExprs] <;> ring_nf

theorem sourceStageEquilibriumPreservation (C : Coordinates) (U : State) (P : Parameters) (dt : Real) :
    let U_RHS : State :=
      {
        f := 0
        Ex := 0
        Ey := 0
        Ez := 0
      }
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_f) = U.f ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_f) = U.f ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_f) = U.f ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Ex) = U.Ex ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Ex) = U.Ex ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Ex) = U.Ex ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Ey) = U.Ey ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Ey) = U.Ey ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Ey) = U.Ey ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Ez) = U.Ez ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Ez) = U.Ez ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Ez) = U.Ez := by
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
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  . simp [sourceStageFamilyExprs] <;> ring_nf

end es_vlasov_3x3v_ssp_rk3