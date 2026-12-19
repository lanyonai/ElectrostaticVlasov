(* This proof artifact has been transpiled from the output of Lanyon's internal symbolic theorem-prover, 
which implements the axioms of IEEE-754 floating-point arithmetic as detailed in https://arxiv.org/abs/2503.13877. *)

From Stdlib Require Import Reals.
From Stdlib Require Import Lra.
Open Scope R_scope.

Module es_vlasov_1x3v.

Module Coordinates.
    Record t := mk {
          x : R;
  vx : R;
  vy : R;
  vz : R;
    }.
End Coordinates.

Module State.
    Record t := mk {
          f : R;
  Ex : R;
  Ey : R;
  Ez : R;
    }.
End State.

Module Parameters.
    Record t := mk {
          q : R;
  m : R;
    }.
End Parameters.

Module Flux.
    Record t := mk {
          flux_f : R;
  flux_Ex : R;
  flux_Ey : R;
  flux_Ez : R;
    }.
End Flux.

Module Fluxes4D.
    Record t := mk {
          xFlux : Flux.t;
  vxFlux : Flux.t;
  vyFlux : Flux.t;
  vzFlux : Flux.t;
    }.
End Fluxes4D.

Definition xFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Flux.t :=
  let x := C.(Coordinates.x) in
  let vx := C.(Coordinates.vx) in
  let vy := C.(Coordinates.vy) in
  let vz := C.(Coordinates.vz) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let f := U.(State.f) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in

  {|
    Flux.flux_f := (vx * f);
    Flux.flux_Ex := 0;
    Flux.flux_Ey := 0;
    Flux.flux_Ez := 0;
  |}.

Definition vxFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Flux.t :=
  let x := C.(Coordinates.x) in
  let vx := C.(Coordinates.vx) in
  let vy := C.(Coordinates.vy) in
  let vz := C.(Coordinates.vz) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let f := U.(State.f) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in

  {|
    Flux.flux_f := (((q * Ex) * f) / m);
    Flux.flux_Ex := 0;
    Flux.flux_Ey := 0;
    Flux.flux_Ez := 0;
  |}.

Definition vyFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Flux.t :=
  let x := C.(Coordinates.x) in
  let vx := C.(Coordinates.vx) in
  let vy := C.(Coordinates.vy) in
  let vz := C.(Coordinates.vz) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let f := U.(State.f) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in

  {|
    Flux.flux_f := (((q * Ey) * f) / m);
    Flux.flux_Ex := 0;
    Flux.flux_Ey := 0;
    Flux.flux_Ez := 0;
  |}.

Definition vzFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Flux.t :=
  let x := C.(Coordinates.x) in
  let vx := C.(Coordinates.vx) in
  let vy := C.(Coordinates.vy) in
  let vz := C.(Coordinates.vz) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let f := U.(State.f) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in

  {|
    Flux.flux_f := (((q * Ez) * f) / m);
    Flux.flux_Ex := 0;
    Flux.flux_Ey := 0;
    Flux.flux_Ez := 0;
  |}.

Definition fluxes (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Fluxes4D.t :=
  {|
    Fluxes4D.xFlux := xFluxExprs C P U;
    Fluxes4D.vxFlux := vxFluxExprs C P U;
    Fluxes4D.vyFlux := vyFluxExprs C P U;
    Fluxes4D.vzFlux := vzFluxExprs C P U;
  |}.

Module WaveSpeed.
    Record t := mk {
          mu1 : R;
  mu2 : R;
  mu3 : R;
  mu4 : R;
    }.
End WaveSpeed.

Module WaveSpeedEstimate4D.
    Record t := mk {
          xWaveSpeed : WaveSpeed.t;
  vxWaveSpeed : WaveSpeed.t;
  vyWaveSpeed : WaveSpeed.t;
  vzWaveSpeed : WaveSpeed.t;
    }.
End WaveSpeedEstimate4D.

Definition xWaveSpeedExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : WaveSpeed.t :=
  let x := C.(Coordinates.x) in
  let vx := C.(Coordinates.vx) in
  let vy := C.(Coordinates.vy) in
  let vz := C.(Coordinates.vz) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let f := U.(State.f) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in

  {|
    WaveSpeed.mu1 := vx;
    WaveSpeed.mu2 := 0;
    WaveSpeed.mu3 := 0;
    WaveSpeed.mu4 := 0;
  |}.

Definition vxWaveSpeedExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : WaveSpeed.t :=
  let x := C.(Coordinates.x) in
  let vx := C.(Coordinates.vx) in
  let vy := C.(Coordinates.vy) in
  let vz := C.(Coordinates.vz) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let f := U.(State.f) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in

  {|
    WaveSpeed.mu1 := ((q * Ex) / m);
    WaveSpeed.mu2 := 0;
    WaveSpeed.mu3 := 0;
    WaveSpeed.mu4 := 0;
  |}.

Definition vyWaveSpeedExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : WaveSpeed.t :=
  let x := C.(Coordinates.x) in
  let vx := C.(Coordinates.vx) in
  let vy := C.(Coordinates.vy) in
  let vz := C.(Coordinates.vz) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let f := U.(State.f) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in

  {|
    WaveSpeed.mu1 := ((q * Ey) / m);
    WaveSpeed.mu2 := 0;
    WaveSpeed.mu3 := 0;
    WaveSpeed.mu4 := 0;
  |}.

Definition vzWaveSpeedExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : WaveSpeed.t :=
  let x := C.(Coordinates.x) in
  let vx := C.(Coordinates.vx) in
  let vy := C.(Coordinates.vy) in
  let vz := C.(Coordinates.vz) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let f := U.(State.f) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in

  {|
    WaveSpeed.mu1 := ((q * Ez) / m);
    WaveSpeed.mu2 := 0;
    WaveSpeed.mu3 := 0;
    WaveSpeed.mu4 := 0;
  |}.

Definition wavespeeds (C : Coordinates.t) (P : Parameters.t) (U : State.t) : WaveSpeedEstimate4D.t :=
  {|
    WaveSpeedEstimate4D.xWaveSpeed := xWaveSpeedExprs C P U;
    WaveSpeedEstimate4D.vxWaveSpeed := vxWaveSpeedExprs C P U;
    WaveSpeedEstimate4D.vyWaveSpeed := vyWaveSpeedExprs C P U;
    WaveSpeedEstimate4D.vzWaveSpeed := vzWaveSpeedExprs C P U;
  |}.

Module StateGradient.
    Record t := mk {
          d_f : R;
  d_Ex : R;
  d_Ey : R;
  d_Ez : R;
    }.
End StateGradient.

Module FluxJacobian.
    Record t := mk {
          flux_f : StateGradient.t;
  flux_Ex : StateGradient.t;
  flux_Ey : StateGradient.t;
  flux_Ez : StateGradient.t;
    }.
End FluxJacobian.

Module FluxJacobians4D.
    Record t := mk {
          xFluxJacobian : FluxJacobian.t;
  vxFluxJacobian : FluxJacobian.t;
  vyFluxJacobian : FluxJacobian.t;
  vzFluxJacobian : FluxJacobian.t;
    }.
End FluxJacobians4D.

Definition xFluxJacobianExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobian.t :=
  let x := C.(Coordinates.x) in
  let vx := C.(Coordinates.vx) in
  let vy := C.(Coordinates.vy) in
  let vz := C.(Coordinates.vz) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let f := U.(State.f) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in

  {|
    FluxJacobian.flux_f :=
      {|
        StateGradient.d_f := vx;
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
      |};
    FluxJacobian.flux_Ex :=
      {|
        StateGradient.d_f := 0;
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
      |};
    FluxJacobian.flux_Ey :=
      {|
        StateGradient.d_f := 0;
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
      |};
    FluxJacobian.flux_Ez :=
      {|
        StateGradient.d_f := 0;
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
      |};
  |}.

Definition vxFluxJacobianExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobian.t :=
  let x := C.(Coordinates.x) in
  let vx := C.(Coordinates.vx) in
  let vy := C.(Coordinates.vy) in
  let vz := C.(Coordinates.vz) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let f := U.(State.f) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in
  let expr1 := (m * m) in
  {|
    FluxJacobian.flux_f :=
      {|
        StateGradient.d_f := ((m * (q * Ex)) / expr1);
        StateGradient.d_Ex := ((m * (q * f)) / expr1);
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
      |};
    FluxJacobian.flux_Ex :=
      {|
        StateGradient.d_f := 0;
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
      |};
    FluxJacobian.flux_Ey :=
      {|
        StateGradient.d_f := 0;
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
      |};
    FluxJacobian.flux_Ez :=
      {|
        StateGradient.d_f := 0;
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
      |};
  |}.

Definition vyFluxJacobianExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobian.t :=
  let x := C.(Coordinates.x) in
  let vx := C.(Coordinates.vx) in
  let vy := C.(Coordinates.vy) in
  let vz := C.(Coordinates.vz) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let f := U.(State.f) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in
  let expr1 := (m * m) in
  {|
    FluxJacobian.flux_f :=
      {|
        StateGradient.d_f := ((m * (q * Ey)) / expr1);
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := ((m * (q * f)) / expr1);
        StateGradient.d_Ez := 0;
      |};
    FluxJacobian.flux_Ex :=
      {|
        StateGradient.d_f := 0;
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
      |};
    FluxJacobian.flux_Ey :=
      {|
        StateGradient.d_f := 0;
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
      |};
    FluxJacobian.flux_Ez :=
      {|
        StateGradient.d_f := 0;
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
      |};
  |}.

Definition vzFluxJacobianExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobian.t :=
  let x := C.(Coordinates.x) in
  let vx := C.(Coordinates.vx) in
  let vy := C.(Coordinates.vy) in
  let vz := C.(Coordinates.vz) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let f := U.(State.f) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in
  let expr1 := (m * m) in
  {|
    FluxJacobian.flux_f :=
      {|
        StateGradient.d_f := ((m * (q * Ez)) / expr1);
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := ((m * (q * f)) / expr1);
      |};
    FluxJacobian.flux_Ex :=
      {|
        StateGradient.d_f := 0;
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
      |};
    FluxJacobian.flux_Ey :=
      {|
        StateGradient.d_f := 0;
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
      |};
    FluxJacobian.flux_Ez :=
      {|
        StateGradient.d_f := 0;
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
      |};
  |}.

Definition fluxJacobians (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobians4D.t :=
  {|
    FluxJacobians4D.xFluxJacobian := xFluxJacobianExprs C P U;
    FluxJacobians4D.vxFluxJacobian := vxFluxJacobianExprs C P U;
    FluxJacobians4D.vyFluxJacobian := vyFluxJacobianExprs C P U;
    FluxJacobians4D.vzFluxJacobian := vzFluxJacobianExprs C P U;
  |}.

Module FluxJacobianEigen.
    Record t := mk {
          lambda1 : R;
  lambda2 : R;
  lambda3 : R;
  lambda4 : R;
    }.
End FluxJacobianEigen.

Module FluxJacobianEigendecomposition4D.
    Record t := mk {
          xFluxJacobianEigen : FluxJacobianEigen.t;
  vxFluxJacobianEigen : FluxJacobianEigen.t;
  vyFluxJacobianEigen : FluxJacobianEigen.t;
  vzFluxJacobianEigen : FluxJacobianEigen.t;
    }.
End FluxJacobianEigendecomposition4D.

Definition xFluxJacobianEigenExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobianEigen.t :=
  let x := C.(Coordinates.x) in
  let vx := C.(Coordinates.vx) in
  let vy := C.(Coordinates.vy) in
  let vz := C.(Coordinates.vz) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let f := U.(State.f) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in

  {|
    FluxJacobianEigen.lambda1 := vx;
    FluxJacobianEigen.lambda2 := 0;
    FluxJacobianEigen.lambda3 := 0;
    FluxJacobianEigen.lambda4 := 0;
  |}.

Definition vxFluxJacobianEigenExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobianEigen.t :=
  let x := C.(Coordinates.x) in
  let vx := C.(Coordinates.vx) in
  let vy := C.(Coordinates.vy) in
  let vz := C.(Coordinates.vz) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let f := U.(State.f) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in

  {|
    FluxJacobianEigen.lambda1 := ((q * Ex) / m);
    FluxJacobianEigen.lambda2 := 0;
    FluxJacobianEigen.lambda3 := 0;
    FluxJacobianEigen.lambda4 := 0;
  |}.

Definition vyFluxJacobianEigenExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobianEigen.t :=
  let x := C.(Coordinates.x) in
  let vx := C.(Coordinates.vx) in
  let vy := C.(Coordinates.vy) in
  let vz := C.(Coordinates.vz) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let f := U.(State.f) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in

  {|
    FluxJacobianEigen.lambda1 := ((q * Ey) / m);
    FluxJacobianEigen.lambda2 := 0;
    FluxJacobianEigen.lambda3 := 0;
    FluxJacobianEigen.lambda4 := 0;
  |}.

Definition vzFluxJacobianEigenExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobianEigen.t :=
  let x := C.(Coordinates.x) in
  let vx := C.(Coordinates.vx) in
  let vy := C.(Coordinates.vy) in
  let vz := C.(Coordinates.vz) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let f := U.(State.f) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in

  {|
    FluxJacobianEigen.lambda1 := ((q * Ez) / m);
    FluxJacobianEigen.lambda2 := 0;
    FluxJacobianEigen.lambda3 := 0;
    FluxJacobianEigen.lambda4 := 0;
  |}.

Definition fluxJacobianEigenvalues (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobianEigendecomposition4D.t :=
  {|
    FluxJacobianEigendecomposition4D.xFluxJacobianEigen := xFluxJacobianEigenExprs C P U;
    FluxJacobianEigendecomposition4D.vxFluxJacobianEigen := vxFluxJacobianEigenExprs C P U;
    FluxJacobianEigendecomposition4D.vyFluxJacobianEigen := vyFluxJacobianEigenExprs C P U;
    FluxJacobianEigendecomposition4D.vzFluxJacobianEigen := vzFluxJacobianEigenExprs C P U;
  |}.

Theorem xHyperbolicity (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    (exists r1 : R, r1 = (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1)) /\
    (exists r2 : R, r2 = (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2)) /\
    (exists r3 : R, r3 = (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda3)) /\
    (exists r4 : R, r4 = (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda4)).
Proof. repeat split; [ exists (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1); reflexivity |
  exists (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2); reflexivity |
  exists (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda3); reflexivity |
  exists (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda4); reflexivity ].
Qed.

Theorem vxHyperbolicity (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    (exists r1 : R, r1 = (vxFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1)) /\
    (exists r2 : R, r2 = (vxFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2)) /\
    (exists r3 : R, r3 = (vxFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda3)) /\
    (exists r4 : R, r4 = (vxFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda4)).
Proof. repeat split; [ exists (vxFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1); reflexivity |
  exists (vxFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2); reflexivity |
  exists (vxFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda3); reflexivity |
  exists (vxFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda4); reflexivity ].
Qed.

Theorem vyHyperbolicity (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    (exists r1 : R, r1 = (vyFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1)) /\
    (exists r2 : R, r2 = (vyFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2)) /\
    (exists r3 : R, r3 = (vyFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda3)) /\
    (exists r4 : R, r4 = (vyFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda4)).
Proof. repeat split; [ exists (vyFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1); reflexivity |
  exists (vyFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2); reflexivity |
  exists (vyFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda3); reflexivity |
  exists (vyFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda4); reflexivity ].
Qed.

Theorem vzHyperbolicity (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    (exists r1 : R, r1 = (vzFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1)) /\
    (exists r2 : R, r2 = (vzFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2)) /\
    (exists r3 : R, r3 = (vzFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda3)) /\
    (exists r4 : R, r4 = (vzFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda4)).
Proof. repeat split; [ exists (vzFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1); reflexivity |
  exists (vzFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2); reflexivity |
  exists (vzFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda3); reflexivity |
  exists (vzFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda4); reflexivity ].
Qed.

Theorem xWaveStability (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    ((Rabs (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1)) <= (Rabs (xWaveSpeedExprs C P U).(WaveSpeed.mu1))) /\
    ((Rabs (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2)) <= (Rabs (xWaveSpeedExprs C P U).(WaveSpeed.mu2))) /\
    ((Rabs (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda3)) <= (Rabs (xWaveSpeedExprs C P U).(WaveSpeed.mu3))) /\
    ((Rabs (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda4)) <= (Rabs (xWaveSpeedExprs C P U).(WaveSpeed.mu4))).
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem vxWaveStability (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    ((Rabs (vxFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1)) <= (Rabs (vxWaveSpeedExprs C P U).(WaveSpeed.mu1))) /\
    ((Rabs (vxFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2)) <= (Rabs (vxWaveSpeedExprs C P U).(WaveSpeed.mu2))) /\
    ((Rabs (vxFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda3)) <= (Rabs (vxWaveSpeedExprs C P U).(WaveSpeed.mu3))) /\
    ((Rabs (vxFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda4)) <= (Rabs (vxWaveSpeedExprs C P U).(WaveSpeed.mu4))).
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem vyWaveStability (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    ((Rabs (vyFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1)) <= (Rabs (vyWaveSpeedExprs C P U).(WaveSpeed.mu1))) /\
    ((Rabs (vyFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2)) <= (Rabs (vyWaveSpeedExprs C P U).(WaveSpeed.mu2))) /\
    ((Rabs (vyFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda3)) <= (Rabs (vyWaveSpeedExprs C P U).(WaveSpeed.mu3))) /\
    ((Rabs (vyFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda4)) <= (Rabs (vyWaveSpeedExprs C P U).(WaveSpeed.mu4))).
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem vzWaveStability (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    ((Rabs (vzFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1)) <= (Rabs (vzWaveSpeedExprs C P U).(WaveSpeed.mu1))) /\
    ((Rabs (vzFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2)) <= (Rabs (vzWaveSpeedExprs C P U).(WaveSpeed.mu2))) /\
    ((Rabs (vzFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda3)) <= (Rabs (vzWaveSpeedExprs C P U).(WaveSpeed.mu3))) /\
    ((Rabs (vzFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda4)) <= (Rabs (vzWaveSpeedExprs C P U).(WaveSpeed.mu4))).
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Module SpatialGradient.
    Record t := mk {
          f_x : R;
  Ex_x : R;
  Ey_x : R;
  Ez_x : R;
  f_vx : R;
  Ex_vx : R;
  Ey_vx : R;
  Ez_vx : R;
  f_vy : R;
  Ex_vy : R;
  Ey_vy : R;
  Ez_vy : R;
  f_vz : R;
  Ex_vz : R;
  Ey_vz : R;
  Ez_vz : R;
    }.
End SpatialGradient.

Module DiffusiveFlux.
    Record t := mk {
          diffusive_flux_f : R;
  diffusive_flux_Ex : R;
  diffusive_flux_Ey : R;
  diffusive_flux_Ez : R;
    }.
End DiffusiveFlux.

Module DiffusiveFluxes4D.
    Record t := mk {
          xDiffusiveFlux : DiffusiveFlux.t;
  vxDiffusiveFlux : DiffusiveFlux.t;
  vyDiffusiveFlux : DiffusiveFlux.t;
  vzDiffusiveFlux : DiffusiveFlux.t;
    }.
End DiffusiveFluxes4D.

Definition xDiffusiveFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) (DU : SpatialGradient.t) : DiffusiveFlux.t :=
  let x := C.(Coordinates.x) in
  let vx := C.(Coordinates.vx) in
  let vy := C.(Coordinates.vy) in
  let vz := C.(Coordinates.vz) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let f := U.(State.f) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in
  let f_x := DU.(SpatialGradient.f_x) in
  let Ex_x := DU.(SpatialGradient.Ex_x) in
  let Ey_x := DU.(SpatialGradient.Ey_x) in
  let Ez_x := DU.(SpatialGradient.Ez_x) in
  let f_vx := DU.(SpatialGradient.f_vx) in
  let Ex_vx := DU.(SpatialGradient.Ex_vx) in
  let Ey_vx := DU.(SpatialGradient.Ey_vx) in
  let Ez_vx := DU.(SpatialGradient.Ez_vx) in
  let f_vy := DU.(SpatialGradient.f_vy) in
  let Ex_vy := DU.(SpatialGradient.Ex_vy) in
  let Ey_vy := DU.(SpatialGradient.Ey_vy) in
  let Ez_vy := DU.(SpatialGradient.Ez_vy) in
  let f_vz := DU.(SpatialGradient.f_vz) in
  let Ex_vz := DU.(SpatialGradient.Ex_vz) in
  let Ey_vz := DU.(SpatialGradient.Ey_vz) in
  let Ez_vz := DU.(SpatialGradient.Ez_vz) in

  {|
    DiffusiveFlux.diffusive_flux_f := 0;
    DiffusiveFlux.diffusive_flux_Ex := 0;
    DiffusiveFlux.diffusive_flux_Ey := 0;
    DiffusiveFlux.diffusive_flux_Ez := 0;
  |}.

Definition vxDiffusiveFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) (DU : SpatialGradient.t) : DiffusiveFlux.t :=
  let x := C.(Coordinates.x) in
  let vx := C.(Coordinates.vx) in
  let vy := C.(Coordinates.vy) in
  let vz := C.(Coordinates.vz) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let f := U.(State.f) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in
  let f_x := DU.(SpatialGradient.f_x) in
  let Ex_x := DU.(SpatialGradient.Ex_x) in
  let Ey_x := DU.(SpatialGradient.Ey_x) in
  let Ez_x := DU.(SpatialGradient.Ez_x) in
  let f_vx := DU.(SpatialGradient.f_vx) in
  let Ex_vx := DU.(SpatialGradient.Ex_vx) in
  let Ey_vx := DU.(SpatialGradient.Ey_vx) in
  let Ez_vx := DU.(SpatialGradient.Ez_vx) in
  let f_vy := DU.(SpatialGradient.f_vy) in
  let Ex_vy := DU.(SpatialGradient.Ex_vy) in
  let Ey_vy := DU.(SpatialGradient.Ey_vy) in
  let Ez_vy := DU.(SpatialGradient.Ez_vy) in
  let f_vz := DU.(SpatialGradient.f_vz) in
  let Ex_vz := DU.(SpatialGradient.Ex_vz) in
  let Ey_vz := DU.(SpatialGradient.Ey_vz) in
  let Ez_vz := DU.(SpatialGradient.Ez_vz) in

  {|
    DiffusiveFlux.diffusive_flux_f := 0;
    DiffusiveFlux.diffusive_flux_Ex := 0;
    DiffusiveFlux.diffusive_flux_Ey := 0;
    DiffusiveFlux.diffusive_flux_Ez := 0;
  |}.

Definition vyDiffusiveFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) (DU : SpatialGradient.t) : DiffusiveFlux.t :=
  let x := C.(Coordinates.x) in
  let vx := C.(Coordinates.vx) in
  let vy := C.(Coordinates.vy) in
  let vz := C.(Coordinates.vz) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let f := U.(State.f) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in
  let f_x := DU.(SpatialGradient.f_x) in
  let Ex_x := DU.(SpatialGradient.Ex_x) in
  let Ey_x := DU.(SpatialGradient.Ey_x) in
  let Ez_x := DU.(SpatialGradient.Ez_x) in
  let f_vx := DU.(SpatialGradient.f_vx) in
  let Ex_vx := DU.(SpatialGradient.Ex_vx) in
  let Ey_vx := DU.(SpatialGradient.Ey_vx) in
  let Ez_vx := DU.(SpatialGradient.Ez_vx) in
  let f_vy := DU.(SpatialGradient.f_vy) in
  let Ex_vy := DU.(SpatialGradient.Ex_vy) in
  let Ey_vy := DU.(SpatialGradient.Ey_vy) in
  let Ez_vy := DU.(SpatialGradient.Ez_vy) in
  let f_vz := DU.(SpatialGradient.f_vz) in
  let Ex_vz := DU.(SpatialGradient.Ex_vz) in
  let Ey_vz := DU.(SpatialGradient.Ey_vz) in
  let Ez_vz := DU.(SpatialGradient.Ez_vz) in

  {|
    DiffusiveFlux.diffusive_flux_f := 0;
    DiffusiveFlux.diffusive_flux_Ex := 0;
    DiffusiveFlux.diffusive_flux_Ey := 0;
    DiffusiveFlux.diffusive_flux_Ez := 0;
  |}.

Definition vzDiffusiveFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) (DU : SpatialGradient.t) : DiffusiveFlux.t :=
  let x := C.(Coordinates.x) in
  let vx := C.(Coordinates.vx) in
  let vy := C.(Coordinates.vy) in
  let vz := C.(Coordinates.vz) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let f := U.(State.f) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in
  let f_x := DU.(SpatialGradient.f_x) in
  let Ex_x := DU.(SpatialGradient.Ex_x) in
  let Ey_x := DU.(SpatialGradient.Ey_x) in
  let Ez_x := DU.(SpatialGradient.Ez_x) in
  let f_vx := DU.(SpatialGradient.f_vx) in
  let Ex_vx := DU.(SpatialGradient.Ex_vx) in
  let Ey_vx := DU.(SpatialGradient.Ey_vx) in
  let Ez_vx := DU.(SpatialGradient.Ez_vx) in
  let f_vy := DU.(SpatialGradient.f_vy) in
  let Ex_vy := DU.(SpatialGradient.Ex_vy) in
  let Ey_vy := DU.(SpatialGradient.Ey_vy) in
  let Ez_vy := DU.(SpatialGradient.Ez_vy) in
  let f_vz := DU.(SpatialGradient.f_vz) in
  let Ex_vz := DU.(SpatialGradient.Ex_vz) in
  let Ey_vz := DU.(SpatialGradient.Ey_vz) in
  let Ez_vz := DU.(SpatialGradient.Ez_vz) in

  {|
    DiffusiveFlux.diffusive_flux_f := 0;
    DiffusiveFlux.diffusive_flux_Ex := 0;
    DiffusiveFlux.diffusive_flux_Ey := 0;
    DiffusiveFlux.diffusive_flux_Ez := 0;
  |}.

Definition diffusiveFluxes (C : Coordinates.t) (P : Parameters.t) (U : State.t) (DU : SpatialGradient.t) : DiffusiveFluxes4D.t :=
  {|
    DiffusiveFluxes4D.xDiffusiveFlux := xDiffusiveFluxExprs C P U DU;
    DiffusiveFluxes4D.vxDiffusiveFlux := vxDiffusiveFluxExprs C P U DU;
    DiffusiveFluxes4D.vyDiffusiveFlux := vyDiffusiveFluxExprs C P U DU;
    DiffusiveFluxes4D.vzDiffusiveFlux := vzDiffusiveFluxExprs C P U DU;
  |}.

Theorem xDiffusiveFluxConsistency (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    let DU : SpatialGradient.t :=
      {|
        SpatialGradient.f_x := 0;
        SpatialGradient.Ex_x := 0;
        SpatialGradient.Ey_x := 0;
        SpatialGradient.Ez_x := 0;
        SpatialGradient.f_vx := 0;
        SpatialGradient.Ex_vx := 0;
        SpatialGradient.Ey_vx := 0;
        SpatialGradient.Ez_vx := 0;
        SpatialGradient.f_vy := 0;
        SpatialGradient.Ex_vy := 0;
        SpatialGradient.Ey_vy := 0;
        SpatialGradient.Ez_vy := 0;
        SpatialGradient.f_vz := 0;
        SpatialGradient.Ex_vz := 0;
        SpatialGradient.Ey_vz := 0;
        SpatialGradient.Ez_vz := 0;
      |} in
    ((xDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_f)) = 0 /\
    ((xDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Ex)) = 0 /\
    ((xDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Ey)) = 0 /\
    ((xDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Ez)) = 0.
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem vxDiffusiveFluxConsistency (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    let DU : SpatialGradient.t :=
      {|
        SpatialGradient.f_x := 0;
        SpatialGradient.Ex_x := 0;
        SpatialGradient.Ey_x := 0;
        SpatialGradient.Ez_x := 0;
        SpatialGradient.f_vx := 0;
        SpatialGradient.Ex_vx := 0;
        SpatialGradient.Ey_vx := 0;
        SpatialGradient.Ez_vx := 0;
        SpatialGradient.f_vy := 0;
        SpatialGradient.Ex_vy := 0;
        SpatialGradient.Ey_vy := 0;
        SpatialGradient.Ez_vy := 0;
        SpatialGradient.f_vz := 0;
        SpatialGradient.Ex_vz := 0;
        SpatialGradient.Ey_vz := 0;
        SpatialGradient.Ez_vz := 0;
      |} in
    ((vxDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_f)) = 0 /\
    ((vxDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Ex)) = 0 /\
    ((vxDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Ey)) = 0 /\
    ((vxDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Ez)) = 0.
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem vyDiffusiveFluxConsistency (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    let DU : SpatialGradient.t :=
      {|
        SpatialGradient.f_x := 0;
        SpatialGradient.Ex_x := 0;
        SpatialGradient.Ey_x := 0;
        SpatialGradient.Ez_x := 0;
        SpatialGradient.f_vx := 0;
        SpatialGradient.Ex_vx := 0;
        SpatialGradient.Ey_vx := 0;
        SpatialGradient.Ez_vx := 0;
        SpatialGradient.f_vy := 0;
        SpatialGradient.Ex_vy := 0;
        SpatialGradient.Ey_vy := 0;
        SpatialGradient.Ez_vy := 0;
        SpatialGradient.f_vz := 0;
        SpatialGradient.Ex_vz := 0;
        SpatialGradient.Ey_vz := 0;
        SpatialGradient.Ez_vz := 0;
      |} in
    ((vyDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_f)) = 0 /\
    ((vyDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Ex)) = 0 /\
    ((vyDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Ey)) = 0 /\
    ((vyDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Ez)) = 0.
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem vzDiffusiveFluxConsistency (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    let DU : SpatialGradient.t :=
      {|
        SpatialGradient.f_x := 0;
        SpatialGradient.Ex_x := 0;
        SpatialGradient.Ey_x := 0;
        SpatialGradient.Ez_x := 0;
        SpatialGradient.f_vx := 0;
        SpatialGradient.Ex_vx := 0;
        SpatialGradient.Ey_vx := 0;
        SpatialGradient.Ez_vx := 0;
        SpatialGradient.f_vy := 0;
        SpatialGradient.Ex_vy := 0;
        SpatialGradient.Ey_vy := 0;
        SpatialGradient.Ez_vy := 0;
        SpatialGradient.f_vz := 0;
        SpatialGradient.Ex_vz := 0;
        SpatialGradient.Ey_vz := 0;
        SpatialGradient.Ez_vz := 0;
      |} in
    ((vzDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_f)) = 0 /\
    ((vzDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Ex)) = 0 /\
    ((vzDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Ey)) = 0 /\
    ((vzDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Ez)) = 0.
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Module Source.
    Record t := mk {
          source_f : R;
  source_Ex : R;
  source_Ey : R;
  source_Ez : R;
    }.
End Source.

Definition SourceExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Source.t :=
  let x := C.(Coordinates.x) in
  let vx := C.(Coordinates.vx) in
  let vy := C.(Coordinates.vy) in
  let vz := C.(Coordinates.vz) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let f := U.(State.f) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in

  {|
    Source.source_f := 0;
    Source.source_Ex := 0;
    Source.source_Ey := 0;
    Source.source_Ez := 0;
  |}.

Module SourceSpeed.
    Record t := mk {
          mu1 : R;
  mu2 : R;
  mu3 : R;
  mu4 : R;
    }.
End SourceSpeed.

Definition SourceSpeedExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : SourceSpeed.t :=
  let x := C.(Coordinates.x) in
  let vx := C.(Coordinates.vx) in
  let vy := C.(Coordinates.vy) in
  let vz := C.(Coordinates.vz) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let f := U.(State.f) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in

  {|
    SourceSpeed.mu1 := 0;
    SourceSpeed.mu2 := 0;
    SourceSpeed.mu3 := 0;
    SourceSpeed.mu4 := 0;
  |}.

Module SourceJacobian.
    Record t := mk {
          source_f : StateGradient.t;
  source_Ex : StateGradient.t;
  source_Ey : StateGradient.t;
  source_Ez : StateGradient.t;
    }.
End SourceJacobian.

Definition SourceJacobianExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : SourceJacobian.t :=
  let x := C.(Coordinates.x) in
  let vx := C.(Coordinates.vx) in
  let vy := C.(Coordinates.vy) in
  let vz := C.(Coordinates.vz) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let f := U.(State.f) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in

  {|
    SourceJacobian.source_f :=
      {|
        StateGradient.d_f := 0;
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
      |};
    SourceJacobian.source_Ex :=
      {|
        StateGradient.d_f := 0;
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
      |};
    SourceJacobian.source_Ey :=
      {|
        StateGradient.d_f := 0;
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
      |};
    SourceJacobian.source_Ez :=
      {|
        StateGradient.d_f := 0;
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
      |};
  |}.

Module SourceJacobianEigen.
    Record t := mk {
          lambda1 : R;
  lambda2 : R;
  lambda3 : R;
  lambda4 : R;
    }.
End SourceJacobianEigen.

Definition SourceJacobianEigenExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : SourceJacobianEigen.t :=
  let x := C.(Coordinates.x) in
  let vx := C.(Coordinates.vx) in
  let vy := C.(Coordinates.vy) in
  let vz := C.(Coordinates.vz) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let f := U.(State.f) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in

  {|
    SourceJacobianEigen.lambda1 := 0;
    SourceJacobianEigen.lambda2 := 0;
    SourceJacobianEigen.lambda3 := 0;
    SourceJacobianEigen.lambda4 := 0;
  |}.

Theorem SourceHyperbolicity (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    (exists r1 : R, r1 = (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda1)) /\
    (exists r2 : R, r2 = (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda2)) /\
    (exists r3 : R, r3 = (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda3)) /\
    (exists r4 : R, r4 = (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda4)).
Proof. repeat split; [ exists (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda1); reflexivity |
  exists (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda2); reflexivity |
  exists (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda3); reflexivity |
  exists (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda4); reflexivity] .
Qed.

Theorem SourceStability (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    ((Rabs (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda1)) <= (Rabs (SourceSpeedExprs C P U).(SourceSpeed.mu1))) /\
    ((Rabs (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda2)) <= (Rabs (SourceSpeedExprs C P U).(SourceSpeed.mu2))) /\
    ((Rabs (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda3)) <= (Rabs (SourceSpeedExprs C P U).(SourceSpeed.mu3))) /\
    ((Rabs (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda4)) <= (Rabs (SourceSpeedExprs C P U).(SourceSpeed.mu4))).
Proof. intros;  repeat match goal with |- _ /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

End es_vlasov_1x3v.

Module es_vlasov_1x3v_lax_friedrichs.

Import es_vlasov_1x3v.

Module Wave.
    Record t := mk {
          wave_f : R;
  wave_Ex : R;
  wave_Ey : R;
  wave_Ez : R;
    }.
End Wave.

Module WaveFamily.
    Record t := mk {
          wave1 : Wave.t;
  wave2 : Wave.t;
    }.
End WaveFamily.

Module Waves4D.
    Record t := mk {
          xWaveFamily : WaveFamily.t;
  vxWaveFamily : WaveFamily.t;
  vyWaveFamily : WaveFamily.t;
  vzWaveFamily : WaveFamily.t;
    }.
End Waves4D.

Definition xWaveFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let vx_L := CL.(Coordinates.vx) in
  let vx_R := CR.(Coordinates.vx) in
  let vy_L := CL.(Coordinates.vy) in
  let vy_R := CR.(Coordinates.vy) in
  let vz_L := CL.(Coordinates.vz) in
  let vz_R := CR.(Coordinates.vz) in
  let f_L := UL.(State.f) in
  let f_R := UR.(State.f) in
  let Ex_L := UL.(State.Ex) in
  let Ex_R := UR.(State.Ex) in
  let Ey_L := UL.(State.Ey) in
  let Ey_R := UR.(State.Ey) in
  let Ez_L := UL.(State.Ez) in
  let Ez_R := UR.(State.Ez) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let expr1 := (f_R - f_L) in
  let expr2 := (Rmax (Rabs vx_L) (Rabs vx_R)) in
  let expr3 := (((vx_R * f_R) - (vx_L * f_L)) / expr2) in
  let expr4 := (Ex_R - Ex_L) in
  let expr5 := (0 - 0) in
  let expr6 := (expr5 / expr2) in
  let expr7 := (Ey_R - Ey_L) in
  let expr8 := (Ez_R - Ez_L) in
  let expr9 := (q * Ex_R) in
  let expr10 := (q * Ex_L) in
  let expr11 := (Rmax (Rabs (expr10 / m)) (Rabs (expr9 / m))) in
  let expr12 := ((((expr9 * f_R) / m) - ((expr10 * f_L) / m)) / expr11) in
  let expr13 := (expr5 / expr11) in
  let expr14 := (q * Ey_R) in
  let expr15 := (q * Ey_L) in
  let expr16 := (Rmax (Rabs (expr15 / m)) (Rabs (expr14 / m))) in
  let expr17 := ((((expr14 * f_R) / m) - ((expr15 * f_L) / m)) / expr16) in
  let expr18 := (expr5 / expr16) in
  let expr19 := (q * Ez_R) in
  let expr20 := (q * Ez_L) in
  let expr21 := (Rmax (Rabs (expr20 / m)) (Rabs (expr19 / m))) in
  let expr22 := ((((expr19 * f_R) / m) - ((expr20 * f_L) / m)) / expr21) in
  let expr23 := (expr5 / expr21) in
  {|
    WaveFamily.wave1 :=
      {|
        Wave.wave_f := ((1 / 2 : R) * (expr1 - expr3));
        Wave.wave_Ex := ((1 / 2 : R) * (expr4 - expr6));
        Wave.wave_Ey := ((1 / 2 : R) * (expr7 - expr6));
        Wave.wave_Ez := ((1 / 2 : R) * (expr8 - expr6));
      |};
    WaveFamily.wave2 :=
      {|
        Wave.wave_f := ((1 / 2 : R) * (expr1 + expr3));
        Wave.wave_Ex := ((1 / 2 : R) * (expr4 + expr6));
        Wave.wave_Ey := ((1 / 2 : R) * (expr7 + expr6));
        Wave.wave_Ez := ((1 / 2 : R) * (expr8 + expr6));
      |};
  |}.

Definition vxWaveFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let vx_L := CL.(Coordinates.vx) in
  let vx_R := CR.(Coordinates.vx) in
  let vy_L := CL.(Coordinates.vy) in
  let vy_R := CR.(Coordinates.vy) in
  let vz_L := CL.(Coordinates.vz) in
  let vz_R := CR.(Coordinates.vz) in
  let f_L := UL.(State.f) in
  let f_R := UR.(State.f) in
  let Ex_L := UL.(State.Ex) in
  let Ex_R := UR.(State.Ex) in
  let Ey_L := UL.(State.Ey) in
  let Ey_R := UR.(State.Ey) in
  let Ez_L := UL.(State.Ez) in
  let Ez_R := UR.(State.Ez) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let expr1 := (f_R - f_L) in
  let expr2 := (Rmax (Rabs vx_L) (Rabs vx_R)) in
  let expr3 := (((vx_R * f_R) - (vx_L * f_L)) / expr2) in
  let expr4 := (Ex_R - Ex_L) in
  let expr5 := (0 - 0) in
  let expr6 := (expr5 / expr2) in
  let expr7 := (Ey_R - Ey_L) in
  let expr8 := (Ez_R - Ez_L) in
  let expr9 := (q * Ex_R) in
  let expr10 := (q * Ex_L) in
  let expr11 := (Rmax (Rabs (expr10 / m)) (Rabs (expr9 / m))) in
  let expr12 := ((((expr9 * f_R) / m) - ((expr10 * f_L) / m)) / expr11) in
  let expr13 := (expr5 / expr11) in
  let expr14 := (q * Ey_R) in
  let expr15 := (q * Ey_L) in
  let expr16 := (Rmax (Rabs (expr15 / m)) (Rabs (expr14 / m))) in
  let expr17 := ((((expr14 * f_R) / m) - ((expr15 * f_L) / m)) / expr16) in
  let expr18 := (expr5 / expr16) in
  let expr19 := (q * Ez_R) in
  let expr20 := (q * Ez_L) in
  let expr21 := (Rmax (Rabs (expr20 / m)) (Rabs (expr19 / m))) in
  let expr22 := ((((expr19 * f_R) / m) - ((expr20 * f_L) / m)) / expr21) in
  let expr23 := (expr5 / expr21) in
  {|
    WaveFamily.wave1 :=
      {|
        Wave.wave_f := ((1 / 2 : R) * (expr1 - expr12));
        Wave.wave_Ex := ((1 / 2 : R) * (expr4 - expr13));
        Wave.wave_Ey := ((1 / 2 : R) * (expr7 - expr13));
        Wave.wave_Ez := ((1 / 2 : R) * (expr8 - expr13));
      |};
    WaveFamily.wave2 :=
      {|
        Wave.wave_f := ((1 / 2 : R) * (expr1 + expr12));
        Wave.wave_Ex := ((1 / 2 : R) * (expr4 + expr13));
        Wave.wave_Ey := ((1 / 2 : R) * (expr7 + expr13));
        Wave.wave_Ez := ((1 / 2 : R) * (expr8 + expr13));
      |};
  |}.

Definition vyWaveFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let vx_L := CL.(Coordinates.vx) in
  let vx_R := CR.(Coordinates.vx) in
  let vy_L := CL.(Coordinates.vy) in
  let vy_R := CR.(Coordinates.vy) in
  let vz_L := CL.(Coordinates.vz) in
  let vz_R := CR.(Coordinates.vz) in
  let f_L := UL.(State.f) in
  let f_R := UR.(State.f) in
  let Ex_L := UL.(State.Ex) in
  let Ex_R := UR.(State.Ex) in
  let Ey_L := UL.(State.Ey) in
  let Ey_R := UR.(State.Ey) in
  let Ez_L := UL.(State.Ez) in
  let Ez_R := UR.(State.Ez) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let expr1 := (f_R - f_L) in
  let expr2 := (Rmax (Rabs vx_L) (Rabs vx_R)) in
  let expr3 := (((vx_R * f_R) - (vx_L * f_L)) / expr2) in
  let expr4 := (Ex_R - Ex_L) in
  let expr5 := (0 - 0) in
  let expr6 := (expr5 / expr2) in
  let expr7 := (Ey_R - Ey_L) in
  let expr8 := (Ez_R - Ez_L) in
  let expr9 := (q * Ex_R) in
  let expr10 := (q * Ex_L) in
  let expr11 := (Rmax (Rabs (expr10 / m)) (Rabs (expr9 / m))) in
  let expr12 := ((((expr9 * f_R) / m) - ((expr10 * f_L) / m)) / expr11) in
  let expr13 := (expr5 / expr11) in
  let expr14 := (q * Ey_R) in
  let expr15 := (q * Ey_L) in
  let expr16 := (Rmax (Rabs (expr15 / m)) (Rabs (expr14 / m))) in
  let expr17 := ((((expr14 * f_R) / m) - ((expr15 * f_L) / m)) / expr16) in
  let expr18 := (expr5 / expr16) in
  let expr19 := (q * Ez_R) in
  let expr20 := (q * Ez_L) in
  let expr21 := (Rmax (Rabs (expr20 / m)) (Rabs (expr19 / m))) in
  let expr22 := ((((expr19 * f_R) / m) - ((expr20 * f_L) / m)) / expr21) in
  let expr23 := (expr5 / expr21) in
  {|
    WaveFamily.wave1 :=
      {|
        Wave.wave_f := ((1 / 2 : R) * (expr1 - expr17));
        Wave.wave_Ex := ((1 / 2 : R) * (expr4 - expr18));
        Wave.wave_Ey := ((1 / 2 : R) * (expr7 - expr18));
        Wave.wave_Ez := ((1 / 2 : R) * (expr8 - expr18));
      |};
    WaveFamily.wave2 :=
      {|
        Wave.wave_f := ((1 / 2 : R) * (expr1 + expr17));
        Wave.wave_Ex := ((1 / 2 : R) * (expr4 + expr18));
        Wave.wave_Ey := ((1 / 2 : R) * (expr7 + expr18));
        Wave.wave_Ez := ((1 / 2 : R) * (expr8 + expr18));
      |};
  |}.

Definition vzWaveFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let vx_L := CL.(Coordinates.vx) in
  let vx_R := CR.(Coordinates.vx) in
  let vy_L := CL.(Coordinates.vy) in
  let vy_R := CR.(Coordinates.vy) in
  let vz_L := CL.(Coordinates.vz) in
  let vz_R := CR.(Coordinates.vz) in
  let f_L := UL.(State.f) in
  let f_R := UR.(State.f) in
  let Ex_L := UL.(State.Ex) in
  let Ex_R := UR.(State.Ex) in
  let Ey_L := UL.(State.Ey) in
  let Ey_R := UR.(State.Ey) in
  let Ez_L := UL.(State.Ez) in
  let Ez_R := UR.(State.Ez) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let expr1 := (f_R - f_L) in
  let expr2 := (Rmax (Rabs vx_L) (Rabs vx_R)) in
  let expr3 := (((vx_R * f_R) - (vx_L * f_L)) / expr2) in
  let expr4 := (Ex_R - Ex_L) in
  let expr5 := (0 - 0) in
  let expr6 := (expr5 / expr2) in
  let expr7 := (Ey_R - Ey_L) in
  let expr8 := (Ez_R - Ez_L) in
  let expr9 := (q * Ex_R) in
  let expr10 := (q * Ex_L) in
  let expr11 := (Rmax (Rabs (expr10 / m)) (Rabs (expr9 / m))) in
  let expr12 := ((((expr9 * f_R) / m) - ((expr10 * f_L) / m)) / expr11) in
  let expr13 := (expr5 / expr11) in
  let expr14 := (q * Ey_R) in
  let expr15 := (q * Ey_L) in
  let expr16 := (Rmax (Rabs (expr15 / m)) (Rabs (expr14 / m))) in
  let expr17 := ((((expr14 * f_R) / m) - ((expr15 * f_L) / m)) / expr16) in
  let expr18 := (expr5 / expr16) in
  let expr19 := (q * Ez_R) in
  let expr20 := (q * Ez_L) in
  let expr21 := (Rmax (Rabs (expr20 / m)) (Rabs (expr19 / m))) in
  let expr22 := ((((expr19 * f_R) / m) - ((expr20 * f_L) / m)) / expr21) in
  let expr23 := (expr5 / expr21) in
  {|
    WaveFamily.wave1 :=
      {|
        Wave.wave_f := ((1 / 2 : R) * (expr1 - expr22));
        Wave.wave_Ex := ((1 / 2 : R) * (expr4 - expr23));
        Wave.wave_Ey := ((1 / 2 : R) * (expr7 - expr23));
        Wave.wave_Ez := ((1 / 2 : R) * (expr8 - expr23));
      |};
    WaveFamily.wave2 :=
      {|
        Wave.wave_f := ((1 / 2 : R) * (expr1 + expr22));
        Wave.wave_Ex := ((1 / 2 : R) * (expr4 + expr23));
        Wave.wave_Ey := ((1 / 2 : R) * (expr7 + expr23));
        Wave.wave_Ez := ((1 / 2 : R) * (expr8 + expr23));
      |};
  |}.

Definition waves (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Waves4D.t :=
  {|
    Waves4D.xWaveFamily := xWaveFamilyExprs CL CR UL UR P;
    Waves4D.vxWaveFamily := vxWaveFamilyExprs CL CR UL UR P;
    Waves4D.vyWaveFamily := vyWaveFamilyExprs CL CR UL UR P;
    Waves4D.vzWaveFamily := vzWaveFamilyExprs CL CR UL UR P;
  |}.

Theorem xWaveConsistency (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_f)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_f)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Ex)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Ex)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Ey)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Ey)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Ez)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Ez)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Theorem vxWaveConsistency (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((vxWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_f)) = 0 /\
    ((vxWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_f)) = 0 /\
    ((vxWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Ex)) = 0 /\
    ((vxWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Ex)) = 0 /\
    ((vxWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Ey)) = 0 /\
    ((vxWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Ey)) = 0 /\
    ((vxWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Ez)) = 0 /\
    ((vxWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Ez)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Theorem vyWaveConsistency (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((vyWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_f)) = 0 /\
    ((vyWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_f)) = 0 /\
    ((vyWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Ex)) = 0 /\
    ((vyWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Ex)) = 0 /\
    ((vyWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Ey)) = 0 /\
    ((vyWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Ey)) = 0 /\
    ((vyWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Ez)) = 0 /\
    ((vyWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Ez)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Theorem vzWaveConsistency (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((vzWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_f)) = 0 /\
    ((vzWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_f)) = 0 /\
    ((vzWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Ex)) = 0 /\
    ((vzWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Ex)) = 0 /\
    ((vzWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Ey)) = 0 /\
    ((vzWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Ey)) = 0 /\
    ((vzWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Ez)) = 0 /\
    ((vzWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Ez)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Module StateJump.
    Record t := mk {
          jump_f : R;
  jump_Ex : R;
  jump_Ey : R;
  jump_Ez : R;
    }.
End StateJump.

Module StateJumps4D.
    Record t := mk {
          xStateJump : StateJump.t;
  vxStateJump : StateJump.t;
  vyStateJump : StateJump.t;
  vzStateJump : StateJump.t;
    }.
End StateJumps4D.

Definition xStateJumpExprs (UL : State.t) (UR : State.t) : StateJump.t :=
  let f_L := UL.(State.f) in
  let f_R := UR.(State.f) in
  let Ex_L := UL.(State.Ex) in
  let Ex_R := UR.(State.Ex) in
  let Ey_L := UL.(State.Ey) in
  let Ey_R := UR.(State.Ey) in
  let Ez_L := UL.(State.Ez) in
  let Ez_R := UR.(State.Ez) in
  {|
    StateJump.jump_f := f_R - f_L;
    StateJump.jump_Ex := Ex_R - Ex_L;
    StateJump.jump_Ey := Ey_R - Ey_L;
    StateJump.jump_Ez := Ez_R - Ez_L;
  |}.

Definition vxStateJumpExprs (UL : State.t) (UR : State.t) : StateJump.t :=
  let f_L := UL.(State.f) in
  let f_R := UR.(State.f) in
  let Ex_L := UL.(State.Ex) in
  let Ex_R := UR.(State.Ex) in
  let Ey_L := UL.(State.Ey) in
  let Ey_R := UR.(State.Ey) in
  let Ez_L := UL.(State.Ez) in
  let Ez_R := UR.(State.Ez) in
  {|
    StateJump.jump_f := f_R - f_L;
    StateJump.jump_Ex := Ex_R - Ex_L;
    StateJump.jump_Ey := Ey_R - Ey_L;
    StateJump.jump_Ez := Ez_R - Ez_L;
  |}.

Definition vyStateJumpExprs (UL : State.t) (UR : State.t) : StateJump.t :=
  let f_L := UL.(State.f) in
  let f_R := UR.(State.f) in
  let Ex_L := UL.(State.Ex) in
  let Ex_R := UR.(State.Ex) in
  let Ey_L := UL.(State.Ey) in
  let Ey_R := UR.(State.Ey) in
  let Ez_L := UL.(State.Ez) in
  let Ez_R := UR.(State.Ez) in
  {|
    StateJump.jump_f := f_R - f_L;
    StateJump.jump_Ex := Ex_R - Ex_L;
    StateJump.jump_Ey := Ey_R - Ey_L;
    StateJump.jump_Ez := Ez_R - Ez_L;
  |}.

Definition vzStateJumpExprs (UL : State.t) (UR : State.t) : StateJump.t :=
  let f_L := UL.(State.f) in
  let f_R := UR.(State.f) in
  let Ex_L := UL.(State.Ex) in
  let Ex_R := UR.(State.Ex) in
  let Ey_L := UL.(State.Ey) in
  let Ey_R := UR.(State.Ey) in
  let Ez_L := UL.(State.Ez) in
  let Ez_R := UR.(State.Ez) in
  {|
    StateJump.jump_f := f_R - f_L;
    StateJump.jump_Ex := Ex_R - Ex_L;
    StateJump.jump_Ey := Ey_R - Ey_L;
    StateJump.jump_Ez := Ez_R - Ez_L;
  |}.

Definition stateJumps (UL : State.t) (UR : State.t) : StateJumps4D.t :=
  {|
    StateJumps4D.xStateJump := xStateJumpExprs UL UR;
    StateJumps4D.vxStateJump := vxStateJumpExprs UL UR;
    StateJumps4D.vyStateJump := vyStateJumpExprs UL UR;
    StateJumps4D.vzStateJump := vzStateJumpExprs UL UR;
  |}.

Module WaveSum.
    Record t := mk {
          wave_sum_f : R;
  wave_sum_Ex : R;
  wave_sum_Ey : R;
  wave_sum_Ez : R;
    }.
End WaveSum.

Module WaveSums4D.
    Record t := mk {
          xWaveSum : WaveSum.t;
  vxWaveSum : WaveSum.t;
  vyWaveSum : WaveSum.t;
  vzWaveSum : WaveSum.t;
    }.
End WaveSums4D.

Definition xWaveSumExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveSum.t :=
  {|
    WaveSum.wave_sum_f := (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_f) + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_f);
    WaveSum.wave_sum_Ex := (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ex) + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ex);
    WaveSum.wave_sum_Ey := (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ey) + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ey);
    WaveSum.wave_sum_Ez := (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ez) + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ez)
  |}.

Definition vxWaveSumExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveSum.t :=
  {|
    WaveSum.wave_sum_f := (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_f) + (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_f);
    WaveSum.wave_sum_Ex := (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ex) + (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ex);
    WaveSum.wave_sum_Ey := (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ey) + (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ey);
    WaveSum.wave_sum_Ez := (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ez) + (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ez)
  |}.

Definition vyWaveSumExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveSum.t :=
  {|
    WaveSum.wave_sum_f := (vyWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_f) + (vyWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_f);
    WaveSum.wave_sum_Ex := (vyWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ex) + (vyWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ex);
    WaveSum.wave_sum_Ey := (vyWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ey) + (vyWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ey);
    WaveSum.wave_sum_Ez := (vyWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ez) + (vyWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ez)
  |}.

Definition vzWaveSumExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveSum.t :=
  {|
    WaveSum.wave_sum_f := (vzWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_f) + (vzWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_f);
    WaveSum.wave_sum_Ex := (vzWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ex) + (vzWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ex);
    WaveSum.wave_sum_Ey := (vzWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ey) + (vzWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ey);
    WaveSum.wave_sum_Ez := (vzWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ez) + (vzWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ez)
  |}.

Definition waveSums (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveSums4D.t :=
  {|
    WaveSums4D.xWaveSum := xWaveSumExprs CL CR UL UR P;
    WaveSums4D.vxWaveSum := vxWaveSumExprs CL CR UL UR P;
    WaveSums4D.vyWaveSum := vyWaveSumExprs CL CR UL UR P;
    WaveSums4D.vzWaveSum := vzWaveSumExprs CL CR UL UR P;
  |}.

Theorem xWaveJumpCondition (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) :
    ((xStateJumpExprs UL UR).(StateJump.jump_f) = (xWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_f)) /\
    ((xStateJumpExprs UL UR).(StateJump.jump_Ex) = (xWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Ex)) /\
    ((xStateJumpExprs UL UR).(StateJump.jump_Ey) = (xWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Ey)) /\
    ((xStateJumpExprs UL UR).(StateJump.jump_Ez) = (xWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Ez)).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Theorem vxWaveJumpCondition (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) :
    ((vxStateJumpExprs UL UR).(StateJump.jump_f) = (vxWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_f)) /\
    ((vxStateJumpExprs UL UR).(StateJump.jump_Ex) = (vxWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Ex)) /\
    ((vxStateJumpExprs UL UR).(StateJump.jump_Ey) = (vxWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Ey)) /\
    ((vxStateJumpExprs UL UR).(StateJump.jump_Ez) = (vxWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Ez)).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Theorem vyWaveJumpCondition (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) :
    ((vyStateJumpExprs UL UR).(StateJump.jump_f) = (vyWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_f)) /\
    ((vyStateJumpExprs UL UR).(StateJump.jump_Ex) = (vyWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Ex)) /\
    ((vyStateJumpExprs UL UR).(StateJump.jump_Ey) = (vyWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Ey)) /\
    ((vyStateJumpExprs UL UR).(StateJump.jump_Ez) = (vyWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Ez)).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Theorem vzWaveJumpCondition (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) :
    ((vzStateJumpExprs UL UR).(StateJump.jump_f) = (vzWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_f)) /\
    ((vzStateJumpExprs UL UR).(StateJump.jump_Ex) = (vzWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Ex)) /\
    ((vzStateJumpExprs UL UR).(StateJump.jump_Ey) = (vzWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Ey)) /\
    ((vzStateJumpExprs UL UR).(StateJump.jump_Ez) = (vzWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Ez)).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Module SpeedFamily.
    Record t := mk {
          speed1 : R;
  speed2 : R;
    }.
End SpeedFamily.

Module Speeds4D.
    Record t := mk {
          xSpeedFamily : SpeedFamily.t;
  vxSpeedFamily : SpeedFamily.t;
  vySpeedFamily : SpeedFamily.t;
  vzSpeedFamily : SpeedFamily.t;
    }.
End Speeds4D.

Definition xSpeedFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : SpeedFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let vx_L := CL.(Coordinates.vx) in
  let vx_R := CR.(Coordinates.vx) in
  let vy_L := CL.(Coordinates.vy) in
  let vy_R := CR.(Coordinates.vy) in
  let vz_L := CL.(Coordinates.vz) in
  let vz_R := CR.(Coordinates.vz) in
  let f_L := UL.(State.f) in
  let f_R := UR.(State.f) in
  let Ex_L := UL.(State.Ex) in
  let Ex_R := UR.(State.Ex) in
  let Ey_L := UL.(State.Ey) in
  let Ey_R := UR.(State.Ey) in
  let Ez_L := UL.(State.Ez) in
  let Ez_R := UR.(State.Ez) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let expr1 := (Rmax (Rabs vx_L) (Rabs vx_R)) in
  let expr2 := (Rmax (Rabs ((q * Ex_L) / m)) (Rabs ((q * Ex_R) / m))) in
  let expr3 := (Rmax (Rabs ((q * Ey_L) / m)) (Rabs ((q * Ey_R) / m))) in
  let expr4 := (Rmax (Rabs ((q * Ez_L) / m)) (Rabs ((q * Ez_R) / m))) in
  {|
    SpeedFamily.speed1 := (-(expr1));
    SpeedFamily.speed2 := expr1;
  |}.

Definition vxSpeedFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : SpeedFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let vx_L := CL.(Coordinates.vx) in
  let vx_R := CR.(Coordinates.vx) in
  let vy_L := CL.(Coordinates.vy) in
  let vy_R := CR.(Coordinates.vy) in
  let vz_L := CL.(Coordinates.vz) in
  let vz_R := CR.(Coordinates.vz) in
  let f_L := UL.(State.f) in
  let f_R := UR.(State.f) in
  let Ex_L := UL.(State.Ex) in
  let Ex_R := UR.(State.Ex) in
  let Ey_L := UL.(State.Ey) in
  let Ey_R := UR.(State.Ey) in
  let Ez_L := UL.(State.Ez) in
  let Ez_R := UR.(State.Ez) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let expr1 := (Rmax (Rabs vx_L) (Rabs vx_R)) in
  let expr2 := (Rmax (Rabs ((q * Ex_L) / m)) (Rabs ((q * Ex_R) / m))) in
  let expr3 := (Rmax (Rabs ((q * Ey_L) / m)) (Rabs ((q * Ey_R) / m))) in
  let expr4 := (Rmax (Rabs ((q * Ez_L) / m)) (Rabs ((q * Ez_R) / m))) in
  {|
    SpeedFamily.speed1 := (-(expr2));
    SpeedFamily.speed2 := expr2;
  |}.

Definition vySpeedFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : SpeedFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let vx_L := CL.(Coordinates.vx) in
  let vx_R := CR.(Coordinates.vx) in
  let vy_L := CL.(Coordinates.vy) in
  let vy_R := CR.(Coordinates.vy) in
  let vz_L := CL.(Coordinates.vz) in
  let vz_R := CR.(Coordinates.vz) in
  let f_L := UL.(State.f) in
  let f_R := UR.(State.f) in
  let Ex_L := UL.(State.Ex) in
  let Ex_R := UR.(State.Ex) in
  let Ey_L := UL.(State.Ey) in
  let Ey_R := UR.(State.Ey) in
  let Ez_L := UL.(State.Ez) in
  let Ez_R := UR.(State.Ez) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let expr1 := (Rmax (Rabs vx_L) (Rabs vx_R)) in
  let expr2 := (Rmax (Rabs ((q * Ex_L) / m)) (Rabs ((q * Ex_R) / m))) in
  let expr3 := (Rmax (Rabs ((q * Ey_L) / m)) (Rabs ((q * Ey_R) / m))) in
  let expr4 := (Rmax (Rabs ((q * Ez_L) / m)) (Rabs ((q * Ez_R) / m))) in
  {|
    SpeedFamily.speed1 := (-(expr3));
    SpeedFamily.speed2 := expr3;
  |}.

Definition vzSpeedFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : SpeedFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let vx_L := CL.(Coordinates.vx) in
  let vx_R := CR.(Coordinates.vx) in
  let vy_L := CL.(Coordinates.vy) in
  let vy_R := CR.(Coordinates.vy) in
  let vz_L := CL.(Coordinates.vz) in
  let vz_R := CR.(Coordinates.vz) in
  let f_L := UL.(State.f) in
  let f_R := UR.(State.f) in
  let Ex_L := UL.(State.Ex) in
  let Ex_R := UR.(State.Ex) in
  let Ey_L := UL.(State.Ey) in
  let Ey_R := UR.(State.Ey) in
  let Ez_L := UL.(State.Ez) in
  let Ez_R := UR.(State.Ez) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let expr1 := (Rmax (Rabs vx_L) (Rabs vx_R)) in
  let expr2 := (Rmax (Rabs ((q * Ex_L) / m)) (Rabs ((q * Ex_R) / m))) in
  let expr3 := (Rmax (Rabs ((q * Ey_L) / m)) (Rabs ((q * Ey_R) / m))) in
  let expr4 := (Rmax (Rabs ((q * Ez_L) / m)) (Rabs ((q * Ez_R) / m))) in
  {|
    SpeedFamily.speed1 := (-(expr4));
    SpeedFamily.speed2 := expr4;
  |}.

Definition speeds (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Speeds4D.t :=
  {|
    Speeds4D.xSpeedFamily := xSpeedFamilyExprs CL CR UL UR P;
    Speeds4D.vxSpeedFamily := vxSpeedFamilyExprs CL CR UL UR P;
    Speeds4D.vySpeedFamily := vySpeedFamilyExprs CL CR UL UR P;
    Speeds4D.vzSpeedFamily := vzSpeedFamilyExprs CL CR UL UR P;
  |}.

Module Fluctuation.
    Record t := mk {
          fluctuation_f : R;
  fluctuation_Ex : R;
  fluctuation_Ey : R;
  fluctuation_Ez : R;
    }.
End Fluctuation.

Module Fluctuations4D.
    Record t := mk {
          xFluctuation : Fluctuation.t;
  vxFluctuation : Fluctuation.t;
  vyFluctuation : Fluctuation.t;
  vzFluctuation : Fluctuation.t;
    }.
End Fluctuations4D.

Definition xLeftFluctuationExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuation.t :=
  {|
    Fluctuation.fluctuation_f := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_f) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_f) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Ex := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ex) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ex) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Ey := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ey) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ey) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Ez := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ez) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ez) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0)
  |}.

Definition vxLeftFluctuationExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuation.t :=
  {|
    Fluctuation.fluctuation_f := 
      (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_f) * (Rmin (vxSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_f) * (Rmin (vxSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Ex := 
      (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ex) * (Rmin (vxSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ex) * (Rmin (vxSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Ey := 
      (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ey) * (Rmin (vxSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ey) * (Rmin (vxSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Ez := 
      (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ez) * (Rmin (vxSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ez) * (Rmin (vxSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0)
  |}.

Definition vyLeftFluctuationExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuation.t :=
  {|
    Fluctuation.fluctuation_f := 
      (vyWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_f) * (Rmin (vySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (vyWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_f) * (Rmin (vySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Ex := 
      (vyWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ex) * (Rmin (vySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (vyWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ex) * (Rmin (vySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Ey := 
      (vyWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ey) * (Rmin (vySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (vyWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ey) * (Rmin (vySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Ez := 
      (vyWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ez) * (Rmin (vySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (vyWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ez) * (Rmin (vySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0)
  |}.

Definition vzLeftFluctuationExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuation.t :=
  {|
    Fluctuation.fluctuation_f := 
      (vzWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_f) * (Rmin (vzSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (vzWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_f) * (Rmin (vzSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Ex := 
      (vzWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ex) * (Rmin (vzSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (vzWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ex) * (Rmin (vzSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Ey := 
      (vzWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ey) * (Rmin (vzSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (vzWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ey) * (Rmin (vzSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Ez := 
      (vzWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ez) * (Rmin (vzSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (vzWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ez) * (Rmin (vzSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0)
  |}.

Definition xRightFluctuationExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuation.t :=
  {|
    Fluctuation.fluctuation_f := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_f) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_f) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Ex := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ex) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ex) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Ey := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ey) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ey) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Ez := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ez) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ez) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0)
  |}.

Definition vxRightFluctuationExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuation.t :=
  {|
    Fluctuation.fluctuation_f := 
      (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_f) * (Rmax (vxSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_f) * (Rmax (vxSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Ex := 
      (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ex) * (Rmax (vxSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ex) * (Rmax (vxSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Ey := 
      (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ey) * (Rmax (vxSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ey) * (Rmax (vxSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Ez := 
      (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ez) * (Rmax (vxSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ez) * (Rmax (vxSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0)
  |}.

Definition vyRightFluctuationExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuation.t :=
  {|
    Fluctuation.fluctuation_f := 
      (vyWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_f) * (Rmax (vySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (vyWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_f) * (Rmax (vySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Ex := 
      (vyWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ex) * (Rmax (vySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (vyWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ex) * (Rmax (vySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Ey := 
      (vyWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ey) * (Rmax (vySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (vyWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ey) * (Rmax (vySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Ez := 
      (vyWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ez) * (Rmax (vySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (vyWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ez) * (Rmax (vySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0)
  |}.

Definition vzRightFluctuationExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuation.t :=
  {|
    Fluctuation.fluctuation_f := 
      (vzWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_f) * (Rmax (vzSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (vzWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_f) * (Rmax (vzSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Ex := 
      (vzWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ex) * (Rmax (vzSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (vzWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ex) * (Rmax (vzSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Ey := 
      (vzWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ey) * (Rmax (vzSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (vzWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ey) * (Rmax (vzSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Ez := 
      (vzWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ez) * (Rmax (vzSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (vzWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ez) * (Rmax (vzSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0)
  |}.

Definition leftFluctuations (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuations4D.t :=
  {|
    Fluctuations4D.xFluctuation := xLeftFluctuationExprs CL CR UL UR P;
    Fluctuations4D.vxFluctuation := vxLeftFluctuationExprs CL CR UL UR P;
    Fluctuations4D.vyFluctuation := vyLeftFluctuationExprs CL CR UL UR P;
    Fluctuations4D.vzFluctuation := vzLeftFluctuationExprs CL CR UL UR P;
  |}.

Definition rightFluctuations (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuations4D.t :=
  {|
    Fluctuations4D.xFluctuation := xRightFluctuationExprs CL CR UL UR P;
    Fluctuations4D.vxFluctuation := vxRightFluctuationExprs CL CR UL UR P;
    Fluctuations4D.vyFluctuation := vyRightFluctuationExprs CL CR UL UR P;
    Fluctuations4D.vzFluctuation := vzRightFluctuationExprs CL CR UL UR P;
  |}.

Theorem xLeftFluctuationsConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((xLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_f)) = 0 /\
    ((xLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ex)) = 0 /\
    ((xLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ey)) = 0 /\
    ((xLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ez)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Theorem vxLeftFluctuationsConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((vxLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_f)) = 0 /\
    ((vxLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ex)) = 0 /\
    ((vxLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ey)) = 0 /\
    ((vxLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ez)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Theorem vyLeftFluctuationsConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((vyLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_f)) = 0 /\
    ((vyLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ex)) = 0 /\
    ((vyLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ey)) = 0 /\
    ((vyLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ez)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Theorem vzLeftFluctuationsConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((vzLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_f)) = 0 /\
    ((vzLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ex)) = 0 /\
    ((vzLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ey)) = 0 /\
    ((vzLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ez)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Theorem xRightFluctuationsConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((xRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_f)) = 0 /\
    ((xRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ex)) = 0 /\
    ((xRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ey)) = 0 /\
    ((xRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ez)) = 0.
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Theorem vxRightFluctuationsConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((vxRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_f)) = 0 /\
    ((vxRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ex)) = 0 /\
    ((vxRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ey)) = 0 /\
    ((vxRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ez)) = 0.
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Theorem vyRightFluctuationsConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((vyRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_f)) = 0 /\
    ((vyRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ex)) = 0 /\
    ((vyRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ey)) = 0 /\
    ((vyRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ez)) = 0.
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Theorem vzRightFluctuationsConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((vzRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_f)) = 0 /\
    ((vzRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ex)) = 0 /\
    ((vzRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ey)) = 0 /\
    ((vzRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ez)) = 0.
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Module FluxJump.
    Record t := mk {
          flux_jump_f : R;
  flux_jump_Ex : R;
  flux_jump_Ey : R;
  flux_jump_Ez : R;
    }.
End FluxJump.

Module FluxJumps4D.
    Record t := mk {
          xFluxJump : FluxJump.t;
  vxFluxJump : FluxJump.t;
  vyFluxJump : FluxJump.t;
  vzFluxJump : FluxJump.t;
    }.
End FluxJumps4D.

Definition xFluxJumpExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluxJump.t :=
  {|
    FluxJump.flux_jump_f := (xFluxExprs CR P UR).(Flux.flux_f) - (xFluxExprs CL P UL).(Flux.flux_f);
    FluxJump.flux_jump_Ex := (xFluxExprs CR P UR).(Flux.flux_Ex) - (xFluxExprs CL P UL).(Flux.flux_Ex);
    FluxJump.flux_jump_Ey := (xFluxExprs CR P UR).(Flux.flux_Ey) - (xFluxExprs CL P UL).(Flux.flux_Ey);
    FluxJump.flux_jump_Ez := (xFluxExprs CR P UR).(Flux.flux_Ez) - (xFluxExprs CL P UL).(Flux.flux_Ez)
  |}.

Definition vxFluxJumpExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluxJump.t :=
  {|
    FluxJump.flux_jump_f := (vxFluxExprs CR P UR).(Flux.flux_f) - (vxFluxExprs CL P UL).(Flux.flux_f);
    FluxJump.flux_jump_Ex := (vxFluxExprs CR P UR).(Flux.flux_Ex) - (vxFluxExprs CL P UL).(Flux.flux_Ex);
    FluxJump.flux_jump_Ey := (vxFluxExprs CR P UR).(Flux.flux_Ey) - (vxFluxExprs CL P UL).(Flux.flux_Ey);
    FluxJump.flux_jump_Ez := (vxFluxExprs CR P UR).(Flux.flux_Ez) - (vxFluxExprs CL P UL).(Flux.flux_Ez)
  |}.

Definition vyFluxJumpExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluxJump.t :=
  {|
    FluxJump.flux_jump_f := (vyFluxExprs CR P UR).(Flux.flux_f) - (vyFluxExprs CL P UL).(Flux.flux_f);
    FluxJump.flux_jump_Ex := (vyFluxExprs CR P UR).(Flux.flux_Ex) - (vyFluxExprs CL P UL).(Flux.flux_Ex);
    FluxJump.flux_jump_Ey := (vyFluxExprs CR P UR).(Flux.flux_Ey) - (vyFluxExprs CL P UL).(Flux.flux_Ey);
    FluxJump.flux_jump_Ez := (vyFluxExprs CR P UR).(Flux.flux_Ez) - (vyFluxExprs CL P UL).(Flux.flux_Ez)
  |}.

Definition vzFluxJumpExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluxJump.t :=
  {|
    FluxJump.flux_jump_f := (vzFluxExprs CR P UR).(Flux.flux_f) - (vzFluxExprs CL P UL).(Flux.flux_f);
    FluxJump.flux_jump_Ex := (vzFluxExprs CR P UR).(Flux.flux_Ex) - (vzFluxExprs CL P UL).(Flux.flux_Ex);
    FluxJump.flux_jump_Ey := (vzFluxExprs CR P UR).(Flux.flux_Ey) - (vzFluxExprs CL P UL).(Flux.flux_Ey);
    FluxJump.flux_jump_Ez := (vzFluxExprs CR P UR).(Flux.flux_Ez) - (vzFluxExprs CL P UL).(Flux.flux_Ez)
  |}.

Definition fluxJumps (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t): FluxJumps4D.t :=
  {|
    FluxJumps4D.xFluxJump := xFluxJumpExprs CL CR UL UR P;
    FluxJumps4D.vxFluxJump := vxFluxJumpExprs CL CR UL UR P;
    FluxJumps4D.vyFluxJump := vyFluxJumpExprs CL CR UL UR P;
    FluxJumps4D.vzFluxJump := vzFluxJumpExprs CL CR UL UR P;
  |}.

Module FluctuationSum.
    Record t := mk {
          fluctuation_sum_f : R;
  fluctuation_sum_Ex : R;
  fluctuation_sum_Ey : R;
  fluctuation_sum_Ez : R;
    }.
End FluctuationSum.

Module FluctuationSums4D.
    Record t := mk {
          xFluctuationSum : FluctuationSum.t;
  vxFluctuationSum : FluctuationSum.t;
  vyFluctuationSum : FluctuationSum.t;
  vzFluctuationSum : FluctuationSum.t;
    }.
End FluctuationSums4D.

Definition xFluctuationSumExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluctuationSum.t :=
  {|
    FluctuationSum.fluctuation_sum_f := (xLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_f) + (xRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_f);
    FluctuationSum.fluctuation_sum_Ex := (xLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ex) + (xRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ex);
    FluctuationSum.fluctuation_sum_Ey := (xLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ey) + (xRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ey);
    FluctuationSum.fluctuation_sum_Ez := (xLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ez) + (xRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ez)
  |}.

Definition vxFluctuationSumExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluctuationSum.t :=
  {|
    FluctuationSum.fluctuation_sum_f := (vxLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_f) + (vxRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_f);
    FluctuationSum.fluctuation_sum_Ex := (vxLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ex) + (vxRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ex);
    FluctuationSum.fluctuation_sum_Ey := (vxLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ey) + (vxRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ey);
    FluctuationSum.fluctuation_sum_Ez := (vxLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ez) + (vxRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ez)
  |}.

Definition vyFluctuationSumExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluctuationSum.t :=
  {|
    FluctuationSum.fluctuation_sum_f := (vyLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_f) + (vyRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_f);
    FluctuationSum.fluctuation_sum_Ex := (vyLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ex) + (vyRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ex);
    FluctuationSum.fluctuation_sum_Ey := (vyLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ey) + (vyRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ey);
    FluctuationSum.fluctuation_sum_Ez := (vyLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ez) + (vyRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ez)
  |}.

Definition vzFluctuationSumExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluctuationSum.t :=
  {|
    FluctuationSum.fluctuation_sum_f := (vzLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_f) + (vzRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_f);
    FluctuationSum.fluctuation_sum_Ex := (vzLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ex) + (vzRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ex);
    FluctuationSum.fluctuation_sum_Ey := (vzLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ey) + (vzRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ey);
    FluctuationSum.fluctuation_sum_Ez := (vzLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ez) + (vzRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ez)
  |}.

Definition fluctuationSums (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluctuationSums4D.t :=
  {|
    FluctuationSums4D.xFluctuationSum := xFluctuationSumExprs CL CR UL UR P;
    FluctuationSums4D.vxFluctuationSum := vxFluctuationSumExprs CL CR UL UR P;
    FluctuationSums4D.vyFluctuationSum := vyFluctuationSumExprs CL CR UL UR P;
    FluctuationSums4D.vzFluctuationSum := vzFluctuationSumExprs CL CR UL UR P;
  |}.

Lemma two_wave_flux_jump (sL sR J F w1 w2 : R) :
  sR - sL <> 0 ->
  w1 = (1 / 2) * J + ((1 / 2) * ((sL + sR) * J) - F) / (sR - sL) ->
  w2 = (1 / 2) * J - ((1 / 2) * ((sL + sR) * J) - F) / (sR - sL) ->
  F = w1 * sL + w2 * sR.
Proof. intros gap -> ->. field. exact gap. Qed.

Lemma Rinv_sym_gap (a : R) : / (a - - a) = (1 / 2) * / a.
Proof.
  replace (a - - a) with (2 * a) by ring.
  rewrite Rinv_mult. f_equal. field.
Qed.

Theorem xFluxConservative (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) (SpeedGapNondegenerate : (
      let x_L := CL.(Coordinates.x) in
      let x_R := CR.(Coordinates.x) in
      let vx_L := CL.(Coordinates.vx) in
      let vx_R := CR.(Coordinates.vx) in
      let vy_L := CL.(Coordinates.vy) in
      let vy_R := CR.(Coordinates.vy) in
      let vz_L := CL.(Coordinates.vz) in
      let vz_R := CR.(Coordinates.vz) in
      let f_L := UL.(State.f) in
      let f_R := UR.(State.f) in
      let Ex_L := UL.(State.Ex) in
      let Ex_R := UR.(State.Ex) in
      let Ey_L := UL.(State.Ey) in
      let Ey_R := UR.(State.Ey) in
      let Ez_L := UL.(State.Ez) in
      let Ez_R := UR.(State.Ez) in
      let q := P.(Parameters.q) in
      let m := P.(Parameters.m) in
      let expr1 := (Rmax (Rabs vx_L) (Rabs vx_R)) in
      let expr2 := (Rmax (Rabs ((q * Ex_L) / m)) (Rabs ((q * Ex_R) / m))) in
      let expr3 := (Rmax (Rabs ((q * Ey_L) / m)) (Rabs ((q * Ey_R) / m))) in
      let expr4 := (Rmax (Rabs ((q * Ez_L) / m)) (Rabs ((q * Ez_R) / m))) in
      (expr1 - (-(expr1)) <> 0))) :    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_f) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_f)) /\
    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Ex) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Ex)) /\
    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Ey) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Ey)) /\
    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Ez) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Ez)).
Proof.
  set (sL := (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1));
  set (sR := (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2));
  assert (gap : (sR - sL <> 0)) by exact SpeedGapNondegenerate;
  assert (fluctuationSum : forall w1 w2 : R,
            w1 * Rmin sL 0 + w2 * Rmin sR 0 + (w1 * Rmax sL 0 + w2 * Rmax sR 0) = w1 * sL + w2 * sR) by (
            intros w1 w2;
            replace (Rmin sL 0) with (sL - Rmax sL 0) by (unfold Rmin, Rmax; destruct (Rle_dec sL 0); lra);
            replace (Rmin sR 0) with (sR - Rmax sR 0) by (unfold Rmin, Rmax; destruct (Rle_dec sR 0); lra);
            ring).
  repeat match goal with |- _  /\ _ => split end;
    [ transitivity ((xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_f) * sL + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_f) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_f (xStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_f Fluctuation.fluctuation_f];
                    rewrite <- (fluctuationSum (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_f) (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_f));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ex) * sL + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ex) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Ex (xStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Ex Fluctuation.fluctuation_Ex];
                    rewrite <- (fluctuationSum (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ex) (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ex));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ey) * sL + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ey) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Ey (xStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Ey Fluctuation.fluctuation_Ey];
                    rewrite <- (fluctuationSum (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ey) (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ey));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ez) * sL + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ez) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Ez (xStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Ez Fluctuation.fluctuation_Ez];
                    rewrite <- (fluctuationSum (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ez) (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ez));
                    fold sL; fold sR; reflexivity ]
 ].
Qed.

Theorem vxFluxConservative (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) (SpeedGapNondegenerate : (
      let x_L := CL.(Coordinates.x) in
      let x_R := CR.(Coordinates.x) in
      let vx_L := CL.(Coordinates.vx) in
      let vx_R := CR.(Coordinates.vx) in
      let vy_L := CL.(Coordinates.vy) in
      let vy_R := CR.(Coordinates.vy) in
      let vz_L := CL.(Coordinates.vz) in
      let vz_R := CR.(Coordinates.vz) in
      let f_L := UL.(State.f) in
      let f_R := UR.(State.f) in
      let Ex_L := UL.(State.Ex) in
      let Ex_R := UR.(State.Ex) in
      let Ey_L := UL.(State.Ey) in
      let Ey_R := UR.(State.Ey) in
      let Ez_L := UL.(State.Ez) in
      let Ez_R := UR.(State.Ez) in
      let q := P.(Parameters.q) in
      let m := P.(Parameters.m) in
      let expr1 := (Rmax (Rabs vx_L) (Rabs vx_R)) in
      let expr2 := (Rmax (Rabs ((q * Ex_L) / m)) (Rabs ((q * Ex_R) / m))) in
      let expr3 := (Rmax (Rabs ((q * Ey_L) / m)) (Rabs ((q * Ey_R) / m))) in
      let expr4 := (Rmax (Rabs ((q * Ez_L) / m)) (Rabs ((q * Ez_R) / m))) in
      (expr2 - (-(expr2)) <> 0))) :    ((vxFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_f) = (vxFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_f)) /\
    ((vxFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Ex) = (vxFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Ex)) /\
    ((vxFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Ey) = (vxFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Ey)) /\
    ((vxFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Ez) = (vxFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Ez)).
Proof.
  set (sL := (vxSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1));
  set (sR := (vxSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2));
  assert (gap : (sR - sL <> 0)) by exact SpeedGapNondegenerate;
  assert (fluctuationSum : forall w1 w2 : R,
            w1 * Rmin sL 0 + w2 * Rmin sR 0 + (w1 * Rmax sL 0 + w2 * Rmax sR 0) = w1 * sL + w2 * sR) by (
            intros w1 w2;
            replace (Rmin sL 0) with (sL - Rmax sL 0) by (unfold Rmin, Rmax; destruct (Rle_dec sL 0); lra);
            replace (Rmin sR 0) with (sR - Rmax sR 0) by (unfold Rmin, Rmax; destruct (Rle_dec sR 0); lra);
            ring).
  repeat match goal with |- _  /\ _ => split end;
    [ transitivity ((vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_f) * sL + (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_f) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_f (vxStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold vxFluctuationSumExprs, vxLeftFluctuationExprs, vxRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_f Fluctuation.fluctuation_f];
                    rewrite <- (fluctuationSum (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_f) (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_f));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ex) * sL + (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ex) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Ex (vxStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold vxFluctuationSumExprs, vxLeftFluctuationExprs, vxRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Ex Fluctuation.fluctuation_Ex];
                    rewrite <- (fluctuationSum (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ex) (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ex));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ey) * sL + (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ey) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Ey (vxStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold vxFluctuationSumExprs, vxLeftFluctuationExprs, vxRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Ey Fluctuation.fluctuation_Ey];
                    rewrite <- (fluctuationSum (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ey) (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ey));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ez) * sL + (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ez) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Ez (vxStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold vxFluctuationSumExprs, vxLeftFluctuationExprs, vxRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Ez Fluctuation.fluctuation_Ez];
                    rewrite <- (fluctuationSum (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ez) (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ez));
                    fold sL; fold sR; reflexivity ]
 ].
Qed.

Theorem vyFluxConservative (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) (SpeedGapNondegenerate : (
      let x_L := CL.(Coordinates.x) in
      let x_R := CR.(Coordinates.x) in
      let vx_L := CL.(Coordinates.vx) in
      let vx_R := CR.(Coordinates.vx) in
      let vy_L := CL.(Coordinates.vy) in
      let vy_R := CR.(Coordinates.vy) in
      let vz_L := CL.(Coordinates.vz) in
      let vz_R := CR.(Coordinates.vz) in
      let f_L := UL.(State.f) in
      let f_R := UR.(State.f) in
      let Ex_L := UL.(State.Ex) in
      let Ex_R := UR.(State.Ex) in
      let Ey_L := UL.(State.Ey) in
      let Ey_R := UR.(State.Ey) in
      let Ez_L := UL.(State.Ez) in
      let Ez_R := UR.(State.Ez) in
      let q := P.(Parameters.q) in
      let m := P.(Parameters.m) in
      let expr1 := (Rmax (Rabs vx_L) (Rabs vx_R)) in
      let expr2 := (Rmax (Rabs ((q * Ex_L) / m)) (Rabs ((q * Ex_R) / m))) in
      let expr3 := (Rmax (Rabs ((q * Ey_L) / m)) (Rabs ((q * Ey_R) / m))) in
      let expr4 := (Rmax (Rabs ((q * Ez_L) / m)) (Rabs ((q * Ez_R) / m))) in
      (expr3 - (-(expr3)) <> 0))) :    ((vyFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_f) = (vyFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_f)) /\
    ((vyFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Ex) = (vyFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Ex)) /\
    ((vyFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Ey) = (vyFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Ey)) /\
    ((vyFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Ez) = (vyFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Ez)).
Proof.
  set (sL := (vySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1));
  set (sR := (vySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2));
  assert (gap : (sR - sL <> 0)) by exact SpeedGapNondegenerate;
  assert (fluctuationSum : forall w1 w2 : R,
            w1 * Rmin sL 0 + w2 * Rmin sR 0 + (w1 * Rmax sL 0 + w2 * Rmax sR 0) = w1 * sL + w2 * sR) by (
            intros w1 w2;
            replace (Rmin sL 0) with (sL - Rmax sL 0) by (unfold Rmin, Rmax; destruct (Rle_dec sL 0); lra);
            replace (Rmin sR 0) with (sR - Rmax sR 0) by (unfold Rmin, Rmax; destruct (Rle_dec sR 0); lra);
            ring).
  repeat match goal with |- _  /\ _ => split end;
    [ transitivity ((vyWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_f) * sL + (vyWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_f) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_f (vyStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold vyFluctuationSumExprs, vyLeftFluctuationExprs, vyRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_f Fluctuation.fluctuation_f];
                    rewrite <- (fluctuationSum (vyWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_f) (vyWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_f));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((vyWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ex) * sL + (vyWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ex) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Ex (vyStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold vyFluctuationSumExprs, vyLeftFluctuationExprs, vyRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Ex Fluctuation.fluctuation_Ex];
                    rewrite <- (fluctuationSum (vyWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ex) (vyWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ex));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((vyWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ey) * sL + (vyWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ey) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Ey (vyStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold vyFluctuationSumExprs, vyLeftFluctuationExprs, vyRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Ey Fluctuation.fluctuation_Ey];
                    rewrite <- (fluctuationSum (vyWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ey) (vyWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ey));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((vyWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ez) * sL + (vyWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ez) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Ez (vyStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold vyFluctuationSumExprs, vyLeftFluctuationExprs, vyRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Ez Fluctuation.fluctuation_Ez];
                    rewrite <- (fluctuationSum (vyWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ez) (vyWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ez));
                    fold sL; fold sR; reflexivity ]
 ].
Qed.

Theorem vzFluxConservative (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) (SpeedGapNondegenerate : (
      let x_L := CL.(Coordinates.x) in
      let x_R := CR.(Coordinates.x) in
      let vx_L := CL.(Coordinates.vx) in
      let vx_R := CR.(Coordinates.vx) in
      let vy_L := CL.(Coordinates.vy) in
      let vy_R := CR.(Coordinates.vy) in
      let vz_L := CL.(Coordinates.vz) in
      let vz_R := CR.(Coordinates.vz) in
      let f_L := UL.(State.f) in
      let f_R := UR.(State.f) in
      let Ex_L := UL.(State.Ex) in
      let Ex_R := UR.(State.Ex) in
      let Ey_L := UL.(State.Ey) in
      let Ey_R := UR.(State.Ey) in
      let Ez_L := UL.(State.Ez) in
      let Ez_R := UR.(State.Ez) in
      let q := P.(Parameters.q) in
      let m := P.(Parameters.m) in
      let expr1 := (Rmax (Rabs vx_L) (Rabs vx_R)) in
      let expr2 := (Rmax (Rabs ((q * Ex_L) / m)) (Rabs ((q * Ex_R) / m))) in
      let expr3 := (Rmax (Rabs ((q * Ey_L) / m)) (Rabs ((q * Ey_R) / m))) in
      let expr4 := (Rmax (Rabs ((q * Ez_L) / m)) (Rabs ((q * Ez_R) / m))) in
      (expr4 - (-(expr4)) <> 0))) :    ((vzFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_f) = (vzFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_f)) /\
    ((vzFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Ex) = (vzFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Ex)) /\
    ((vzFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Ey) = (vzFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Ey)) /\
    ((vzFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Ez) = (vzFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Ez)).
Proof.
  set (sL := (vzSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1));
  set (sR := (vzSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2));
  assert (gap : (sR - sL <> 0)) by exact SpeedGapNondegenerate;
  assert (fluctuationSum : forall w1 w2 : R,
            w1 * Rmin sL 0 + w2 * Rmin sR 0 + (w1 * Rmax sL 0 + w2 * Rmax sR 0) = w1 * sL + w2 * sR) by (
            intros w1 w2;
            replace (Rmin sL 0) with (sL - Rmax sL 0) by (unfold Rmin, Rmax; destruct (Rle_dec sL 0); lra);
            replace (Rmin sR 0) with (sR - Rmax sR 0) by (unfold Rmin, Rmax; destruct (Rle_dec sR 0); lra);
            ring).
  repeat match goal with |- _  /\ _ => split end;
    [ transitivity ((vzWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_f) * sL + (vzWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_f) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_f (vzStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold vzFluctuationSumExprs, vzLeftFluctuationExprs, vzRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_f Fluctuation.fluctuation_f];
                    rewrite <- (fluctuationSum (vzWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_f) (vzWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_f));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((vzWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ex) * sL + (vzWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ex) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Ex (vzStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold vzFluctuationSumExprs, vzLeftFluctuationExprs, vzRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Ex Fluctuation.fluctuation_Ex];
                    rewrite <- (fluctuationSum (vzWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ex) (vzWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ex));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((vzWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ey) * sL + (vzWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ey) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Ey (vzStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold vzFluctuationSumExprs, vzLeftFluctuationExprs, vzRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Ey Fluctuation.fluctuation_Ey];
                    rewrite <- (fluctuationSum (vzWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ey) (vzWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ey));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((vzWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ez) * sL + (vzWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ez) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Ez (vzStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold vzFluctuationSumExprs, vzLeftFluctuationExprs, vzRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Ez Fluctuation.fluctuation_Ez];
                    rewrite <- (fluctuationSum (vzWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ez) (vzWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ez));
                    fold sL; fold sR; reflexivity ]
 ].
Qed.

End es_vlasov_1x3v_lax_friedrichs.

Module es_vlasov_1x3v_minmod.

Import es_vlasov_1x3v.

Module Reconstruction.
    Record t := mk {
          reconstruction_f : R;
  reconstruction_Ex : R;
  reconstruction_Ey : R;
  reconstruction_Ez : R;
    }.
End Reconstruction.

Module Reconstruction4D.
    Record t := mk {
          xReconstruction : Reconstruction.t;
  vxReconstruction : Reconstruction.t;
  vyReconstruction : Reconstruction.t;
  vzReconstruction : Reconstruction.t;
    }.
End Reconstruction4D.

Definition xLeftReconstructionExprs (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) : Reconstruction.t :=
  let x_L := CL.(Coordinates.x) in 
  let x := C.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let vx_L := CL.(Coordinates.vx) in 
  let vx := C.(Coordinates.vx) in
  let vx_R := CR.(Coordinates.vx) in
  let vy_L := CL.(Coordinates.vy) in 
  let vy := C.(Coordinates.vy) in
  let vy_R := CR.(Coordinates.vy) in
  let vz_L := CL.(Coordinates.vz) in 
  let vz := C.(Coordinates.vz) in
  let vz_R := CR.(Coordinates.vz) in
  let f_L := UL.(State.f) in 
  let f := U.(State.f) in
  let f_R := UR.(State.f) in
  let Ex_L := UL.(State.Ex) in 
  let Ex := U.(State.Ex) in
  let Ex_R := UR.(State.Ex) in
  let Ey_L := UL.(State.Ey) in 
  let Ey := U.(State.Ey) in
  let Ey_R := UR.(State.Ey) in
  let Ez_L := UL.(State.Ez) in 
  let Ez := U.(State.Ez) in
  let Ez_R := UR.(State.Ez) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  {|
    Reconstruction.reconstruction_f := (f - ((1 / 2 : R) * ((Rmax 0 (Rmin (f - f_L) (f_R - f))) + (Rmin 0 (Rmax (f -
      f_L) (f_R - f))))));
    Reconstruction.reconstruction_Ex := (Ex - ((1 / 2 : R) * ((Rmax 0 (Rmin (Ex - Ex_L) (Ex_R - Ex))) + (Rmin 0 (Rmax
      (Ex - Ex_L) (Ex_R - Ex))))));
    Reconstruction.reconstruction_Ey := (Ey - ((1 / 2 : R) * ((Rmax 0 (Rmin (Ey - Ey_L) (Ey_R - Ey))) + (Rmin 0 (Rmax
      (Ey - Ey_L) (Ey_R - Ey))))));
    Reconstruction.reconstruction_Ez := (Ez - ((1 / 2 : R) * ((Rmax 0 (Rmin (Ez - Ez_L) (Ez_R - Ez))) + (Rmin 0 (Rmax
      (Ez - Ez_L) (Ez_R - Ez))))))
  |}.

Definition vxLeftReconstructionExprs (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) : Reconstruction.t :=
  let x_L := CL.(Coordinates.x) in 
  let x := C.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let vx_L := CL.(Coordinates.vx) in 
  let vx := C.(Coordinates.vx) in
  let vx_R := CR.(Coordinates.vx) in
  let vy_L := CL.(Coordinates.vy) in 
  let vy := C.(Coordinates.vy) in
  let vy_R := CR.(Coordinates.vy) in
  let vz_L := CL.(Coordinates.vz) in 
  let vz := C.(Coordinates.vz) in
  let vz_R := CR.(Coordinates.vz) in
  let f_L := UL.(State.f) in 
  let f := U.(State.f) in
  let f_R := UR.(State.f) in
  let Ex_L := UL.(State.Ex) in 
  let Ex := U.(State.Ex) in
  let Ex_R := UR.(State.Ex) in
  let Ey_L := UL.(State.Ey) in 
  let Ey := U.(State.Ey) in
  let Ey_R := UR.(State.Ey) in
  let Ez_L := UL.(State.Ez) in 
  let Ez := U.(State.Ez) in
  let Ez_R := UR.(State.Ez) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  {|
    Reconstruction.reconstruction_f := (f - ((1 / 2 : R) * ((Rmax 0 (Rmin (f - f_L) (f_R - f))) + (Rmin 0 (Rmax (f -
      f_L) (f_R - f))))));
    Reconstruction.reconstruction_Ex := (Ex - ((1 / 2 : R) * ((Rmax 0 (Rmin (Ex - Ex_L) (Ex_R - Ex))) + (Rmin 0 (Rmax
      (Ex - Ex_L) (Ex_R - Ex))))));
    Reconstruction.reconstruction_Ey := (Ey - ((1 / 2 : R) * ((Rmax 0 (Rmin (Ey - Ey_L) (Ey_R - Ey))) + (Rmin 0 (Rmax
      (Ey - Ey_L) (Ey_R - Ey))))));
    Reconstruction.reconstruction_Ez := (Ez - ((1 / 2 : R) * ((Rmax 0 (Rmin (Ez - Ez_L) (Ez_R - Ez))) + (Rmin 0 (Rmax
      (Ez - Ez_L) (Ez_R - Ez))))))
  |}.

Definition vyLeftReconstructionExprs (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) : Reconstruction.t :=
  let x_L := CL.(Coordinates.x) in 
  let x := C.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let vx_L := CL.(Coordinates.vx) in 
  let vx := C.(Coordinates.vx) in
  let vx_R := CR.(Coordinates.vx) in
  let vy_L := CL.(Coordinates.vy) in 
  let vy := C.(Coordinates.vy) in
  let vy_R := CR.(Coordinates.vy) in
  let vz_L := CL.(Coordinates.vz) in 
  let vz := C.(Coordinates.vz) in
  let vz_R := CR.(Coordinates.vz) in
  let f_L := UL.(State.f) in 
  let f := U.(State.f) in
  let f_R := UR.(State.f) in
  let Ex_L := UL.(State.Ex) in 
  let Ex := U.(State.Ex) in
  let Ex_R := UR.(State.Ex) in
  let Ey_L := UL.(State.Ey) in 
  let Ey := U.(State.Ey) in
  let Ey_R := UR.(State.Ey) in
  let Ez_L := UL.(State.Ez) in 
  let Ez := U.(State.Ez) in
  let Ez_R := UR.(State.Ez) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  {|
    Reconstruction.reconstruction_f := (f - ((1 / 2 : R) * ((Rmax 0 (Rmin (f - f_L) (f_R - f))) + (Rmin 0 (Rmax (f -
      f_L) (f_R - f))))));
    Reconstruction.reconstruction_Ex := (Ex - ((1 / 2 : R) * ((Rmax 0 (Rmin (Ex - Ex_L) (Ex_R - Ex))) + (Rmin 0 (Rmax
      (Ex - Ex_L) (Ex_R - Ex))))));
    Reconstruction.reconstruction_Ey := (Ey - ((1 / 2 : R) * ((Rmax 0 (Rmin (Ey - Ey_L) (Ey_R - Ey))) + (Rmin 0 (Rmax
      (Ey - Ey_L) (Ey_R - Ey))))));
    Reconstruction.reconstruction_Ez := (Ez - ((1 / 2 : R) * ((Rmax 0 (Rmin (Ez - Ez_L) (Ez_R - Ez))) + (Rmin 0 (Rmax
      (Ez - Ez_L) (Ez_R - Ez))))))
  |}.

Definition vzLeftReconstructionExprs (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) : Reconstruction.t :=
  let x_L := CL.(Coordinates.x) in 
  let x := C.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let vx_L := CL.(Coordinates.vx) in 
  let vx := C.(Coordinates.vx) in
  let vx_R := CR.(Coordinates.vx) in
  let vy_L := CL.(Coordinates.vy) in 
  let vy := C.(Coordinates.vy) in
  let vy_R := CR.(Coordinates.vy) in
  let vz_L := CL.(Coordinates.vz) in 
  let vz := C.(Coordinates.vz) in
  let vz_R := CR.(Coordinates.vz) in
  let f_L := UL.(State.f) in 
  let f := U.(State.f) in
  let f_R := UR.(State.f) in
  let Ex_L := UL.(State.Ex) in 
  let Ex := U.(State.Ex) in
  let Ex_R := UR.(State.Ex) in
  let Ey_L := UL.(State.Ey) in 
  let Ey := U.(State.Ey) in
  let Ey_R := UR.(State.Ey) in
  let Ez_L := UL.(State.Ez) in 
  let Ez := U.(State.Ez) in
  let Ez_R := UR.(State.Ez) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  {|
    Reconstruction.reconstruction_f := (f - ((1 / 2 : R) * ((Rmax 0 (Rmin (f - f_L) (f_R - f))) + (Rmin 0 (Rmax (f -
      f_L) (f_R - f))))));
    Reconstruction.reconstruction_Ex := (Ex - ((1 / 2 : R) * ((Rmax 0 (Rmin (Ex - Ex_L) (Ex_R - Ex))) + (Rmin 0 (Rmax
      (Ex - Ex_L) (Ex_R - Ex))))));
    Reconstruction.reconstruction_Ey := (Ey - ((1 / 2 : R) * ((Rmax 0 (Rmin (Ey - Ey_L) (Ey_R - Ey))) + (Rmin 0 (Rmax
      (Ey - Ey_L) (Ey_R - Ey))))));
    Reconstruction.reconstruction_Ez := (Ez - ((1 / 2 : R) * ((Rmax 0 (Rmin (Ez - Ez_L) (Ez_R - Ez))) + (Rmin 0 (Rmax
      (Ez - Ez_L) (Ez_R - Ez))))))
  |}.

Definition xRightReconstructionExprs (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) : Reconstruction.t :=
  let x_L := CL.(Coordinates.x) in
  let x := C.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let vx_L := CL.(Coordinates.vx) in
  let vx := C.(Coordinates.vx) in
  let vx_R := CR.(Coordinates.vx) in
  let vy_L := CL.(Coordinates.vy) in
  let vy := C.(Coordinates.vy) in
  let vy_R := CR.(Coordinates.vy) in
  let vz_L := CL.(Coordinates.vz) in
  let vz := C.(Coordinates.vz) in
  let vz_R := CR.(Coordinates.vz) in
  let f_L := UL.(State.f) in
  let f := U.(State.f) in 
  let f_R := UR.(State.f) in
  let Ex_L := UL.(State.Ex) in
  let Ex := U.(State.Ex) in 
  let Ex_R := UR.(State.Ex) in
  let Ey_L := UL.(State.Ey) in
  let Ey := U.(State.Ey) in 
  let Ey_R := UR.(State.Ey) in
  let Ez_L := UL.(State.Ez) in
  let Ez := U.(State.Ez) in 
  let Ez_R := UR.(State.Ez) in
  let q := P.(Parameters.q) in 
  let m := P.(Parameters.m) in 
  {|
    Reconstruction.reconstruction_f := (f + ((1 / 2 : R) * ((Rmax 0 (Rmin (f - f_L) (f_R - f))) + (Rmin 0 (Rmax (f -
      f_L) (f_R - f))))));
    Reconstruction.reconstruction_Ex := (Ex + ((1 / 2 : R) * ((Rmax 0 (Rmin (Ex - Ex_L) (Ex_R - Ex))) + (Rmin 0 (Rmax
      (Ex - Ex_L) (Ex_R - Ex))))));
    Reconstruction.reconstruction_Ey := (Ey + ((1 / 2 : R) * ((Rmax 0 (Rmin (Ey - Ey_L) (Ey_R - Ey))) + (Rmin 0 (Rmax
      (Ey - Ey_L) (Ey_R - Ey))))));
    Reconstruction.reconstruction_Ez := (Ez + ((1 / 2 : R) * ((Rmax 0 (Rmin (Ez - Ez_L) (Ez_R - Ez))) + (Rmin 0 (Rmax
      (Ez - Ez_L) (Ez_R - Ez))))))
  |}.

Definition vxRightReconstructionExprs (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) : Reconstruction.t :=
  let x_L := CL.(Coordinates.x) in
  let x := C.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let vx_L := CL.(Coordinates.vx) in
  let vx := C.(Coordinates.vx) in
  let vx_R := CR.(Coordinates.vx) in
  let vy_L := CL.(Coordinates.vy) in
  let vy := C.(Coordinates.vy) in
  let vy_R := CR.(Coordinates.vy) in
  let vz_L := CL.(Coordinates.vz) in
  let vz := C.(Coordinates.vz) in
  let vz_R := CR.(Coordinates.vz) in
  let f_L := UL.(State.f) in
  let f := U.(State.f) in 
  let f_R := UR.(State.f) in
  let Ex_L := UL.(State.Ex) in
  let Ex := U.(State.Ex) in 
  let Ex_R := UR.(State.Ex) in
  let Ey_L := UL.(State.Ey) in
  let Ey := U.(State.Ey) in 
  let Ey_R := UR.(State.Ey) in
  let Ez_L := UL.(State.Ez) in
  let Ez := U.(State.Ez) in 
  let Ez_R := UR.(State.Ez) in
  let q := P.(Parameters.q) in 
  let m := P.(Parameters.m) in 
  {|
    Reconstruction.reconstruction_f := (f + ((1 / 2 : R) * ((Rmax 0 (Rmin (f - f_L) (f_R - f))) + (Rmin 0 (Rmax (f -
      f_L) (f_R - f))))));
    Reconstruction.reconstruction_Ex := (Ex + ((1 / 2 : R) * ((Rmax 0 (Rmin (Ex - Ex_L) (Ex_R - Ex))) + (Rmin 0 (Rmax
      (Ex - Ex_L) (Ex_R - Ex))))));
    Reconstruction.reconstruction_Ey := (Ey + ((1 / 2 : R) * ((Rmax 0 (Rmin (Ey - Ey_L) (Ey_R - Ey))) + (Rmin 0 (Rmax
      (Ey - Ey_L) (Ey_R - Ey))))));
    Reconstruction.reconstruction_Ez := (Ez + ((1 / 2 : R) * ((Rmax 0 (Rmin (Ez - Ez_L) (Ez_R - Ez))) + (Rmin 0 (Rmax
      (Ez - Ez_L) (Ez_R - Ez))))))
  |}.

Definition vyRightReconstructionExprs (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) : Reconstruction.t :=
  let x_L := CL.(Coordinates.x) in
  let x := C.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let vx_L := CL.(Coordinates.vx) in
  let vx := C.(Coordinates.vx) in
  let vx_R := CR.(Coordinates.vx) in
  let vy_L := CL.(Coordinates.vy) in
  let vy := C.(Coordinates.vy) in
  let vy_R := CR.(Coordinates.vy) in
  let vz_L := CL.(Coordinates.vz) in
  let vz := C.(Coordinates.vz) in
  let vz_R := CR.(Coordinates.vz) in
  let f_L := UL.(State.f) in
  let f := U.(State.f) in 
  let f_R := UR.(State.f) in
  let Ex_L := UL.(State.Ex) in
  let Ex := U.(State.Ex) in 
  let Ex_R := UR.(State.Ex) in
  let Ey_L := UL.(State.Ey) in
  let Ey := U.(State.Ey) in 
  let Ey_R := UR.(State.Ey) in
  let Ez_L := UL.(State.Ez) in
  let Ez := U.(State.Ez) in 
  let Ez_R := UR.(State.Ez) in
  let q := P.(Parameters.q) in 
  let m := P.(Parameters.m) in 
  {|
    Reconstruction.reconstruction_f := (f + ((1 / 2 : R) * ((Rmax 0 (Rmin (f - f_L) (f_R - f))) + (Rmin 0 (Rmax (f -
      f_L) (f_R - f))))));
    Reconstruction.reconstruction_Ex := (Ex + ((1 / 2 : R) * ((Rmax 0 (Rmin (Ex - Ex_L) (Ex_R - Ex))) + (Rmin 0 (Rmax
      (Ex - Ex_L) (Ex_R - Ex))))));
    Reconstruction.reconstruction_Ey := (Ey + ((1 / 2 : R) * ((Rmax 0 (Rmin (Ey - Ey_L) (Ey_R - Ey))) + (Rmin 0 (Rmax
      (Ey - Ey_L) (Ey_R - Ey))))));
    Reconstruction.reconstruction_Ez := (Ez + ((1 / 2 : R) * ((Rmax 0 (Rmin (Ez - Ez_L) (Ez_R - Ez))) + (Rmin 0 (Rmax
      (Ez - Ez_L) (Ez_R - Ez))))))
  |}.

Definition vzRightReconstructionExprs (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) : Reconstruction.t :=
  let x_L := CL.(Coordinates.x) in
  let x := C.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let vx_L := CL.(Coordinates.vx) in
  let vx := C.(Coordinates.vx) in
  let vx_R := CR.(Coordinates.vx) in
  let vy_L := CL.(Coordinates.vy) in
  let vy := C.(Coordinates.vy) in
  let vy_R := CR.(Coordinates.vy) in
  let vz_L := CL.(Coordinates.vz) in
  let vz := C.(Coordinates.vz) in
  let vz_R := CR.(Coordinates.vz) in
  let f_L := UL.(State.f) in
  let f := U.(State.f) in 
  let f_R := UR.(State.f) in
  let Ex_L := UL.(State.Ex) in
  let Ex := U.(State.Ex) in 
  let Ex_R := UR.(State.Ex) in
  let Ey_L := UL.(State.Ey) in
  let Ey := U.(State.Ey) in 
  let Ey_R := UR.(State.Ey) in
  let Ez_L := UL.(State.Ez) in
  let Ez := U.(State.Ez) in 
  let Ez_R := UR.(State.Ez) in
  let q := P.(Parameters.q) in 
  let m := P.(Parameters.m) in 
  {|
    Reconstruction.reconstruction_f := (f + ((1 / 2 : R) * ((Rmax 0 (Rmin (f - f_L) (f_R - f))) + (Rmin 0 (Rmax (f -
      f_L) (f_R - f))))));
    Reconstruction.reconstruction_Ex := (Ex + ((1 / 2 : R) * ((Rmax 0 (Rmin (Ex - Ex_L) (Ex_R - Ex))) + (Rmin 0 (Rmax
      (Ex - Ex_L) (Ex_R - Ex))))));
    Reconstruction.reconstruction_Ey := (Ey + ((1 / 2 : R) * ((Rmax 0 (Rmin (Ey - Ey_L) (Ey_R - Ey))) + (Rmin 0 (Rmax
      (Ey - Ey_L) (Ey_R - Ey))))));
    Reconstruction.reconstruction_Ez := (Ez + ((1 / 2 : R) * ((Rmax 0 (Rmin (Ez - Ez_L) (Ez_R - Ez))) + (Rmin 0 (Rmax
      (Ez - Ez_L) (Ez_R - Ez))))))
  |}.

Definition leftReconstruction (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) : Reconstruction4D.t :=
  {|
    Reconstruction4D.xReconstruction := xLeftReconstructionExprs CL C CR UL U UR P;
    Reconstruction4D.vxReconstruction := vxLeftReconstructionExprs CL C CR UL U UR P;
    Reconstruction4D.vyReconstruction := vyLeftReconstructionExprs CL C CR UL U UR P;
    Reconstruction4D.vzReconstruction := vzLeftReconstructionExprs CL C CR UL U UR P;
  |}.

Definition rightReconstruction (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) : Reconstruction4D.t :=
  {|
    Reconstruction4D.xReconstruction := xRightReconstructionExprs CL C CR UL U UR P;
    Reconstruction4D.vxReconstruction := vxRightReconstructionExprs CL C CR UL U UR P;
    Reconstruction4D.vyReconstruction := vyRightReconstructionExprs CL C CR UL U UR P;
    Reconstruction4D.vzReconstruction := vzRightReconstructionExprs CL C CR UL U UR P;
  |}.

Theorem xLeftReconstructionConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((xLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_f)) = U.(State.f) /\
    ((xLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Ex)) = U.(State.Ex) /\
    ((xLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Ey)) = U.(State.Ey) /\
    ((xLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Ez)) = U.(State.Ez).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem vxLeftReconstructionConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((vxLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_f)) = U.(State.f) /\
    ((vxLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Ex)) = U.(State.Ex) /\
    ((vxLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Ey)) = U.(State.Ey) /\
    ((vxLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Ez)) = U.(State.Ez).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem vyLeftReconstructionConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((vyLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_f)) = U.(State.f) /\
    ((vyLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Ex)) = U.(State.Ex) /\
    ((vyLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Ey)) = U.(State.Ey) /\
    ((vyLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Ez)) = U.(State.Ez).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem vzLeftReconstructionConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((vzLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_f)) = U.(State.f) /\
    ((vzLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Ex)) = U.(State.Ex) /\
    ((vzLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Ey)) = U.(State.Ey) /\
    ((vzLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Ez)) = U.(State.Ez).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem xRightReconstructionConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((xRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_f)) = U.(State.f) /\
    ((xRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Ex)) = U.(State.Ex) /\
    ((xRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Ey)) = U.(State.Ey) /\
    ((xRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Ez)) = U.(State.Ez).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem vxRightReconstructionConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((vxRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_f)) = U.(State.f) /\
    ((vxRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Ex)) = U.(State.Ex) /\
    ((vxRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Ey)) = U.(State.Ey) /\
    ((vxRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Ez)) = U.(State.Ez).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem vyRightReconstructionConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((vyRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_f)) = U.(State.f) /\
    ((vyRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Ex)) = U.(State.Ex) /\
    ((vyRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Ey)) = U.(State.Ey) /\
    ((vyRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Ez)) = U.(State.Ez).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem vzRightReconstructionConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((vzRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_f)) = U.(State.f) /\
    ((vzRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Ex)) = U.(State.Ex) /\
    ((vzRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Ey)) = U.(State.Ey) /\
    ((vzRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Ez)) = U.(State.Ez).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem xLeftReconstructionLinearityPreservation (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (U : State.t) (P : Parameters.t) (D : R) :
    let UL : State.t :=
      {|
        State.f := U.(State.f) - D;
        State.Ex := U.(State.Ex) - D;
        State.Ey := U.(State.Ey) - D;
        State.Ez := U.(State.Ez) - D;
      |} in
    let UR : State.t :=
      {|
        State.f := U.(State.f) + D;
        State.Ex := U.(State.Ex) + D;
        State.Ey := U.(State.Ey) + D;
        State.Ez := U.(State.Ez) + D;
      |} in
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_f)) = U.(State.f) - ((1 / 2) * D) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ex)) = U.(State.Ex) - ((1 / 2) * D) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ey)) = U.(State.Ey) - ((1 / 2) * D) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ez)) = U.(State.Ez) - ((1 / 2) * D).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem vxLeftReconstructionLinearityPreservation (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (U : State.t) (P : Parameters.t) (D : R) :
    let UL : State.t :=
      {|
        State.f := U.(State.f) - D;
        State.Ex := U.(State.Ex) - D;
        State.Ey := U.(State.Ey) - D;
        State.Ez := U.(State.Ez) - D;
      |} in
    let UR : State.t :=
      {|
        State.f := U.(State.f) + D;
        State.Ex := U.(State.Ex) + D;
        State.Ey := U.(State.Ey) + D;
        State.Ez := U.(State.Ez) + D;
      |} in
    ((vxLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_f)) = U.(State.f) - ((1 / 2) * D) /\
    ((vxLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ex)) = U.(State.Ex) - ((1 / 2) * D) /\
    ((vxLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ey)) = U.(State.Ey) - ((1 / 2) * D) /\
    ((vxLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ez)) = U.(State.Ez) - ((1 / 2) * D).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem vyLeftReconstructionLinearityPreservation (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (U : State.t) (P : Parameters.t) (D : R) :
    let UL : State.t :=
      {|
        State.f := U.(State.f) - D;
        State.Ex := U.(State.Ex) - D;
        State.Ey := U.(State.Ey) - D;
        State.Ez := U.(State.Ez) - D;
      |} in
    let UR : State.t :=
      {|
        State.f := U.(State.f) + D;
        State.Ex := U.(State.Ex) + D;
        State.Ey := U.(State.Ey) + D;
        State.Ez := U.(State.Ez) + D;
      |} in
    ((vyLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_f)) = U.(State.f) - ((1 / 2) * D) /\
    ((vyLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ex)) = U.(State.Ex) - ((1 / 2) * D) /\
    ((vyLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ey)) = U.(State.Ey) - ((1 / 2) * D) /\
    ((vyLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ez)) = U.(State.Ez) - ((1 / 2) * D).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem vzLeftReconstructionLinearityPreservation (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (U : State.t) (P : Parameters.t) (D : R) :
    let UL : State.t :=
      {|
        State.f := U.(State.f) - D;
        State.Ex := U.(State.Ex) - D;
        State.Ey := U.(State.Ey) - D;
        State.Ez := U.(State.Ez) - D;
      |} in
    let UR : State.t :=
      {|
        State.f := U.(State.f) + D;
        State.Ex := U.(State.Ex) + D;
        State.Ey := U.(State.Ey) + D;
        State.Ez := U.(State.Ez) + D;
      |} in
    ((vzLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_f)) = U.(State.f) - ((1 / 2) * D) /\
    ((vzLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ex)) = U.(State.Ex) - ((1 / 2) * D) /\
    ((vzLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ey)) = U.(State.Ey) - ((1 / 2) * D) /\
    ((vzLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ez)) = U.(State.Ez) - ((1 / 2) * D).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem xRightReconstructionLinearityPreservation (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (U : State.t) (P : Parameters.t) (D : R) :
    let UL : State.t :=
      {|
        State.f := U.(State.f) - D;
        State.Ex := U.(State.Ex) - D;
        State.Ey := U.(State.Ey) - D;
        State.Ez := U.(State.Ez) - D;
      |} in
    let UR : State.t :=
      {|
        State.f := U.(State.f) + D;
        State.Ex := U.(State.Ex) + D;
        State.Ey := U.(State.Ey) + D;
        State.Ez := U.(State.Ez) + D;
      |} in
    ((xRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_f)) = U.(State.f) + ((1 / 2) * D) /\
    ((xRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ex)) = U.(State.Ex) + ((1 / 2) * D) /\
    ((xRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ey)) = U.(State.Ey) + ((1 / 2) * D) /\
    ((xRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ez)) = U.(State.Ez) + ((1 / 2) * D).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem vxRightReconstructionLinearityPreservation (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (U : State.t) (P : Parameters.t) (D : R) :
    let UL : State.t :=
      {|
        State.f := U.(State.f) - D;
        State.Ex := U.(State.Ex) - D;
        State.Ey := U.(State.Ey) - D;
        State.Ez := U.(State.Ez) - D;
      |} in
    let UR : State.t :=
      {|
        State.f := U.(State.f) + D;
        State.Ex := U.(State.Ex) + D;
        State.Ey := U.(State.Ey) + D;
        State.Ez := U.(State.Ez) + D;
      |} in
    ((vxRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_f)) = U.(State.f) + ((1 / 2) * D) /\
    ((vxRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ex)) = U.(State.Ex) + ((1 / 2) * D) /\
    ((vxRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ey)) = U.(State.Ey) + ((1 / 2) * D) /\
    ((vxRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ez)) = U.(State.Ez) + ((1 / 2) * D).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem vyRightReconstructionLinearityPreservation (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (U : State.t) (P : Parameters.t) (D : R) :
    let UL : State.t :=
      {|
        State.f := U.(State.f) - D;
        State.Ex := U.(State.Ex) - D;
        State.Ey := U.(State.Ey) - D;
        State.Ez := U.(State.Ez) - D;
      |} in
    let UR : State.t :=
      {|
        State.f := U.(State.f) + D;
        State.Ex := U.(State.Ex) + D;
        State.Ey := U.(State.Ey) + D;
        State.Ez := U.(State.Ez) + D;
      |} in
    ((vyRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_f)) = U.(State.f) + ((1 / 2) * D) /\
    ((vyRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ex)) = U.(State.Ex) + ((1 / 2) * D) /\
    ((vyRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ey)) = U.(State.Ey) + ((1 / 2) * D) /\
    ((vyRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ez)) = U.(State.Ez) + ((1 / 2) * D).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem vzRightReconstructionLinearityPreservation (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (U : State.t) (P : Parameters.t) (D : R) :
    let UL : State.t :=
      {|
        State.f := U.(State.f) - D;
        State.Ex := U.(State.Ex) - D;
        State.Ey := U.(State.Ey) - D;
        State.Ez := U.(State.Ez) - D;
      |} in
    let UR : State.t :=
      {|
        State.f := U.(State.f) + D;
        State.Ex := U.(State.Ex) + D;
        State.Ey := U.(State.Ey) + D;
        State.Ez := U.(State.Ez) + D;
      |} in
    ((vzRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_f)) = U.(State.f) + ((1 / 2) * D) /\
    ((vzRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ex)) = U.(State.Ex) + ((1 / 2) * D) /\
    ((vzRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ey)) = U.(State.Ey) + ((1 / 2) * D) /\
    ((vzRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ez)) = U.(State.Ez) + ((1 / 2) * D).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem xReconstructionSymmetric (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) :
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_f)) = ((xRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_f)) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ex)) = ((xRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Ex)) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ey)) = ((xRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Ey)) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ez)) = ((xRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Ez)).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem vxReconstructionSymmetric (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) :
    ((vxLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_f)) = ((vxRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_f)) /\
    ((vxLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ex)) = ((vxRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Ex)) /\
    ((vxLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ey)) = ((vxRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Ey)) /\
    ((vxLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ez)) = ((vxRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Ez)).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem vyReconstructionSymmetric (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) :
    ((vyLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_f)) = ((vyRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_f)) /\
    ((vyLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ex)) = ((vyRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Ex)) /\
    ((vyLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ey)) = ((vyRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Ey)) /\
    ((vyLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ez)) = ((vyRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Ez)).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem vzReconstructionSymmetric (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) :
    ((vzLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_f)) = ((vzRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_f)) /\
    ((vzLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ex)) = ((vzRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Ex)) /\
    ((vzLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ey)) = ((vzRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Ey)) /\
    ((vzLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ez)) = ((vzRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Ez)).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

End es_vlasov_1x3v_minmod.

Module es_vlasov_1x3v_ssp_rk3.

Import es_vlasov_1x3v.

Module Stage.
    Record t := mk {
        stage_f : R;
  stage_Ex : R;
  stage_Ey : R;
  stage_Ez : R;
    }.
End Stage.

Module StageFamily.
    Record t := mk {
        stage1 : Stage.t;
  stage2 : Stage.t;
  stage3 : Stage.t;
    }.
End StageFamily.

Module Stages4D.
    Record t := mk {
        xStageFamily : StageFamily.t;
  vxStageFamily : StageFamily.t;
  vyStageFamily : StageFamily.t;
  vzStageFamily : StageFamily.t;
  sourceStageFamily : StageFamily.t;
    }.
End Stages4D.

Definition xStageFamilyExprs (C0 : Coordinates.t) (C1 : Coordinates.t) (C2 : Coordinates.t)
    (U0 : State.t) (U1 : State.t) (U2 : State.t) (U0_RHS : State.t) (U1_RHS : State.t) (U2_RHS : State.t)
    (P : Parameters.t) (dt : R) : StageFamily.t :=  let x0 := C0.(Coordinates.x) in
  let x1 := C1.(Coordinates.x) in
  let x2 := C2.(Coordinates.x) in
  let vx0 := C0.(Coordinates.vx) in
  let vx1 := C1.(Coordinates.vx) in
  let vx2 := C2.(Coordinates.vx) in
  let vy0 := C0.(Coordinates.vy) in
  let vy1 := C1.(Coordinates.vy) in
  let vy2 := C2.(Coordinates.vy) in
  let vz0 := C0.(Coordinates.vz) in
  let vz1 := C1.(Coordinates.vz) in
  let vz2 := C2.(Coordinates.vz) in
  let f0 := U0.(State.f) in
  let f1 := U1.(State.f) in
  let f2 := U2.(State.f) in
  let Ex0 := U0.(State.Ex) in
  let Ex1 := U1.(State.Ex) in
  let Ex2 := U2.(State.Ex) in
  let Ey0 := U0.(State.Ey) in
  let Ey1 := U1.(State.Ey) in
  let Ey2 := U2.(State.Ey) in
  let Ez0 := U0.(State.Ez) in
  let Ez1 := U1.(State.Ez) in
  let Ez2 := U2.(State.Ez) in
  let f0_rhs := U0_RHS.(State.f) in
  let f1_rhs := U1_RHS.(State.f) in
  let f2_rhs := U2_RHS.(State.f) in
  let Ex0_rhs := U0_RHS.(State.Ex) in
  let Ex1_rhs := U1_RHS.(State.Ex) in
  let Ex2_rhs := U2_RHS.(State.Ex) in
  let Ey0_rhs := U0_RHS.(State.Ey) in
  let Ey1_rhs := U1_RHS.(State.Ey) in
  let Ey2_rhs := U2_RHS.(State.Ey) in
  let Ez0_rhs := U0_RHS.(State.Ez) in
  let Ez1_rhs := U1_RHS.(State.Ez) in
  let Ez2_rhs := U2_RHS.(State.Ez) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  {|
    StageFamily.stage1 :=
      {|
        Stage.stage_f := (f0 + (dt * f0_rhs));
        Stage.stage_Ex := (Ex0 + (dt * Ex0_rhs));
        Stage.stage_Ey := (Ey0 + (dt * Ey0_rhs));
        Stage.stage_Ez := (Ez0 + (dt * Ez0_rhs));
      |};
    StageFamily.stage2 :=
      {|
        Stage.stage_f := (((3 / 4 : R) * f0) + ((1 / 4 : R) * (f1 + (dt * f1_rhs))));
        Stage.stage_Ex := (((3 / 4 : R) * Ex0) + ((1 / 4 : R) * (Ex1 + (dt * Ex1_rhs))));
        Stage.stage_Ey := (((3 / 4 : R) * Ey0) + ((1 / 4 : R) * (Ey1 + (dt * Ey1_rhs))));
        Stage.stage_Ez := (((3 / 4 : R) * Ez0) + ((1 / 4 : R) * (Ez1 + (dt * Ez1_rhs))));
      |};
    StageFamily.stage3 :=
      {|
        Stage.stage_f := (((1 / 3) * f0) + ((2 / 3) * (f2 + (dt * f2_rhs))));
        Stage.stage_Ex := (((1 / 3) * Ex0) + ((2 / 3) * (Ex2 + (dt * Ex2_rhs))));
        Stage.stage_Ey := (((1 / 3) * Ey0) + ((2 / 3) * (Ey2 + (dt * Ey2_rhs))));
        Stage.stage_Ez := (((1 / 3) * Ez0) + ((2 / 3) * (Ez2 + (dt * Ez2_rhs))));
      |};
  |}.

Definition vxStageFamilyExprs (C0 : Coordinates.t) (C1 : Coordinates.t) (C2 : Coordinates.t)
    (U0 : State.t) (U1 : State.t) (U2 : State.t) (U0_RHS : State.t) (U1_RHS : State.t) (U2_RHS : State.t)
    (P : Parameters.t) (dt : R) : StageFamily.t :=  let x0 := C0.(Coordinates.x) in
  let x1 := C1.(Coordinates.x) in
  let x2 := C2.(Coordinates.x) in
  let vx0 := C0.(Coordinates.vx) in
  let vx1 := C1.(Coordinates.vx) in
  let vx2 := C2.(Coordinates.vx) in
  let vy0 := C0.(Coordinates.vy) in
  let vy1 := C1.(Coordinates.vy) in
  let vy2 := C2.(Coordinates.vy) in
  let vz0 := C0.(Coordinates.vz) in
  let vz1 := C1.(Coordinates.vz) in
  let vz2 := C2.(Coordinates.vz) in
  let f0 := U0.(State.f) in
  let f1 := U1.(State.f) in
  let f2 := U2.(State.f) in
  let Ex0 := U0.(State.Ex) in
  let Ex1 := U1.(State.Ex) in
  let Ex2 := U2.(State.Ex) in
  let Ey0 := U0.(State.Ey) in
  let Ey1 := U1.(State.Ey) in
  let Ey2 := U2.(State.Ey) in
  let Ez0 := U0.(State.Ez) in
  let Ez1 := U1.(State.Ez) in
  let Ez2 := U2.(State.Ez) in
  let f0_rhs := U0_RHS.(State.f) in
  let f1_rhs := U1_RHS.(State.f) in
  let f2_rhs := U2_RHS.(State.f) in
  let Ex0_rhs := U0_RHS.(State.Ex) in
  let Ex1_rhs := U1_RHS.(State.Ex) in
  let Ex2_rhs := U2_RHS.(State.Ex) in
  let Ey0_rhs := U0_RHS.(State.Ey) in
  let Ey1_rhs := U1_RHS.(State.Ey) in
  let Ey2_rhs := U2_RHS.(State.Ey) in
  let Ez0_rhs := U0_RHS.(State.Ez) in
  let Ez1_rhs := U1_RHS.(State.Ez) in
  let Ez2_rhs := U2_RHS.(State.Ez) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  {|
    StageFamily.stage1 :=
      {|
        Stage.stage_f := (f0 + (dt * f0_rhs));
        Stage.stage_Ex := (Ex0 + (dt * Ex0_rhs));
        Stage.stage_Ey := (Ey0 + (dt * Ey0_rhs));
        Stage.stage_Ez := (Ez0 + (dt * Ez0_rhs));
      |};
    StageFamily.stage2 :=
      {|
        Stage.stage_f := (((3 / 4 : R) * f0) + ((1 / 4 : R) * (f1 + (dt * f1_rhs))));
        Stage.stage_Ex := (((3 / 4 : R) * Ex0) + ((1 / 4 : R) * (Ex1 + (dt * Ex1_rhs))));
        Stage.stage_Ey := (((3 / 4 : R) * Ey0) + ((1 / 4 : R) * (Ey1 + (dt * Ey1_rhs))));
        Stage.stage_Ez := (((3 / 4 : R) * Ez0) + ((1 / 4 : R) * (Ez1 + (dt * Ez1_rhs))));
      |};
    StageFamily.stage3 :=
      {|
        Stage.stage_f := (((1 / 3) * f0) + ((2 / 3) * (f2 + (dt * f2_rhs))));
        Stage.stage_Ex := (((1 / 3) * Ex0) + ((2 / 3) * (Ex2 + (dt * Ex2_rhs))));
        Stage.stage_Ey := (((1 / 3) * Ey0) + ((2 / 3) * (Ey2 + (dt * Ey2_rhs))));
        Stage.stage_Ez := (((1 / 3) * Ez0) + ((2 / 3) * (Ez2 + (dt * Ez2_rhs))));
      |};
  |}.

Definition vyStageFamilyExprs (C0 : Coordinates.t) (C1 : Coordinates.t) (C2 : Coordinates.t)
    (U0 : State.t) (U1 : State.t) (U2 : State.t) (U0_RHS : State.t) (U1_RHS : State.t) (U2_RHS : State.t)
    (P : Parameters.t) (dt : R) : StageFamily.t :=  let x0 := C0.(Coordinates.x) in
  let x1 := C1.(Coordinates.x) in
  let x2 := C2.(Coordinates.x) in
  let vx0 := C0.(Coordinates.vx) in
  let vx1 := C1.(Coordinates.vx) in
  let vx2 := C2.(Coordinates.vx) in
  let vy0 := C0.(Coordinates.vy) in
  let vy1 := C1.(Coordinates.vy) in
  let vy2 := C2.(Coordinates.vy) in
  let vz0 := C0.(Coordinates.vz) in
  let vz1 := C1.(Coordinates.vz) in
  let vz2 := C2.(Coordinates.vz) in
  let f0 := U0.(State.f) in
  let f1 := U1.(State.f) in
  let f2 := U2.(State.f) in
  let Ex0 := U0.(State.Ex) in
  let Ex1 := U1.(State.Ex) in
  let Ex2 := U2.(State.Ex) in
  let Ey0 := U0.(State.Ey) in
  let Ey1 := U1.(State.Ey) in
  let Ey2 := U2.(State.Ey) in
  let Ez0 := U0.(State.Ez) in
  let Ez1 := U1.(State.Ez) in
  let Ez2 := U2.(State.Ez) in
  let f0_rhs := U0_RHS.(State.f) in
  let f1_rhs := U1_RHS.(State.f) in
  let f2_rhs := U2_RHS.(State.f) in
  let Ex0_rhs := U0_RHS.(State.Ex) in
  let Ex1_rhs := U1_RHS.(State.Ex) in
  let Ex2_rhs := U2_RHS.(State.Ex) in
  let Ey0_rhs := U0_RHS.(State.Ey) in
  let Ey1_rhs := U1_RHS.(State.Ey) in
  let Ey2_rhs := U2_RHS.(State.Ey) in
  let Ez0_rhs := U0_RHS.(State.Ez) in
  let Ez1_rhs := U1_RHS.(State.Ez) in
  let Ez2_rhs := U2_RHS.(State.Ez) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  {|
    StageFamily.stage1 :=
      {|
        Stage.stage_f := (f0 + (dt * f0_rhs));
        Stage.stage_Ex := (Ex0 + (dt * Ex0_rhs));
        Stage.stage_Ey := (Ey0 + (dt * Ey0_rhs));
        Stage.stage_Ez := (Ez0 + (dt * Ez0_rhs));
      |};
    StageFamily.stage2 :=
      {|
        Stage.stage_f := (((3 / 4 : R) * f0) + ((1 / 4 : R) * (f1 + (dt * f1_rhs))));
        Stage.stage_Ex := (((3 / 4 : R) * Ex0) + ((1 / 4 : R) * (Ex1 + (dt * Ex1_rhs))));
        Stage.stage_Ey := (((3 / 4 : R) * Ey0) + ((1 / 4 : R) * (Ey1 + (dt * Ey1_rhs))));
        Stage.stage_Ez := (((3 / 4 : R) * Ez0) + ((1 / 4 : R) * (Ez1 + (dt * Ez1_rhs))));
      |};
    StageFamily.stage3 :=
      {|
        Stage.stage_f := (((1 / 3) * f0) + ((2 / 3) * (f2 + (dt * f2_rhs))));
        Stage.stage_Ex := (((1 / 3) * Ex0) + ((2 / 3) * (Ex2 + (dt * Ex2_rhs))));
        Stage.stage_Ey := (((1 / 3) * Ey0) + ((2 / 3) * (Ey2 + (dt * Ey2_rhs))));
        Stage.stage_Ez := (((1 / 3) * Ez0) + ((2 / 3) * (Ez2 + (dt * Ez2_rhs))));
      |};
  |}.

Definition vzStageFamilyExprs (C0 : Coordinates.t) (C1 : Coordinates.t) (C2 : Coordinates.t)
    (U0 : State.t) (U1 : State.t) (U2 : State.t) (U0_RHS : State.t) (U1_RHS : State.t) (U2_RHS : State.t)
    (P : Parameters.t) (dt : R) : StageFamily.t :=  let x0 := C0.(Coordinates.x) in
  let x1 := C1.(Coordinates.x) in
  let x2 := C2.(Coordinates.x) in
  let vx0 := C0.(Coordinates.vx) in
  let vx1 := C1.(Coordinates.vx) in
  let vx2 := C2.(Coordinates.vx) in
  let vy0 := C0.(Coordinates.vy) in
  let vy1 := C1.(Coordinates.vy) in
  let vy2 := C2.(Coordinates.vy) in
  let vz0 := C0.(Coordinates.vz) in
  let vz1 := C1.(Coordinates.vz) in
  let vz2 := C2.(Coordinates.vz) in
  let f0 := U0.(State.f) in
  let f1 := U1.(State.f) in
  let f2 := U2.(State.f) in
  let Ex0 := U0.(State.Ex) in
  let Ex1 := U1.(State.Ex) in
  let Ex2 := U2.(State.Ex) in
  let Ey0 := U0.(State.Ey) in
  let Ey1 := U1.(State.Ey) in
  let Ey2 := U2.(State.Ey) in
  let Ez0 := U0.(State.Ez) in
  let Ez1 := U1.(State.Ez) in
  let Ez2 := U2.(State.Ez) in
  let f0_rhs := U0_RHS.(State.f) in
  let f1_rhs := U1_RHS.(State.f) in
  let f2_rhs := U2_RHS.(State.f) in
  let Ex0_rhs := U0_RHS.(State.Ex) in
  let Ex1_rhs := U1_RHS.(State.Ex) in
  let Ex2_rhs := U2_RHS.(State.Ex) in
  let Ey0_rhs := U0_RHS.(State.Ey) in
  let Ey1_rhs := U1_RHS.(State.Ey) in
  let Ey2_rhs := U2_RHS.(State.Ey) in
  let Ez0_rhs := U0_RHS.(State.Ez) in
  let Ez1_rhs := U1_RHS.(State.Ez) in
  let Ez2_rhs := U2_RHS.(State.Ez) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  {|
    StageFamily.stage1 :=
      {|
        Stage.stage_f := (f0 + (dt * f0_rhs));
        Stage.stage_Ex := (Ex0 + (dt * Ex0_rhs));
        Stage.stage_Ey := (Ey0 + (dt * Ey0_rhs));
        Stage.stage_Ez := (Ez0 + (dt * Ez0_rhs));
      |};
    StageFamily.stage2 :=
      {|
        Stage.stage_f := (((3 / 4 : R) * f0) + ((1 / 4 : R) * (f1 + (dt * f1_rhs))));
        Stage.stage_Ex := (((3 / 4 : R) * Ex0) + ((1 / 4 : R) * (Ex1 + (dt * Ex1_rhs))));
        Stage.stage_Ey := (((3 / 4 : R) * Ey0) + ((1 / 4 : R) * (Ey1 + (dt * Ey1_rhs))));
        Stage.stage_Ez := (((3 / 4 : R) * Ez0) + ((1 / 4 : R) * (Ez1 + (dt * Ez1_rhs))));
      |};
    StageFamily.stage3 :=
      {|
        Stage.stage_f := (((1 / 3) * f0) + ((2 / 3) * (f2 + (dt * f2_rhs))));
        Stage.stage_Ex := (((1 / 3) * Ex0) + ((2 / 3) * (Ex2 + (dt * Ex2_rhs))));
        Stage.stage_Ey := (((1 / 3) * Ey0) + ((2 / 3) * (Ey2 + (dt * Ey2_rhs))));
        Stage.stage_Ez := (((1 / 3) * Ez0) + ((2 / 3) * (Ez2 + (dt * Ez2_rhs))));
      |};
  |}.

Definition sourceStageFamilyExprs (C0 : Coordinates.t) (C1 : Coordinates.t) (C2 : Coordinates.t)
    (U0 : State.t) (U1 : State.t) (U2 : State.t) (U0_RHS : State.t) (U1_RHS : State.t) (U2_RHS : State.t)
    (P : Parameters.t) (dt : R) : StageFamily.t :=  let x0 := C0.(Coordinates.x) in
  let x1 := C1.(Coordinates.x) in
  let x2 := C2.(Coordinates.x) in
  let vx0 := C0.(Coordinates.vx) in
  let vx1 := C1.(Coordinates.vx) in
  let vx2 := C2.(Coordinates.vx) in
  let vy0 := C0.(Coordinates.vy) in
  let vy1 := C1.(Coordinates.vy) in
  let vy2 := C2.(Coordinates.vy) in
  let vz0 := C0.(Coordinates.vz) in
  let vz1 := C1.(Coordinates.vz) in
  let vz2 := C2.(Coordinates.vz) in
  let f0 := U0.(State.f) in
  let f1 := U1.(State.f) in
  let f2 := U2.(State.f) in
  let Ex0 := U0.(State.Ex) in
  let Ex1 := U1.(State.Ex) in
  let Ex2 := U2.(State.Ex) in
  let Ey0 := U0.(State.Ey) in
  let Ey1 := U1.(State.Ey) in
  let Ey2 := U2.(State.Ey) in
  let Ez0 := U0.(State.Ez) in
  let Ez1 := U1.(State.Ez) in
  let Ez2 := U2.(State.Ez) in
  let f0_rhs := U0_RHS.(State.f) in
  let f1_rhs := U1_RHS.(State.f) in
  let f2_rhs := U2_RHS.(State.f) in
  let Ex0_rhs := U0_RHS.(State.Ex) in
  let Ex1_rhs := U1_RHS.(State.Ex) in
  let Ex2_rhs := U2_RHS.(State.Ex) in
  let Ey0_rhs := U0_RHS.(State.Ey) in
  let Ey1_rhs := U1_RHS.(State.Ey) in
  let Ey2_rhs := U2_RHS.(State.Ey) in
  let Ez0_rhs := U0_RHS.(State.Ez) in
  let Ez1_rhs := U1_RHS.(State.Ez) in
  let Ez2_rhs := U2_RHS.(State.Ez) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  {|
    StageFamily.stage1 :=
      {|
        Stage.stage_f := (f0 + (dt * f0_rhs));
        Stage.stage_Ex := (Ex0 + (dt * Ex0_rhs));
        Stage.stage_Ey := (Ey0 + (dt * Ey0_rhs));
        Stage.stage_Ez := (Ez0 + (dt * Ez0_rhs));
      |};
    StageFamily.stage2 :=
      {|
        Stage.stage_f := (((3 / 4 : R) * f0) + ((1 / 4 : R) * (f1 + (dt * f1_rhs))));
        Stage.stage_Ex := (((3 / 4 : R) * Ex0) + ((1 / 4 : R) * (Ex1 + (dt * Ex1_rhs))));
        Stage.stage_Ey := (((3 / 4 : R) * Ey0) + ((1 / 4 : R) * (Ey1 + (dt * Ey1_rhs))));
        Stage.stage_Ez := (((3 / 4 : R) * Ez0) + ((1 / 4 : R) * (Ez1 + (dt * Ez1_rhs))));
      |};
    StageFamily.stage3 :=
      {|
        Stage.stage_f := (((1 / 3) * f0) + ((2 / 3) * (f2 + (dt * f2_rhs))));
        Stage.stage_Ex := (((1 / 3) * Ex0) + ((2 / 3) * (Ex2 + (dt * Ex2_rhs))));
        Stage.stage_Ey := (((1 / 3) * Ey0) + ((2 / 3) * (Ey2 + (dt * Ey2_rhs))));
        Stage.stage_Ez := (((1 / 3) * Ez0) + ((2 / 3) * (Ez2 + (dt * Ez2_rhs))));
      |};
  |}.

Definition stages (C0 : Coordinates.t) (C1 : Coordinates.t) (C2 : Coordinates.t) (U0 : State.t) (U1 : State.t) (U2 : State.t)
    (U0_RHS : State.t) (U1_RHS : State.t) (U2_RHS : State.t)
    (P : Parameters.t) (dt : R) : Stages4D.t :=
  {|
    Stages4D.xStageFamily := xStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt;
    Stages4D.vxStageFamily := vxStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt;
    Stages4D.vyStageFamily := vyStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt;
    Stages4D.vzStageFamily := vzStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt;
    Stages4D.sourceStageFamily := sourceStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt;
  |}.

Theorem xStageConsistency (C : Coordinates.t) (U : State.t) (U_RHS : State.t) (P : Parameters.t) :
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_f)) = U.(State.f) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_f)) = U.(State.f) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_f)) = U.(State.f) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Ez)) = U.(State.Ez) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Ez)) = U.(State.Ez) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Ez)) = U.(State.Ez).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem vxStageConsistency (C : Coordinates.t) (U : State.t) (U_RHS : State.t) (P : Parameters.t) :
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_f)) = U.(State.f) /\
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_f)) = U.(State.f) /\
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_f)) = U.(State.f) /\
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Ez)) = U.(State.Ez) /\
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Ez)) = U.(State.Ez) /\
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Ez)) = U.(State.Ez).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem vyStageConsistency (C : Coordinates.t) (U : State.t) (U_RHS : State.t) (P : Parameters.t) :
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_f)) = U.(State.f) /\
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_f)) = U.(State.f) /\
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_f)) = U.(State.f) /\
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Ez)) = U.(State.Ez) /\
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Ez)) = U.(State.Ez) /\
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Ez)) = U.(State.Ez).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem vzStageConsistency (C : Coordinates.t) (U : State.t) (U_RHS : State.t) (P : Parameters.t) :
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_f)) = U.(State.f) /\
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_f)) = U.(State.f) /\
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_f)) = U.(State.f) /\
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Ez)) = U.(State.Ez) /\
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Ez)) = U.(State.Ez) /\
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Ez)) = U.(State.Ez).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem sourceStageConsistency (C : Coordinates.t) (U : State.t) (U_RHS : State.t) (P : Parameters.t) :
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_f)) = U.(State.f) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_f)) = U.(State.f) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_f)) = U.(State.f) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Ez)) = U.(State.Ez) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Ez)) = U.(State.Ez) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Ez)) = U.(State.Ez).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem xStageEquilibriumPreservation (C : Coordinates.t) (U : State.t) (P : Parameters.t) (dt : R) :
    let U_RHS : State.t :=
      {|
        State.f := 0;
        State.Ex := 0;
        State.Ey := 0;
        State.Ez := 0;
      |} in
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_f)) = U.(State.f) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_f)) = U.(State.f) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_f)) = U.(State.f) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Ez)) = U.(State.Ez) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Ez)) = U.(State.Ez) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Ez)) = U.(State.Ez).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem vxStageEquilibriumPreservation (C : Coordinates.t) (U : State.t) (P : Parameters.t) (dt : R) :
    let U_RHS : State.t :=
      {|
        State.f := 0;
        State.Ex := 0;
        State.Ey := 0;
        State.Ez := 0;
      |} in
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_f)) = U.(State.f) /\
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_f)) = U.(State.f) /\
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_f)) = U.(State.f) /\
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Ez)) = U.(State.Ez) /\
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Ez)) = U.(State.Ez) /\
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Ez)) = U.(State.Ez).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem vyStageEquilibriumPreservation (C : Coordinates.t) (U : State.t) (P : Parameters.t) (dt : R) :
    let U_RHS : State.t :=
      {|
        State.f := 0;
        State.Ex := 0;
        State.Ey := 0;
        State.Ez := 0;
      |} in
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_f)) = U.(State.f) /\
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_f)) = U.(State.f) /\
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_f)) = U.(State.f) /\
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Ez)) = U.(State.Ez) /\
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Ez)) = U.(State.Ez) /\
    ((vyStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Ez)) = U.(State.Ez).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem vzStageEquilibriumPreservation (C : Coordinates.t) (U : State.t) (P : Parameters.t) (dt : R) :
    let U_RHS : State.t :=
      {|
        State.f := 0;
        State.Ex := 0;
        State.Ey := 0;
        State.Ez := 0;
      |} in
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_f)) = U.(State.f) /\
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_f)) = U.(State.f) /\
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_f)) = U.(State.f) /\
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Ez)) = U.(State.Ez) /\
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Ez)) = U.(State.Ez) /\
    ((vzStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Ez)) = U.(State.Ez).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem sourceStageEquilibriumPreservation (C : Coordinates.t) (U : State.t) (P : Parameters.t) (dt : R) :
    let U_RHS : State.t :=
      {|
        State.f := 0;
        State.Ex := 0;
        State.Ey := 0;
        State.Ez := 0;
      |} in
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_f)) = U.(State.f) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_f)) = U.(State.f) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_f)) = U.(State.f) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Ez)) = U.(State.Ez) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Ez)) = U.(State.Ez) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Ez)) = U.(State.Ez).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

End es_vlasov_1x3v_ssp_rk3.