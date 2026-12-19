(* This proof artifact has been transpiled from the output of Lanyon's internal symbolic theorem-prover, 
which implements the axioms of IEEE-754 floating-point arithmetic as detailed in https://arxiv.org/abs/2503.13877. *)

From Stdlib Require Import Reals.
From Stdlib Require Import Lra.
Open Scope R_scope.

Module es_vlasov_1x1v.

Module Coordinates.
    Record t := mk {
          x : R;
  vx : R;
    }.
End Coordinates.

Module State.
    Record t := mk {
          f : R;
  Ex : R;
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
    }.
End Flux.

Module Fluxes2D.
    Record t := mk {
          xFlux : Flux.t;
  vxFlux : Flux.t;
    }.
End Fluxes2D.

Definition xFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Flux.t :=
  let x := C.(Coordinates.x) in
  let vx := C.(Coordinates.vx) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let f := U.(State.f) in
  let Ex := U.(State.Ex) in

  {|
    Flux.flux_f := (vx * f);
    Flux.flux_Ex := 0;
  |}.

Definition vxFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Flux.t :=
  let x := C.(Coordinates.x) in
  let vx := C.(Coordinates.vx) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let f := U.(State.f) in
  let Ex := U.(State.Ex) in

  {|
    Flux.flux_f := (((q * Ex) * f) / m);
    Flux.flux_Ex := 0;
  |}.

Definition fluxes (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Fluxes2D.t :=
  {|
    Fluxes2D.xFlux := xFluxExprs C P U;
    Fluxes2D.vxFlux := vxFluxExprs C P U;
  |}.

Module WaveSpeed.
    Record t := mk {
          mu1 : R;
  mu2 : R;
    }.
End WaveSpeed.

Module WaveSpeedEstimate2D.
    Record t := mk {
          xWaveSpeed : WaveSpeed.t;
  vxWaveSpeed : WaveSpeed.t;
    }.
End WaveSpeedEstimate2D.

Definition xWaveSpeedExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : WaveSpeed.t :=
  let x := C.(Coordinates.x) in
  let vx := C.(Coordinates.vx) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let f := U.(State.f) in
  let Ex := U.(State.Ex) in

  {|
    WaveSpeed.mu1 := vx;
    WaveSpeed.mu2 := 0;
  |}.

Definition vxWaveSpeedExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : WaveSpeed.t :=
  let x := C.(Coordinates.x) in
  let vx := C.(Coordinates.vx) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let f := U.(State.f) in
  let Ex := U.(State.Ex) in

  {|
    WaveSpeed.mu1 := ((q * Ex) / m);
    WaveSpeed.mu2 := 0;
  |}.

Definition wavespeeds (C : Coordinates.t) (P : Parameters.t) (U : State.t) : WaveSpeedEstimate2D.t :=
  {|
    WaveSpeedEstimate2D.xWaveSpeed := xWaveSpeedExprs C P U;
    WaveSpeedEstimate2D.vxWaveSpeed := vxWaveSpeedExprs C P U;
  |}.

Module StateGradient.
    Record t := mk {
          d_f : R;
  d_Ex : R;
    }.
End StateGradient.

Module FluxJacobian.
    Record t := mk {
          flux_f : StateGradient.t;
  flux_Ex : StateGradient.t;
    }.
End FluxJacobian.

Module FluxJacobians2D.
    Record t := mk {
          xFluxJacobian : FluxJacobian.t;
  vxFluxJacobian : FluxJacobian.t;
    }.
End FluxJacobians2D.

Definition xFluxJacobianExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobian.t :=
  let x := C.(Coordinates.x) in
  let vx := C.(Coordinates.vx) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let f := U.(State.f) in
  let Ex := U.(State.Ex) in

  {|
    FluxJacobian.flux_f :=
      {|
        StateGradient.d_f := vx;
        StateGradient.d_Ex := 0;
      |};
    FluxJacobian.flux_Ex :=
      {|
        StateGradient.d_f := 0;
        StateGradient.d_Ex := 0;
      |};
  |}.

Definition vxFluxJacobianExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobian.t :=
  let x := C.(Coordinates.x) in
  let vx := C.(Coordinates.vx) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let f := U.(State.f) in
  let Ex := U.(State.Ex) in
  let expr1 := (m * m) in
  {|
    FluxJacobian.flux_f :=
      {|
        StateGradient.d_f := ((m * (q * Ex)) / expr1);
        StateGradient.d_Ex := ((m * (q * f)) / expr1);
      |};
    FluxJacobian.flux_Ex :=
      {|
        StateGradient.d_f := 0;
        StateGradient.d_Ex := 0;
      |};
  |}.

Definition fluxJacobians (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobians2D.t :=
  {|
    FluxJacobians2D.xFluxJacobian := xFluxJacobianExprs C P U;
    FluxJacobians2D.vxFluxJacobian := vxFluxJacobianExprs C P U;
  |}.

Module FluxJacobianEigen.
    Record t := mk {
          lambda1 : R;
  lambda2 : R;
    }.
End FluxJacobianEigen.

Module FluxJacobianEigendecomposition2D.
    Record t := mk {
          xFluxJacobianEigen : FluxJacobianEigen.t;
  vxFluxJacobianEigen : FluxJacobianEigen.t;
    }.
End FluxJacobianEigendecomposition2D.

Definition xFluxJacobianEigenExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobianEigen.t :=
  let x := C.(Coordinates.x) in
  let vx := C.(Coordinates.vx) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let f := U.(State.f) in
  let Ex := U.(State.Ex) in

  {|
    FluxJacobianEigen.lambda1 := vx;
    FluxJacobianEigen.lambda2 := 0;
  |}.

Definition vxFluxJacobianEigenExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobianEigen.t :=
  let x := C.(Coordinates.x) in
  let vx := C.(Coordinates.vx) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let f := U.(State.f) in
  let Ex := U.(State.Ex) in

  {|
    FluxJacobianEigen.lambda1 := ((q * Ex) / m);
    FluxJacobianEigen.lambda2 := 0;
  |}.

Definition fluxJacobianEigenvalues (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobianEigendecomposition2D.t :=
  {|
    FluxJacobianEigendecomposition2D.xFluxJacobianEigen := xFluxJacobianEigenExprs C P U;
    FluxJacobianEigendecomposition2D.vxFluxJacobianEigen := vxFluxJacobianEigenExprs C P U;
  |}.

Theorem xHyperbolicity (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    (exists r1 : R, r1 = (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1)) /\
    (exists r2 : R, r2 = (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2)).
Proof. repeat split; [ exists (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1); reflexivity |
  exists (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2); reflexivity ].
Qed.

Theorem vxHyperbolicity (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    (exists r1 : R, r1 = (vxFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1)) /\
    (exists r2 : R, r2 = (vxFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2)).
Proof. repeat split; [ exists (vxFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1); reflexivity |
  exists (vxFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2); reflexivity ].
Qed.

Theorem xWaveStability (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    ((Rabs (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1)) <= (Rabs (xWaveSpeedExprs C P U).(WaveSpeed.mu1))) /\
    ((Rabs (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2)) <= (Rabs (xWaveSpeedExprs C P U).(WaveSpeed.mu2))).
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem vxWaveStability (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    ((Rabs (vxFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1)) <= (Rabs (vxWaveSpeedExprs C P U).(WaveSpeed.mu1))) /\
    ((Rabs (vxFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2)) <= (Rabs (vxWaveSpeedExprs C P U).(WaveSpeed.mu2))).
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Module SpatialGradient.
    Record t := mk {
          f_x : R;
  Ex_x : R;
  f_vx : R;
  Ex_vx : R;
    }.
End SpatialGradient.

Module DiffusiveFlux.
    Record t := mk {
          diffusive_flux_f : R;
  diffusive_flux_Ex : R;
    }.
End DiffusiveFlux.

Module DiffusiveFluxes2D.
    Record t := mk {
          xDiffusiveFlux : DiffusiveFlux.t;
  vxDiffusiveFlux : DiffusiveFlux.t;
    }.
End DiffusiveFluxes2D.

Definition xDiffusiveFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) (DU : SpatialGradient.t) : DiffusiveFlux.t :=
  let x := C.(Coordinates.x) in
  let vx := C.(Coordinates.vx) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let f := U.(State.f) in
  let Ex := U.(State.Ex) in
  let f_x := DU.(SpatialGradient.f_x) in
  let Ex_x := DU.(SpatialGradient.Ex_x) in
  let f_vx := DU.(SpatialGradient.f_vx) in
  let Ex_vx := DU.(SpatialGradient.Ex_vx) in

  {|
    DiffusiveFlux.diffusive_flux_f := 0;
    DiffusiveFlux.diffusive_flux_Ex := 0;
  |}.

Definition vxDiffusiveFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) (DU : SpatialGradient.t) : DiffusiveFlux.t :=
  let x := C.(Coordinates.x) in
  let vx := C.(Coordinates.vx) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let f := U.(State.f) in
  let Ex := U.(State.Ex) in
  let f_x := DU.(SpatialGradient.f_x) in
  let Ex_x := DU.(SpatialGradient.Ex_x) in
  let f_vx := DU.(SpatialGradient.f_vx) in
  let Ex_vx := DU.(SpatialGradient.Ex_vx) in

  {|
    DiffusiveFlux.diffusive_flux_f := 0;
    DiffusiveFlux.diffusive_flux_Ex := 0;
  |}.

Definition diffusiveFluxes (C : Coordinates.t) (P : Parameters.t) (U : State.t) (DU : SpatialGradient.t) : DiffusiveFluxes2D.t :=
  {|
    DiffusiveFluxes2D.xDiffusiveFlux := xDiffusiveFluxExprs C P U DU;
    DiffusiveFluxes2D.vxDiffusiveFlux := vxDiffusiveFluxExprs C P U DU;
  |}.

Theorem xDiffusiveFluxConsistency (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    let DU : SpatialGradient.t :=
      {|
        SpatialGradient.f_x := 0;
        SpatialGradient.Ex_x := 0;
        SpatialGradient.f_vx := 0;
        SpatialGradient.Ex_vx := 0;
      |} in
    ((xDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_f)) = 0 /\
    ((xDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Ex)) = 0.
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem vxDiffusiveFluxConsistency (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    let DU : SpatialGradient.t :=
      {|
        SpatialGradient.f_x := 0;
        SpatialGradient.Ex_x := 0;
        SpatialGradient.f_vx := 0;
        SpatialGradient.Ex_vx := 0;
      |} in
    ((vxDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_f)) = 0 /\
    ((vxDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Ex)) = 0.
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Module Source.
    Record t := mk {
          source_f : R;
  source_Ex : R;
    }.
End Source.

Definition SourceExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Source.t :=
  let x := C.(Coordinates.x) in
  let vx := C.(Coordinates.vx) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let f := U.(State.f) in
  let Ex := U.(State.Ex) in

  {|
    Source.source_f := 0;
    Source.source_Ex := 0;
  |}.

Module SourceSpeed.
    Record t := mk {
          mu1 : R;
  mu2 : R;
    }.
End SourceSpeed.

Definition SourceSpeedExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : SourceSpeed.t :=
  let x := C.(Coordinates.x) in
  let vx := C.(Coordinates.vx) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let f := U.(State.f) in
  let Ex := U.(State.Ex) in

  {|
    SourceSpeed.mu1 := 0;
    SourceSpeed.mu2 := 0;
  |}.

Module SourceJacobian.
    Record t := mk {
          source_f : StateGradient.t;
  source_Ex : StateGradient.t;
    }.
End SourceJacobian.

Definition SourceJacobianExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : SourceJacobian.t :=
  let x := C.(Coordinates.x) in
  let vx := C.(Coordinates.vx) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let f := U.(State.f) in
  let Ex := U.(State.Ex) in

  {|
    SourceJacobian.source_f :=
      {|
        StateGradient.d_f := 0;
        StateGradient.d_Ex := 0;
      |};
    SourceJacobian.source_Ex :=
      {|
        StateGradient.d_f := 0;
        StateGradient.d_Ex := 0;
      |};
  |}.

Module SourceJacobianEigen.
    Record t := mk {
          lambda1 : R;
  lambda2 : R;
    }.
End SourceJacobianEigen.

Definition SourceJacobianEigenExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : SourceJacobianEigen.t :=
  let x := C.(Coordinates.x) in
  let vx := C.(Coordinates.vx) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let f := U.(State.f) in
  let Ex := U.(State.Ex) in

  {|
    SourceJacobianEigen.lambda1 := 0;
    SourceJacobianEigen.lambda2 := 0;
  |}.

Theorem SourceHyperbolicity (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    (exists r1 : R, r1 = (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda1)) /\
    (exists r2 : R, r2 = (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda2)).
Proof. repeat split; [ exists (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda1); reflexivity |
  exists (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda2); reflexivity] .
Qed.

Theorem SourceStability (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    ((Rabs (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda1)) <= (Rabs (SourceSpeedExprs C P U).(SourceSpeed.mu1))) /\
    ((Rabs (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda2)) <= (Rabs (SourceSpeedExprs C P U).(SourceSpeed.mu2))).
Proof. intros;  repeat match goal with |- _ /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

End es_vlasov_1x1v.

Module es_vlasov_1x1v_lax_friedrichs.

Import es_vlasov_1x1v.

Module Wave.
    Record t := mk {
          wave_f : R;
  wave_Ex : R;
    }.
End Wave.

Module WaveFamily.
    Record t := mk {
          wave1 : Wave.t;
  wave2 : Wave.t;
    }.
End WaveFamily.

Module Waves2D.
    Record t := mk {
          xWaveFamily : WaveFamily.t;
  vxWaveFamily : WaveFamily.t;
    }.
End Waves2D.

Definition xWaveFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let vx_L := CL.(Coordinates.vx) in
  let vx_R := CR.(Coordinates.vx) in
  let f_L := UL.(State.f) in
  let f_R := UR.(State.f) in
  let Ex_L := UL.(State.Ex) in
  let Ex_R := UR.(State.Ex) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let expr1 := (f_R - f_L) in
  let expr2 := (Rmax (Rabs vx_L) (Rabs vx_R)) in
  let expr3 := (((vx_R * f_R) - (vx_L * f_L)) / expr2) in
  let expr4 := (Ex_R - Ex_L) in
  let expr5 := (0 - 0) in
  let expr6 := (expr5 / expr2) in
  let expr7 := (q * Ex_R) in
  let expr8 := (q * Ex_L) in
  let expr9 := (Rmax (Rabs (expr8 / m)) (Rabs (expr7 / m))) in
  let expr10 := ((((expr7 * f_R) / m) - ((expr8 * f_L) / m)) / expr9) in
  let expr11 := (expr5 / expr9) in
  {|
    WaveFamily.wave1 :=
      {|
        Wave.wave_f := ((1 / 2 : R) * (expr1 - expr3));
        Wave.wave_Ex := ((1 / 2 : R) * (expr4 - expr6));
      |};
    WaveFamily.wave2 :=
      {|
        Wave.wave_f := ((1 / 2 : R) * (expr1 + expr3));
        Wave.wave_Ex := ((1 / 2 : R) * (expr4 + expr6));
      |};
  |}.

Definition vxWaveFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let vx_L := CL.(Coordinates.vx) in
  let vx_R := CR.(Coordinates.vx) in
  let f_L := UL.(State.f) in
  let f_R := UR.(State.f) in
  let Ex_L := UL.(State.Ex) in
  let Ex_R := UR.(State.Ex) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let expr1 := (f_R - f_L) in
  let expr2 := (Rmax (Rabs vx_L) (Rabs vx_R)) in
  let expr3 := (((vx_R * f_R) - (vx_L * f_L)) / expr2) in
  let expr4 := (Ex_R - Ex_L) in
  let expr5 := (0 - 0) in
  let expr6 := (expr5 / expr2) in
  let expr7 := (q * Ex_R) in
  let expr8 := (q * Ex_L) in
  let expr9 := (Rmax (Rabs (expr8 / m)) (Rabs (expr7 / m))) in
  let expr10 := ((((expr7 * f_R) / m) - ((expr8 * f_L) / m)) / expr9) in
  let expr11 := (expr5 / expr9) in
  {|
    WaveFamily.wave1 :=
      {|
        Wave.wave_f := ((1 / 2 : R) * (expr1 - expr10));
        Wave.wave_Ex := ((1 / 2 : R) * (expr4 - expr11));
      |};
    WaveFamily.wave2 :=
      {|
        Wave.wave_f := ((1 / 2 : R) * (expr1 + expr10));
        Wave.wave_Ex := ((1 / 2 : R) * (expr4 + expr11));
      |};
  |}.

Definition waves (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Waves2D.t :=
  {|
    Waves2D.xWaveFamily := xWaveFamilyExprs CL CR UL UR P;
    Waves2D.vxWaveFamily := vxWaveFamilyExprs CL CR UL UR P;
  |}.

Theorem xWaveConsistency (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_f)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_f)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Ex)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Ex)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Theorem vxWaveConsistency (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((vxWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_f)) = 0 /\
    ((vxWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_f)) = 0 /\
    ((vxWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Ex)) = 0 /\
    ((vxWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Ex)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Module StateJump.
    Record t := mk {
          jump_f : R;
  jump_Ex : R;
    }.
End StateJump.

Module StateJumps2D.
    Record t := mk {
          xStateJump : StateJump.t;
  vxStateJump : StateJump.t;
    }.
End StateJumps2D.

Definition xStateJumpExprs (UL : State.t) (UR : State.t) : StateJump.t :=
  let f_L := UL.(State.f) in
  let f_R := UR.(State.f) in
  let Ex_L := UL.(State.Ex) in
  let Ex_R := UR.(State.Ex) in
  {|
    StateJump.jump_f := f_R - f_L;
    StateJump.jump_Ex := Ex_R - Ex_L;
  |}.

Definition vxStateJumpExprs (UL : State.t) (UR : State.t) : StateJump.t :=
  let f_L := UL.(State.f) in
  let f_R := UR.(State.f) in
  let Ex_L := UL.(State.Ex) in
  let Ex_R := UR.(State.Ex) in
  {|
    StateJump.jump_f := f_R - f_L;
    StateJump.jump_Ex := Ex_R - Ex_L;
  |}.

Definition stateJumps (UL : State.t) (UR : State.t) : StateJumps2D.t :=
  {|
    StateJumps2D.xStateJump := xStateJumpExprs UL UR;
    StateJumps2D.vxStateJump := vxStateJumpExprs UL UR;
  |}.

Module WaveSum.
    Record t := mk {
          wave_sum_f : R;
  wave_sum_Ex : R;
    }.
End WaveSum.

Module WaveSums2D.
    Record t := mk {
          xWaveSum : WaveSum.t;
  vxWaveSum : WaveSum.t;
    }.
End WaveSums2D.

Definition xWaveSumExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveSum.t :=
  {|
    WaveSum.wave_sum_f := (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_f) + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_f);
    WaveSum.wave_sum_Ex := (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ex) + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ex)
  |}.

Definition vxWaveSumExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveSum.t :=
  {|
    WaveSum.wave_sum_f := (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_f) + (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_f);
    WaveSum.wave_sum_Ex := (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ex) + (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ex)
  |}.

Definition waveSums (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveSums2D.t :=
  {|
    WaveSums2D.xWaveSum := xWaveSumExprs CL CR UL UR P;
    WaveSums2D.vxWaveSum := vxWaveSumExprs CL CR UL UR P;
  |}.

Theorem xWaveJumpCondition (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) :
    ((xStateJumpExprs UL UR).(StateJump.jump_f) = (xWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_f)) /\
    ((xStateJumpExprs UL UR).(StateJump.jump_Ex) = (xWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Ex)).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Theorem vxWaveJumpCondition (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) :
    ((vxStateJumpExprs UL UR).(StateJump.jump_f) = (vxWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_f)) /\
    ((vxStateJumpExprs UL UR).(StateJump.jump_Ex) = (vxWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Ex)).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Module SpeedFamily.
    Record t := mk {
          speed1 : R;
  speed2 : R;
    }.
End SpeedFamily.

Module Speeds2D.
    Record t := mk {
          xSpeedFamily : SpeedFamily.t;
  vxSpeedFamily : SpeedFamily.t;
    }.
End Speeds2D.

Definition xSpeedFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : SpeedFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let vx_L := CL.(Coordinates.vx) in
  let vx_R := CR.(Coordinates.vx) in
  let f_L := UL.(State.f) in
  let f_R := UR.(State.f) in
  let Ex_L := UL.(State.Ex) in
  let Ex_R := UR.(State.Ex) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let expr1 := (Rmax (Rabs vx_L) (Rabs vx_R)) in
  let expr2 := (Rmax (Rabs ((q * Ex_L) / m)) (Rabs ((q * Ex_R) / m))) in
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
  let f_L := UL.(State.f) in
  let f_R := UR.(State.f) in
  let Ex_L := UL.(State.Ex) in
  let Ex_R := UR.(State.Ex) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let expr1 := (Rmax (Rabs vx_L) (Rabs vx_R)) in
  let expr2 := (Rmax (Rabs ((q * Ex_L) / m)) (Rabs ((q * Ex_R) / m))) in
  {|
    SpeedFamily.speed1 := (-(expr2));
    SpeedFamily.speed2 := expr2;
  |}.

Definition speeds (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Speeds2D.t :=
  {|
    Speeds2D.xSpeedFamily := xSpeedFamilyExprs CL CR UL UR P;
    Speeds2D.vxSpeedFamily := vxSpeedFamilyExprs CL CR UL UR P;
  |}.

Module Fluctuation.
    Record t := mk {
          fluctuation_f : R;
  fluctuation_Ex : R;
    }.
End Fluctuation.

Module Fluctuations2D.
    Record t := mk {
          xFluctuation : Fluctuation.t;
  vxFluctuation : Fluctuation.t;
    }.
End Fluctuations2D.

Definition xLeftFluctuationExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuation.t :=
  {|
    Fluctuation.fluctuation_f := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_f) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_f) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Ex := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ex) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ex) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0)
  |}.

Definition vxLeftFluctuationExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuation.t :=
  {|
    Fluctuation.fluctuation_f := 
      (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_f) * (Rmin (vxSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_f) * (Rmin (vxSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Ex := 
      (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ex) * (Rmin (vxSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ex) * (Rmin (vxSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0)
  |}.

Definition xRightFluctuationExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuation.t :=
  {|
    Fluctuation.fluctuation_f := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_f) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_f) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Ex := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ex) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ex) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0)
  |}.

Definition vxRightFluctuationExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuation.t :=
  {|
    Fluctuation.fluctuation_f := 
      (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_f) * (Rmax (vxSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_f) * (Rmax (vxSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Ex := 
      (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ex) * (Rmax (vxSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (vxWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ex) * (Rmax (vxSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0)
  |}.

Definition leftFluctuations (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuations2D.t :=
  {|
    Fluctuations2D.xFluctuation := xLeftFluctuationExprs CL CR UL UR P;
    Fluctuations2D.vxFluctuation := vxLeftFluctuationExprs CL CR UL UR P;
  |}.

Definition rightFluctuations (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuations2D.t :=
  {|
    Fluctuations2D.xFluctuation := xRightFluctuationExprs CL CR UL UR P;
    Fluctuations2D.vxFluctuation := vxRightFluctuationExprs CL CR UL UR P;
  |}.

Theorem xLeftFluctuationsConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((xLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_f)) = 0 /\
    ((xLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ex)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Theorem vxLeftFluctuationsConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((vxLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_f)) = 0 /\
    ((vxLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ex)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Theorem xRightFluctuationsConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((xRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_f)) = 0 /\
    ((xRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ex)) = 0.
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Theorem vxRightFluctuationsConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((vxRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_f)) = 0 /\
    ((vxRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ex)) = 0.
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Module FluxJump.
    Record t := mk {
          flux_jump_f : R;
  flux_jump_Ex : R;
    }.
End FluxJump.

Module FluxJumps2D.
    Record t := mk {
          xFluxJump : FluxJump.t;
  vxFluxJump : FluxJump.t;
    }.
End FluxJumps2D.

Definition xFluxJumpExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluxJump.t :=
  {|
    FluxJump.flux_jump_f := (xFluxExprs CR P UR).(Flux.flux_f) - (xFluxExprs CL P UL).(Flux.flux_f);
    FluxJump.flux_jump_Ex := (xFluxExprs CR P UR).(Flux.flux_Ex) - (xFluxExprs CL P UL).(Flux.flux_Ex)
  |}.

Definition vxFluxJumpExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluxJump.t :=
  {|
    FluxJump.flux_jump_f := (vxFluxExprs CR P UR).(Flux.flux_f) - (vxFluxExprs CL P UL).(Flux.flux_f);
    FluxJump.flux_jump_Ex := (vxFluxExprs CR P UR).(Flux.flux_Ex) - (vxFluxExprs CL P UL).(Flux.flux_Ex)
  |}.

Definition fluxJumps (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t): FluxJumps2D.t :=
  {|
    FluxJumps2D.xFluxJump := xFluxJumpExprs CL CR UL UR P;
    FluxJumps2D.vxFluxJump := vxFluxJumpExprs CL CR UL UR P;
  |}.

Module FluctuationSum.
    Record t := mk {
          fluctuation_sum_f : R;
  fluctuation_sum_Ex : R;
    }.
End FluctuationSum.

Module FluctuationSums2D.
    Record t := mk {
          xFluctuationSum : FluctuationSum.t;
  vxFluctuationSum : FluctuationSum.t;
    }.
End FluctuationSums2D.

Definition xFluctuationSumExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluctuationSum.t :=
  {|
    FluctuationSum.fluctuation_sum_f := (xLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_f) + (xRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_f);
    FluctuationSum.fluctuation_sum_Ex := (xLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ex) + (xRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ex)
  |}.

Definition vxFluctuationSumExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluctuationSum.t :=
  {|
    FluctuationSum.fluctuation_sum_f := (vxLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_f) + (vxRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_f);
    FluctuationSum.fluctuation_sum_Ex := (vxLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ex) + (vxRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ex)
  |}.

Definition fluctuationSums (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluctuationSums2D.t :=
  {|
    FluctuationSums2D.xFluctuationSum := xFluctuationSumExprs CL CR UL UR P;
    FluctuationSums2D.vxFluctuationSum := vxFluctuationSumExprs CL CR UL UR P;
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
      let f_L := UL.(State.f) in
      let f_R := UR.(State.f) in
      let Ex_L := UL.(State.Ex) in
      let Ex_R := UR.(State.Ex) in
      let q := P.(Parameters.q) in
      let m := P.(Parameters.m) in
      let expr1 := (Rmax (Rabs vx_L) (Rabs vx_R)) in
      let expr2 := (Rmax (Rabs ((q * Ex_L) / m)) (Rabs ((q * Ex_R) / m))) in
      (expr1 - (-(expr1)) <> 0))) :    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_f) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_f)) /\
    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Ex) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Ex)).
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
 ].
Qed.

Theorem vxFluxConservative (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) (SpeedGapNondegenerate : (
      let x_L := CL.(Coordinates.x) in
      let x_R := CR.(Coordinates.x) in
      let vx_L := CL.(Coordinates.vx) in
      let vx_R := CR.(Coordinates.vx) in
      let f_L := UL.(State.f) in
      let f_R := UR.(State.f) in
      let Ex_L := UL.(State.Ex) in
      let Ex_R := UR.(State.Ex) in
      let q := P.(Parameters.q) in
      let m := P.(Parameters.m) in
      let expr1 := (Rmax (Rabs vx_L) (Rabs vx_R)) in
      let expr2 := (Rmax (Rabs ((q * Ex_L) / m)) (Rabs ((q * Ex_R) / m))) in
      (expr2 - (-(expr2)) <> 0))) :    ((vxFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_f) = (vxFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_f)) /\
    ((vxFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Ex) = (vxFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Ex)).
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
 ].
Qed.

End es_vlasov_1x1v_lax_friedrichs.

Module es_vlasov_1x1v_p2_modal_dg.

Import es_vlasov_1x1v.

Ltac add_new h :=
  let T := type of h in
  lazymatch goal with
  | _ : T |- _ => fail
  | _ => pose proof h
  end.

Ltac bound_h_family :=
  repeat match goal with
  | |- context[Rabs ?x] => add_new (Rabs_pos x)
  | _ : context[Rabs ?x] |- _ => add_new (Rabs_pos x)
  | |- context[Rmax ?x ?y] => add_new (Rmax_l x y) || add_new (Rmax_r x y)
  | _ : context[Rmax ?x ?y] |- _ => add_new (Rmax_l x y) || add_new (Rmax_r x y)
  | |- context[Rmin ?x ?y] => add_new (Rmin_l x y) || add_new (Rmin_r x y)
  | _ : context[Rmin ?x ?y] |- _  => add_new (Rmin_l x y) || add_new (Rmin_r x y)
  | |- context[sqrt ?x]  => add_new (sqrt_pos x)
  | _ : context[sqrt ?x] |- _ => add_new (sqrt_pos x)
  | |- context[sqrt ?x] =>
    lazymatch goal with
    | _ : 0 < sqrt x |- _ => fail
    | _ => assert (0 < sqrt x) by (apply sqrt_lt_R0; lra)
    end
  | _ : context[sqrt ?x] |- _ =>
    lazymatch goal with
    | _ : 0 < sqrt x |- _ => fail
    | _ => assert (0 < sqrt x) by (apply sqrt_lt_R0; lra)
    end
  end.

Ltac merge_inv_args :=
  unfold Rdiv;
  repeat match goal with
  | |- context [Rinv ?a] =>
      lazymatch a with IZR _ => fail | _ => idtac end;
      match goal with
      | |- context [Rinv ?b] =>
          tryif constr_eq a b then fail else idtac;
          lazymatch b with IZR _ => fail | _ => idtac end;
          replace (Rinv b) with (Rinv a) by (f_equal; ring)
      end
  end.

Ltac abstract_invs :=
  unfold Rdiv;
  repeat match goal with
  | |- context [Rinv ?t] =>
      lazymatch t with
      | IZR _ => fail
      | _ => let i := fresh "inv" in
             set (i := Rinv t) in *; clearbody i
      end
  end.

Module ModalState.
    Record t := mk {
          dg_state_f_0 : R;
  dg_state_f_1 : R;
  dg_state_f_2 : R;
  dg_state_f_3 : R;
  dg_state_f_4 : R;
  dg_state_f_5 : R;
  dg_state_f_6 : R;
  dg_state_f_7 : R;
  dg_state_f_8 : R;
  dg_state_Ex_0 : R;
  dg_state_Ex_1 : R;
  dg_state_Ex_2 : R;
  dg_state_Ex_3 : R;
  dg_state_Ex_4 : R;
  dg_state_Ex_5 : R;
  dg_state_Ex_6 : R;
  dg_state_Ex_7 : R;
  dg_state_Ex_8 : R;
    }.
End ModalState.

Module ModalBasis.
    Record t := mk {
          dg_basis_0 : R;
  dg_basis_1 : R;
  dg_basis_2 : R;
    }.
End ModalBasis.

Module ModalBasis2D.
    Record t := mk {
          xModalBasis : ModalBasis.t;
  vxModalBasis : ModalBasis.t;
    }.
End ModalBasis2D.

Definition xModalBasisExprs (xi : R) : ModalBasis.t :=
  {|
    ModalBasis.dg_basis_0 := 1;
    ModalBasis.dg_basis_1 := xi;
    ModalBasis.dg_basis_2 := ((1 / 2 : R) * ((3 * xi * xi) - 1))
  |}.

Definition vxModalBasisExprs (eta : R) : ModalBasis.t :=
  {|
    ModalBasis.dg_basis_0 := 1;
    ModalBasis.dg_basis_1 := eta;
    ModalBasis.dg_basis_2 := ((1 / 2 : R) * ((3 * eta * eta) - 1))
  |}.

Definition modalBasis (xi : R) (eta : R) : ModalBasis2D.t :=
  {|
    ModalBasis2D.xModalBasis := xModalBasisExprs xi;
    ModalBasis2D.vxModalBasis := vxModalBasisExprs eta;
  |}.

Module ModalReconstruction.
    Record t := mk {
          dg_reconstruction_f : R;
  dg_reconstruction_Ex : R;
    }.
End ModalReconstruction.

Module ModalReconstruction2D.
    Record t := mk {
          xModalReconstruction : ModalReconstruction.t;
  vxModalReconstruction : ModalReconstruction.t;
    }.
End ModalReconstruction2D.

Definition xLeftModalReconstructionExprs (xi : R) (eta : R) (C : Coordinates.t) (P : Parameters.t)
    (U_DG : ModalState.t) : ModalReconstruction.t :=
  let x := C.(Coordinates.x) in
  let vx := C.(Coordinates.vx) in
  let f_0 := U_DG.(ModalState.dg_state_f_0) in
  let f_1 := U_DG.(ModalState.dg_state_f_1) in
  let f_2 := U_DG.(ModalState.dg_state_f_2) in
  let f_3 := U_DG.(ModalState.dg_state_f_3) in
  let f_4 := U_DG.(ModalState.dg_state_f_4) in
  let f_5 := U_DG.(ModalState.dg_state_f_5) in
  let f_6 := U_DG.(ModalState.dg_state_f_6) in
  let f_7 := U_DG.(ModalState.dg_state_f_7) in
  let f_8 := U_DG.(ModalState.dg_state_f_8) in
  let Ex_0 := U_DG.(ModalState.dg_state_Ex_0) in
  let Ex_1 := U_DG.(ModalState.dg_state_Ex_1) in
  let Ex_2 := U_DG.(ModalState.dg_state_Ex_2) in
  let Ex_3 := U_DG.(ModalState.dg_state_Ex_3) in
  let Ex_4 := U_DG.(ModalState.dg_state_Ex_4) in
  let Ex_5 := U_DG.(ModalState.dg_state_Ex_5) in
  let Ex_6 := U_DG.(ModalState.dg_state_Ex_6) in
  let Ex_7 := U_DG.(ModalState.dg_state_Ex_7) in
  let Ex_8 := U_DG.(ModalState.dg_state_Ex_8) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  {|
    ModalReconstruction.dg_reconstruction_f := (((f_0 - f_1) + f_2) + (eta * ((f_3 - f_4) + f_5)) + (((1 / 2 : R) * ((3
      * eta * eta) - 1)) * ((f_6 - f_7) + f_8)));
    ModalReconstruction.dg_reconstruction_Ex := (((Ex_0 - Ex_1) + Ex_2) + (eta * ((Ex_3 - Ex_4) + Ex_5)) + (((1 / 2 : R)
      * ((3 * eta * eta) - 1)) * ((Ex_6 - Ex_7) + Ex_8)))
  |}.

Definition vxLeftModalReconstructionExprs (xi : R) (eta : R) (C : Coordinates.t) (P : Parameters.t)
    (U_DG : ModalState.t) : ModalReconstruction.t :=
  let x := C.(Coordinates.x) in
  let vx := C.(Coordinates.vx) in
  let f_0 := U_DG.(ModalState.dg_state_f_0) in
  let f_1 := U_DG.(ModalState.dg_state_f_1) in
  let f_2 := U_DG.(ModalState.dg_state_f_2) in
  let f_3 := U_DG.(ModalState.dg_state_f_3) in
  let f_4 := U_DG.(ModalState.dg_state_f_4) in
  let f_5 := U_DG.(ModalState.dg_state_f_5) in
  let f_6 := U_DG.(ModalState.dg_state_f_6) in
  let f_7 := U_DG.(ModalState.dg_state_f_7) in
  let f_8 := U_DG.(ModalState.dg_state_f_8) in
  let Ex_0 := U_DG.(ModalState.dg_state_Ex_0) in
  let Ex_1 := U_DG.(ModalState.dg_state_Ex_1) in
  let Ex_2 := U_DG.(ModalState.dg_state_Ex_2) in
  let Ex_3 := U_DG.(ModalState.dg_state_Ex_3) in
  let Ex_4 := U_DG.(ModalState.dg_state_Ex_4) in
  let Ex_5 := U_DG.(ModalState.dg_state_Ex_5) in
  let Ex_6 := U_DG.(ModalState.dg_state_Ex_6) in
  let Ex_7 := U_DG.(ModalState.dg_state_Ex_7) in
  let Ex_8 := U_DG.(ModalState.dg_state_Ex_8) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  {|
    ModalReconstruction.dg_reconstruction_f := (((f_0 - f_3) + f_6) + (xi * ((f_1 - f_4) + f_7)) + (((1 / 2 : R) * ((3 *
      xi * xi) - 1)) * ((f_2 - f_5) + f_8)));
    ModalReconstruction.dg_reconstruction_Ex := (((Ex_0 - Ex_3) + Ex_6) + (xi * ((Ex_1 - Ex_4) + Ex_7)) + (((1 / 2 : R)
      * ((3 * xi * xi) - 1)) * ((Ex_2 - Ex_5) + Ex_8)))
  |}.

Definition xRightModalReconstructionExprs (xi : R) (eta : R) (C : Coordinates.t) (P : Parameters.t)
    (U_DG : ModalState.t) : ModalReconstruction.t :=
  let x := C.(Coordinates.x) in
  let vx := C.(Coordinates.vx) in
  let f_0 := U_DG.(ModalState.dg_state_f_0) in
  let f_1 := U_DG.(ModalState.dg_state_f_1) in
  let f_2 := U_DG.(ModalState.dg_state_f_2) in
  let f_3 := U_DG.(ModalState.dg_state_f_3) in
  let f_4 := U_DG.(ModalState.dg_state_f_4) in
  let f_5 := U_DG.(ModalState.dg_state_f_5) in
  let f_6 := U_DG.(ModalState.dg_state_f_6) in
  let f_7 := U_DG.(ModalState.dg_state_f_7) in
  let f_8 := U_DG.(ModalState.dg_state_f_8) in
  let Ex_0 := U_DG.(ModalState.dg_state_Ex_0) in
  let Ex_1 := U_DG.(ModalState.dg_state_Ex_1) in
  let Ex_2 := U_DG.(ModalState.dg_state_Ex_2) in
  let Ex_3 := U_DG.(ModalState.dg_state_Ex_3) in
  let Ex_4 := U_DG.(ModalState.dg_state_Ex_4) in
  let Ex_5 := U_DG.(ModalState.dg_state_Ex_5) in
  let Ex_6 := U_DG.(ModalState.dg_state_Ex_6) in
  let Ex_7 := U_DG.(ModalState.dg_state_Ex_7) in
  let Ex_8 := U_DG.(ModalState.dg_state_Ex_8) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  {|
    ModalReconstruction.dg_reconstruction_f := (((f_0 + f_1) + f_2) + (eta * ((f_3 + f_4) + f_5)) + (((1 / 2 : R) * ((3
      * eta * eta) - 1)) * ((f_6 + f_7) + f_8)));
    ModalReconstruction.dg_reconstruction_Ex := (((Ex_0 + Ex_1) + Ex_2) + (eta * ((Ex_3 + Ex_4) + Ex_5)) + (((1 / 2 : R)
      * ((3 * eta * eta) - 1)) * ((Ex_6 + Ex_7) + Ex_8)))
  |}.

Definition vxRightModalReconstructionExprs (xi : R) (eta : R) (C : Coordinates.t) (P : Parameters.t)
    (U_DG : ModalState.t) : ModalReconstruction.t :=
  let x := C.(Coordinates.x) in
  let vx := C.(Coordinates.vx) in
  let f_0 := U_DG.(ModalState.dg_state_f_0) in
  let f_1 := U_DG.(ModalState.dg_state_f_1) in
  let f_2 := U_DG.(ModalState.dg_state_f_2) in
  let f_3 := U_DG.(ModalState.dg_state_f_3) in
  let f_4 := U_DG.(ModalState.dg_state_f_4) in
  let f_5 := U_DG.(ModalState.dg_state_f_5) in
  let f_6 := U_DG.(ModalState.dg_state_f_6) in
  let f_7 := U_DG.(ModalState.dg_state_f_7) in
  let f_8 := U_DG.(ModalState.dg_state_f_8) in
  let Ex_0 := U_DG.(ModalState.dg_state_Ex_0) in
  let Ex_1 := U_DG.(ModalState.dg_state_Ex_1) in
  let Ex_2 := U_DG.(ModalState.dg_state_Ex_2) in
  let Ex_3 := U_DG.(ModalState.dg_state_Ex_3) in
  let Ex_4 := U_DG.(ModalState.dg_state_Ex_4) in
  let Ex_5 := U_DG.(ModalState.dg_state_Ex_5) in
  let Ex_6 := U_DG.(ModalState.dg_state_Ex_6) in
  let Ex_7 := U_DG.(ModalState.dg_state_Ex_7) in
  let Ex_8 := U_DG.(ModalState.dg_state_Ex_8) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  {|
    ModalReconstruction.dg_reconstruction_f := (((f_0 + f_3) + f_6) + (xi * ((f_1 + f_4) + f_7)) + (((1 / 2 : R) * ((3 *
      xi * xi) - 1)) * ((f_2 + f_5) + f_8)));
    ModalReconstruction.dg_reconstruction_Ex := (((Ex_0 + Ex_3) + Ex_6) + (xi * ((Ex_1 + Ex_4) + Ex_7)) + (((1 / 2 : R)
      * ((3 * xi * xi) - 1)) * ((Ex_2 + Ex_5) + Ex_8)))
  |}.

Definition leftModalReconstruction (xi : R) (eta : R) (C : Coordinates.t) (P : Parameters.t)
    (U_DG : ModalState.t) : ModalReconstruction2D.t :=
  {|
    ModalReconstruction2D.xModalReconstruction := xLeftModalReconstructionExprs xi eta C P U_DG;
    ModalReconstruction2D.vxModalReconstruction := vxLeftModalReconstructionExprs xi eta C P U_DG
  |}.

Definition rightModalReconstruction (xi : R) (eta : R) (C : Coordinates.t) (P : Parameters.t)
    (U_DG : ModalState.t) : ModalReconstruction2D.t :=
  {|
    ModalReconstruction2D.xModalReconstruction := xRightModalReconstructionExprs xi eta C P U_DG;
    ModalReconstruction2D.vxModalReconstruction := vxRightModalReconstructionExprs xi eta C P U_DG
  |}.

Theorem xLeftModalReconstructionConsistent (xi : R) (eta : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_f_0 := U.(State.f);
        ModalState.dg_state_f_1 := 0;
        ModalState.dg_state_f_2 := 0;
        ModalState.dg_state_f_3 := 0;
        ModalState.dg_state_f_4 := 0;
        ModalState.dg_state_f_5 := 0;
        ModalState.dg_state_f_6 := 0;
        ModalState.dg_state_f_7 := 0;
        ModalState.dg_state_f_8 := 0;
        ModalState.dg_state_Ex_0 := U.(State.Ex);
        ModalState.dg_state_Ex_1 := 0;
        ModalState.dg_state_Ex_2 := 0;
        ModalState.dg_state_Ex_3 := 0;
        ModalState.dg_state_Ex_4 := 0;
        ModalState.dg_state_Ex_5 := 0;
        ModalState.dg_state_Ex_6 := 0;
        ModalState.dg_state_Ex_7 := 0;
        ModalState.dg_state_Ex_8 := 0;
      |} in
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_f)) = U.(State.f) /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ex)) = U.(State.Ex).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] ].
Qed.

Theorem vxLeftModalReconstructionConsistent (xi : R) (eta : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_f_0 := U.(State.f);
        ModalState.dg_state_f_1 := 0;
        ModalState.dg_state_f_2 := 0;
        ModalState.dg_state_f_3 := 0;
        ModalState.dg_state_f_4 := 0;
        ModalState.dg_state_f_5 := 0;
        ModalState.dg_state_f_6 := 0;
        ModalState.dg_state_f_7 := 0;
        ModalState.dg_state_f_8 := 0;
        ModalState.dg_state_Ex_0 := U.(State.Ex);
        ModalState.dg_state_Ex_1 := 0;
        ModalState.dg_state_Ex_2 := 0;
        ModalState.dg_state_Ex_3 := 0;
        ModalState.dg_state_Ex_4 := 0;
        ModalState.dg_state_Ex_5 := 0;
        ModalState.dg_state_Ex_6 := 0;
        ModalState.dg_state_Ex_7 := 0;
        ModalState.dg_state_Ex_8 := 0;
      |} in
    ((vxLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_f)) = U.(State.f) /\
    ((vxLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ex)) = U.(State.Ex).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] ].
Qed.

Theorem xRightModalReconstructionConsistent (xi : R) (eta : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_f_0 := U.(State.f);
        ModalState.dg_state_f_1 := 0;
        ModalState.dg_state_f_2 := 0;
        ModalState.dg_state_f_3 := 0;
        ModalState.dg_state_f_4 := 0;
        ModalState.dg_state_f_5 := 0;
        ModalState.dg_state_f_6 := 0;
        ModalState.dg_state_f_7 := 0;
        ModalState.dg_state_f_8 := 0;
        ModalState.dg_state_Ex_0 := U.(State.Ex);
        ModalState.dg_state_Ex_1 := 0;
        ModalState.dg_state_Ex_2 := 0;
        ModalState.dg_state_Ex_3 := 0;
        ModalState.dg_state_Ex_4 := 0;
        ModalState.dg_state_Ex_5 := 0;
        ModalState.dg_state_Ex_6 := 0;
        ModalState.dg_state_Ex_7 := 0;
        ModalState.dg_state_Ex_8 := 0;
      |} in
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_f)) = U.(State.f) /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ex)) = U.(State.Ex).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] ].
Qed.

Theorem vxRightModalReconstructionConsistent (xi : R) (eta : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_f_0 := U.(State.f);
        ModalState.dg_state_f_1 := 0;
        ModalState.dg_state_f_2 := 0;
        ModalState.dg_state_f_3 := 0;
        ModalState.dg_state_f_4 := 0;
        ModalState.dg_state_f_5 := 0;
        ModalState.dg_state_f_6 := 0;
        ModalState.dg_state_f_7 := 0;
        ModalState.dg_state_f_8 := 0;
        ModalState.dg_state_Ex_0 := U.(State.Ex);
        ModalState.dg_state_Ex_1 := 0;
        ModalState.dg_state_Ex_2 := 0;
        ModalState.dg_state_Ex_3 := 0;
        ModalState.dg_state_Ex_4 := 0;
        ModalState.dg_state_Ex_5 := 0;
        ModalState.dg_state_Ex_6 := 0;
        ModalState.dg_state_Ex_7 := 0;
        ModalState.dg_state_Ex_8 := 0;
      |} in
    ((vxRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_f)) = U.(State.f) /\
    ((vxRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ex)) = U.(State.Ex).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] ].
Qed.

Theorem xLeftModalReconstructionLinearityPreservation (xi : R) (eta : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) (D : R) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_f_0 := U.(State.f);
        ModalState.dg_state_f_1 := D;
        ModalState.dg_state_f_2 := 0;
        ModalState.dg_state_f_3 := 0;
        ModalState.dg_state_f_4 := 0;
        ModalState.dg_state_f_5 := 0;
        ModalState.dg_state_f_6 := 0;
        ModalState.dg_state_f_7 := 0;
        ModalState.dg_state_f_8 := 0;
        ModalState.dg_state_Ex_0 := U.(State.Ex);
        ModalState.dg_state_Ex_1 := D;
        ModalState.dg_state_Ex_2 := 0;
        ModalState.dg_state_Ex_3 := 0;
        ModalState.dg_state_Ex_4 := 0;
        ModalState.dg_state_Ex_5 := 0;
        ModalState.dg_state_Ex_6 := 0;
        ModalState.dg_state_Ex_7 := 0;
        ModalState.dg_state_Ex_8 := 0;
      |} in
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_f)) = U.(State.f) - D /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ex)) = U.(State.Ex) - D.
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ]].
Qed.

Theorem vxLeftModalReconstructionLinearityPreservation (xi : R) (eta : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) (D : R) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_f_0 := U.(State.f);
        ModalState.dg_state_f_1 := 0;
        ModalState.dg_state_f_2 := 0;
        ModalState.dg_state_f_3 := D;
        ModalState.dg_state_f_4 := 0;
        ModalState.dg_state_f_5 := 0;
        ModalState.dg_state_f_6 := 0;
        ModalState.dg_state_f_7 := 0;
        ModalState.dg_state_f_8 := 0;
        ModalState.dg_state_Ex_0 := U.(State.Ex);
        ModalState.dg_state_Ex_1 := 0;
        ModalState.dg_state_Ex_2 := 0;
        ModalState.dg_state_Ex_3 := D;
        ModalState.dg_state_Ex_4 := 0;
        ModalState.dg_state_Ex_5 := 0;
        ModalState.dg_state_Ex_6 := 0;
        ModalState.dg_state_Ex_7 := 0;
        ModalState.dg_state_Ex_8 := 0;
      |} in
    ((vxLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_f)) = U.(State.f) - D /\
    ((vxLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ex)) = U.(State.Ex) - D.
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ]].
Qed.

Theorem xRightModalReconstructionLinearityPreservation (xi : R) (eta : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) (D : R):
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_f_0 := U.(State.f);
        ModalState.dg_state_f_1 := D;
        ModalState.dg_state_f_2 := 0;
        ModalState.dg_state_f_3 := 0;
        ModalState.dg_state_f_4 := 0;
        ModalState.dg_state_f_5 := 0;
        ModalState.dg_state_f_6 := 0;
        ModalState.dg_state_f_7 := 0;
        ModalState.dg_state_f_8 := 0;
        ModalState.dg_state_Ex_0 := U.(State.Ex);
        ModalState.dg_state_Ex_1 := D;
        ModalState.dg_state_Ex_2 := 0;
        ModalState.dg_state_Ex_3 := 0;
        ModalState.dg_state_Ex_4 := 0;
        ModalState.dg_state_Ex_5 := 0;
        ModalState.dg_state_Ex_6 := 0;
        ModalState.dg_state_Ex_7 := 0;
        ModalState.dg_state_Ex_8 := 0;
      |} in
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_f)) = U.(State.f) + D /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ex)) = U.(State.Ex) + D.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ]].
Qed.

Theorem vxRightModalReconstructionLinearityPreservation (xi : R) (eta : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) (D : R):
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_f_0 := U.(State.f);
        ModalState.dg_state_f_1 := 0;
        ModalState.dg_state_f_2 := 0;
        ModalState.dg_state_f_3 := D;
        ModalState.dg_state_f_4 := 0;
        ModalState.dg_state_f_5 := 0;
        ModalState.dg_state_f_6 := 0;
        ModalState.dg_state_f_7 := 0;
        ModalState.dg_state_f_8 := 0;
        ModalState.dg_state_Ex_0 := U.(State.Ex);
        ModalState.dg_state_Ex_1 := 0;
        ModalState.dg_state_Ex_2 := 0;
        ModalState.dg_state_Ex_3 := D;
        ModalState.dg_state_Ex_4 := 0;
        ModalState.dg_state_Ex_5 := 0;
        ModalState.dg_state_Ex_6 := 0;
        ModalState.dg_state_Ex_7 := 0;
        ModalState.dg_state_Ex_8 := 0;
      |} in
    ((vxRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_f)) = U.(State.f) + D /\
    ((vxRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ex)) = U.(State.Ex) + D.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ]].
Qed.

Module VolumeIntegral.
    Record t := mk {
          dg_volume_integral_f_0 : R;
  dg_volume_integral_f_1 : R;
  dg_volume_integral_f_2 : R;
  dg_volume_integral_f_3 : R;
  dg_volume_integral_f_4 : R;
  dg_volume_integral_f_5 : R;
  dg_volume_integral_f_6 : R;
  dg_volume_integral_f_7 : R;
  dg_volume_integral_f_8 : R;
  dg_volume_integral_Ex_0 : R;
  dg_volume_integral_Ex_1 : R;
  dg_volume_integral_Ex_2 : R;
  dg_volume_integral_Ex_3 : R;
  dg_volume_integral_Ex_4 : R;
  dg_volume_integral_Ex_5 : R;
  dg_volume_integral_Ex_6 : R;
  dg_volume_integral_Ex_7 : R;
  dg_volume_integral_Ex_8 : R;
    }.
End VolumeIntegral.

Module VolumeIntegral2D.
    Record t := mk {
          xVolumeIntegral : VolumeIntegral.t;
  vxVolumeIntegral : VolumeIntegral.t;
    }.
End VolumeIntegral2D.

Definition xVolumeIntegralExprs (C : Coordinates.t) (P : Parameters.t) (U_DG : ModalState.t) : VolumeIntegral.t :=
  let x := C.(Coordinates.x) in
  let vx := C.(Coordinates.vx) in
  let f_0 := U_DG.(ModalState.dg_state_f_0) in
  let f_1 := U_DG.(ModalState.dg_state_f_1) in
  let f_2 := U_DG.(ModalState.dg_state_f_2) in
  let f_3 := U_DG.(ModalState.dg_state_f_3) in
  let f_4 := U_DG.(ModalState.dg_state_f_4) in
  let f_5 := U_DG.(ModalState.dg_state_f_5) in
  let f_6 := U_DG.(ModalState.dg_state_f_6) in
  let f_7 := U_DG.(ModalState.dg_state_f_7) in
  let f_8 := U_DG.(ModalState.dg_state_f_8) in
  let Ex_0 := U_DG.(ModalState.dg_state_Ex_0) in
  let Ex_1 := U_DG.(ModalState.dg_state_Ex_1) in
  let Ex_2 := U_DG.(ModalState.dg_state_Ex_2) in
  let Ex_3 := U_DG.(ModalState.dg_state_Ex_3) in
  let Ex_4 := U_DG.(ModalState.dg_state_Ex_4) in
  let Ex_5 := U_DG.(ModalState.dg_state_Ex_5) in
  let Ex_6 := U_DG.(ModalState.dg_state_Ex_6) in
  let Ex_7 := U_DG.(ModalState.dg_state_Ex_7) in
  let Ex_8 := U_DG.(ModalState.dg_state_Ex_8) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let expr1 := (5 / 9) in
  let expr2 := (sqrt (3 / 5)) in
  let expr3 := (expr2 * f_1) in
  let expr4 := ((2 / 5 : R) * f_2) in
  let expr5 := ((f_0 - expr3) + expr4) in
  let expr6 := (-(expr2)) in
  let expr7 := (expr2 * f_4) in
  let expr8 := ((2 / 5 : R) * f_5) in
  let expr9 := ((f_3 - expr7) + expr8) in
  let expr10 := (expr2 * f_7) in
  let expr11 := ((2 / 5 : R) * f_8) in
  let expr12 := ((f_6 - expr10) + expr11) in
  let expr13 := ((2 / 5 : R) * expr12) in
  let expr14 := (expr5 + (expr6 * expr9) + expr13) in
  let expr15 := (vx * expr14) in
  let expr16 := (8 / 9) in
  let expr17 := (f_0 - ((1 / 2 : R) * f_2)) in
  let expr18 := (f_3 - ((1 / 2 : R) * f_5)) in
  let expr19 := (f_6 - ((1 / 2 : R) * f_8)) in
  let expr20 := ((2 / 5 : R) * expr19) in
  let expr21 := (expr17 + (expr6 * expr18) + expr20) in
  let expr22 := ((f_0 + expr3) + expr4) in
  let expr23 := ((f_3 + expr7) + expr8) in
  let expr24 := ((f_6 + expr10) + expr11) in
  let expr25 := ((2 / 5 : R) * expr24) in
  let expr26 := (expr22 + (expr6 * expr23) + expr25) in
  let expr27 := (vx * expr26) in
  let expr28 := (((expr1 * expr15) + (expr16 * (vx * expr21))) + (expr1 * expr27)) in
  let expr29 := (expr5 - ((1 / 2 : R) * expr12)) in
  let expr30 := (vx * expr29) in
  let expr31 := (expr17 - ((1 / 2 : R) * expr19)) in
  let expr32 := (expr22 - ((1 / 2 : R) * expr24)) in
  let expr33 := (vx * expr32) in
  let expr34 := (((expr1 * expr30) + (expr16 * (vx * expr31))) + (expr1 * expr33)) in
  let expr35 := (expr5 + (expr2 * expr9) + expr13) in
  let expr36 := (vx * expr35) in
  let expr37 := (expr17 + (expr2 * expr18) + expr20) in
  let expr38 := (expr22 + (expr2 * expr23) + expr25) in
  let expr39 := (vx * expr38) in
  let expr40 := (((expr1 * expr36) + (expr16 * (vx * expr37))) + (expr1 * expr39)) in
  let expr41 := (expr1 * 0) in
  let expr42 := ((expr41 + (expr16 * 0)) + expr41) in
  let expr43 := (expr1 * expr42) in
  let expr44 := ((expr43 + (expr16 * expr42)) + expr43) in
  let expr45 := ((5 / 3) * expr2) in
  let expr46 := (expr45 * (expr27 - expr15)) in
  let expr47 := (expr45 * (expr33 - expr30)) in
  let expr48 := (expr45 * (expr39 - expr36)) in
  let expr49 := (expr45 * (0 - 0)) in
  let expr50 := (expr1 * expr49) in
  let expr51 := ((expr50 + (expr16 * expr49)) + expr50) in
  let expr52 := (expr1 * expr2) in
  let expr53 := (expr52 * (expr42 - expr42)) in
  let expr54 := (expr52 * (expr49 - expr49)) in
  let expr55 := (expr1 * ((2 / 5 : R) * expr42)) in
  let expr56 := ((expr55 + (-((expr16 * ((1 / 2 : R) * expr42))))) + expr55) in
  let expr57 := (expr1 * ((2 / 5 : R) * expr49)) in
  let expr58 := ((expr57 + (-((expr16 * ((1 / 2 : R) * expr49))))) + expr57) in
  let expr59 := (expr2 * Ex_1) in
  let expr60 := ((2 / 5 : R) * Ex_2) in
  let expr61 := ((Ex_0 - expr59) + expr60) in
  let expr62 := (expr2 * Ex_4) in
  let expr63 := ((2 / 5 : R) * Ex_5) in
  let expr64 := ((Ex_3 - expr62) + expr63) in
  let expr65 := (expr2 * Ex_7) in
  let expr66 := ((2 / 5 : R) * Ex_8) in
  let expr67 := ((Ex_6 - expr65) + expr66) in
  let expr68 := ((2 / 5 : R) * expr67) in
  let expr69 := (((q * (expr61 + (expr6 * expr64) + expr68)) * expr14) / m) in
  let expr70 := (((q * (expr61 + (expr2 * expr64) + expr68)) * expr35) / m) in
  let expr71 := (((expr1 * expr69) + (expr16 * (((q * (expr61 - ((1 / 2 : R) * expr67))) * expr29) / m))) + (expr1 *
    expr70)) in
  let expr72 := (Ex_0 - ((1 / 2 : R) * Ex_2)) in
  let expr73 := (Ex_3 - ((1 / 2 : R) * Ex_5)) in
  let expr74 := (Ex_6 - ((1 / 2 : R) * Ex_8)) in
  let expr75 := ((2 / 5 : R) * expr74) in
  let expr76 := (((q * (expr72 + (expr6 * expr73) + expr75)) * expr21) / m) in
  let expr77 := (((q * (expr72 + (expr2 * expr73) + expr75)) * expr37) / m) in
  let expr78 := (((expr1 * expr76) + (expr16 * (((q * (expr72 - ((1 / 2 : R) * expr74))) * expr31) / m))) + (expr1 *
    expr77)) in
  let expr79 := ((Ex_0 + expr59) + expr60) in
  let expr80 := ((Ex_3 + expr62) + expr63) in
  let expr81 := ((Ex_6 + expr65) + expr66) in
  let expr82 := ((2 / 5 : R) * expr81) in
  let expr83 := (((q * (expr79 + (expr6 * expr80) + expr82)) * expr26) / m) in
  let expr84 := (((q * (expr79 + (expr2 * expr80) + expr82)) * expr38) / m) in
  let expr85 := (((expr1 * expr83) + (expr16 * (((q * (expr79 - ((1 / 2 : R) * expr81))) * expr32) / m))) + (expr1 *
    expr84)) in
  let expr86 := (expr45 * (expr70 - expr69)) in
  let expr87 := (expr45 * (expr77 - expr76)) in
  let expr88 := (expr45 * (expr84 - expr83)) in
  {|
    VolumeIntegral.dg_volume_integral_f_0 := 0;
    VolumeIntegral.dg_volume_integral_f_1 := (((expr1 * expr28) + (expr16 * expr34)) + (expr1 * expr40));
    VolumeIntegral.dg_volume_integral_f_2 := (((expr1 * expr46) + (expr16 * expr47)) + (expr1 * expr48));
    VolumeIntegral.dg_volume_integral_f_3 := 0;
    VolumeIntegral.dg_volume_integral_f_4 := (expr52 * (expr40 - expr28));
    VolumeIntegral.dg_volume_integral_f_5 := (expr52 * (expr48 - expr46));
    VolumeIntegral.dg_volume_integral_f_6 := 0;
    VolumeIntegral.dg_volume_integral_f_7 := (((expr1 * ((2 / 5 : R) * expr28)) + (-((expr16 * ((1 / 2 : R) *
      expr34))))) + (expr1 * ((2 / 5 : R) * expr40)));
    VolumeIntegral.dg_volume_integral_f_8 := (((expr1 * ((2 / 5 : R) * expr46)) + (-((expr16 * ((1 / 2 : R) *
      expr47))))) + (expr1 * ((2 / 5 : R) * expr48)));
    VolumeIntegral.dg_volume_integral_Ex_0 := 0;
    VolumeIntegral.dg_volume_integral_Ex_1 := expr44;
    VolumeIntegral.dg_volume_integral_Ex_2 := expr51;
    VolumeIntegral.dg_volume_integral_Ex_3 := 0;
    VolumeIntegral.dg_volume_integral_Ex_4 := expr53;
    VolumeIntegral.dg_volume_integral_Ex_5 := expr54;
    VolumeIntegral.dg_volume_integral_Ex_6 := 0;
    VolumeIntegral.dg_volume_integral_Ex_7 := expr56;
    VolumeIntegral.dg_volume_integral_Ex_8 := expr58;
  |}.

Definition vxVolumeIntegralExprs (C : Coordinates.t) (P : Parameters.t) (U_DG : ModalState.t) : VolumeIntegral.t :=
  let x := C.(Coordinates.x) in
  let vx := C.(Coordinates.vx) in
  let f_0 := U_DG.(ModalState.dg_state_f_0) in
  let f_1 := U_DG.(ModalState.dg_state_f_1) in
  let f_2 := U_DG.(ModalState.dg_state_f_2) in
  let f_3 := U_DG.(ModalState.dg_state_f_3) in
  let f_4 := U_DG.(ModalState.dg_state_f_4) in
  let f_5 := U_DG.(ModalState.dg_state_f_5) in
  let f_6 := U_DG.(ModalState.dg_state_f_6) in
  let f_7 := U_DG.(ModalState.dg_state_f_7) in
  let f_8 := U_DG.(ModalState.dg_state_f_8) in
  let Ex_0 := U_DG.(ModalState.dg_state_Ex_0) in
  let Ex_1 := U_DG.(ModalState.dg_state_Ex_1) in
  let Ex_2 := U_DG.(ModalState.dg_state_Ex_2) in
  let Ex_3 := U_DG.(ModalState.dg_state_Ex_3) in
  let Ex_4 := U_DG.(ModalState.dg_state_Ex_4) in
  let Ex_5 := U_DG.(ModalState.dg_state_Ex_5) in
  let Ex_6 := U_DG.(ModalState.dg_state_Ex_6) in
  let Ex_7 := U_DG.(ModalState.dg_state_Ex_7) in
  let Ex_8 := U_DG.(ModalState.dg_state_Ex_8) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  let expr1 := (5 / 9) in
  let expr2 := (sqrt (3 / 5)) in
  let expr3 := (expr2 * f_1) in
  let expr4 := ((2 / 5 : R) * f_2) in
  let expr5 := ((f_0 - expr3) + expr4) in
  let expr6 := (-(expr2)) in
  let expr7 := (expr2 * f_4) in
  let expr8 := ((2 / 5 : R) * f_5) in
  let expr9 := ((f_3 - expr7) + expr8) in
  let expr10 := (expr2 * f_7) in
  let expr11 := ((2 / 5 : R) * f_8) in
  let expr12 := ((f_6 - expr10) + expr11) in
  let expr13 := ((2 / 5 : R) * expr12) in
  let expr14 := (expr5 + (expr6 * expr9) + expr13) in
  let expr15 := (vx * expr14) in
  let expr16 := (8 / 9) in
  let expr17 := (f_0 - ((1 / 2 : R) * f_2)) in
  let expr18 := (f_3 - ((1 / 2 : R) * f_5)) in
  let expr19 := (f_6 - ((1 / 2 : R) * f_8)) in
  let expr20 := ((2 / 5 : R) * expr19) in
  let expr21 := (expr17 + (expr6 * expr18) + expr20) in
  let expr22 := ((f_0 + expr3) + expr4) in
  let expr23 := ((f_3 + expr7) + expr8) in
  let expr24 := ((f_6 + expr10) + expr11) in
  let expr25 := ((2 / 5 : R) * expr24) in
  let expr26 := (expr22 + (expr6 * expr23) + expr25) in
  let expr27 := (vx * expr26) in
  let expr28 := (((expr1 * expr15) + (expr16 * (vx * expr21))) + (expr1 * expr27)) in
  let expr29 := (expr5 - ((1 / 2 : R) * expr12)) in
  let expr30 := (vx * expr29) in
  let expr31 := (expr17 - ((1 / 2 : R) * expr19)) in
  let expr32 := (expr22 - ((1 / 2 : R) * expr24)) in
  let expr33 := (vx * expr32) in
  let expr34 := (((expr1 * expr30) + (expr16 * (vx * expr31))) + (expr1 * expr33)) in
  let expr35 := (expr5 + (expr2 * expr9) + expr13) in
  let expr36 := (vx * expr35) in
  let expr37 := (expr17 + (expr2 * expr18) + expr20) in
  let expr38 := (expr22 + (expr2 * expr23) + expr25) in
  let expr39 := (vx * expr38) in
  let expr40 := (((expr1 * expr36) + (expr16 * (vx * expr37))) + (expr1 * expr39)) in
  let expr41 := (expr1 * 0) in
  let expr42 := ((expr41 + (expr16 * 0)) + expr41) in
  let expr43 := (expr1 * expr42) in
  let expr44 := ((expr43 + (expr16 * expr42)) + expr43) in
  let expr45 := ((5 / 3) * expr2) in
  let expr46 := (expr45 * (expr27 - expr15)) in
  let expr47 := (expr45 * (expr33 - expr30)) in
  let expr48 := (expr45 * (expr39 - expr36)) in
  let expr49 := (expr45 * (0 - 0)) in
  let expr50 := (expr1 * expr49) in
  let expr51 := ((expr50 + (expr16 * expr49)) + expr50) in
  let expr52 := (expr1 * expr2) in
  let expr53 := (expr52 * (expr42 - expr42)) in
  let expr54 := (expr52 * (expr49 - expr49)) in
  let expr55 := (expr1 * ((2 / 5 : R) * expr42)) in
  let expr56 := ((expr55 + (-((expr16 * ((1 / 2 : R) * expr42))))) + expr55) in
  let expr57 := (expr1 * ((2 / 5 : R) * expr49)) in
  let expr58 := ((expr57 + (-((expr16 * ((1 / 2 : R) * expr49))))) + expr57) in
  let expr59 := (expr2 * Ex_1) in
  let expr60 := ((2 / 5 : R) * Ex_2) in
  let expr61 := ((Ex_0 - expr59) + expr60) in
  let expr62 := (expr2 * Ex_4) in
  let expr63 := ((2 / 5 : R) * Ex_5) in
  let expr64 := ((Ex_3 - expr62) + expr63) in
  let expr65 := (expr2 * Ex_7) in
  let expr66 := ((2 / 5 : R) * Ex_8) in
  let expr67 := ((Ex_6 - expr65) + expr66) in
  let expr68 := ((2 / 5 : R) * expr67) in
  let expr69 := (((q * (expr61 + (expr6 * expr64) + expr68)) * expr14) / m) in
  let expr70 := (((q * (expr61 + (expr2 * expr64) + expr68)) * expr35) / m) in
  let expr71 := (((expr1 * expr69) + (expr16 * (((q * (expr61 - ((1 / 2 : R) * expr67))) * expr29) / m))) + (expr1 *
    expr70)) in
  let expr72 := (Ex_0 - ((1 / 2 : R) * Ex_2)) in
  let expr73 := (Ex_3 - ((1 / 2 : R) * Ex_5)) in
  let expr74 := (Ex_6 - ((1 / 2 : R) * Ex_8)) in
  let expr75 := ((2 / 5 : R) * expr74) in
  let expr76 := (((q * (expr72 + (expr6 * expr73) + expr75)) * expr21) / m) in
  let expr77 := (((q * (expr72 + (expr2 * expr73) + expr75)) * expr37) / m) in
  let expr78 := (((expr1 * expr76) + (expr16 * (((q * (expr72 - ((1 / 2 : R) * expr74))) * expr31) / m))) + (expr1 *
    expr77)) in
  let expr79 := ((Ex_0 + expr59) + expr60) in
  let expr80 := ((Ex_3 + expr62) + expr63) in
  let expr81 := ((Ex_6 + expr65) + expr66) in
  let expr82 := ((2 / 5 : R) * expr81) in
  let expr83 := (((q * (expr79 + (expr6 * expr80) + expr82)) * expr26) / m) in
  let expr84 := (((q * (expr79 + (expr2 * expr80) + expr82)) * expr38) / m) in
  let expr85 := (((expr1 * expr83) + (expr16 * (((q * (expr79 - ((1 / 2 : R) * expr81))) * expr32) / m))) + (expr1 *
    expr84)) in
  let expr86 := (expr45 * (expr70 - expr69)) in
  let expr87 := (expr45 * (expr77 - expr76)) in
  let expr88 := (expr45 * (expr84 - expr83)) in
  {|
    VolumeIntegral.dg_volume_integral_f_0 := 0;
    VolumeIntegral.dg_volume_integral_f_1 := 0;
    VolumeIntegral.dg_volume_integral_f_2 := 0;
    VolumeIntegral.dg_volume_integral_f_3 := (((expr1 * expr71) + (expr16 * expr78)) + (expr1 * expr85));
    VolumeIntegral.dg_volume_integral_f_4 := (expr52 * (expr85 - expr71));
    VolumeIntegral.dg_volume_integral_f_5 := (((expr1 * ((2 / 5 : R) * expr71)) + (-((expr16 * ((1 / 2 : R) *
      expr78))))) + (expr1 * ((2 / 5 : R) * expr85)));
    VolumeIntegral.dg_volume_integral_f_6 := (((expr1 * expr86) + (expr16 * expr87)) + (expr1 * expr88));
    VolumeIntegral.dg_volume_integral_f_7 := (expr52 * (expr88 - expr86));
    VolumeIntegral.dg_volume_integral_f_8 := (((expr1 * ((2 / 5 : R) * expr86)) + (-((expr16 * ((1 / 2 : R) *
      expr87))))) + (expr1 * ((2 / 5 : R) * expr88)));
    VolumeIntegral.dg_volume_integral_Ex_0 := 0;
    VolumeIntegral.dg_volume_integral_Ex_1 := 0;
    VolumeIntegral.dg_volume_integral_Ex_2 := 0;
    VolumeIntegral.dg_volume_integral_Ex_3 := expr44;
    VolumeIntegral.dg_volume_integral_Ex_4 := expr53;
    VolumeIntegral.dg_volume_integral_Ex_5 := expr56;
    VolumeIntegral.dg_volume_integral_Ex_6 := expr51;
    VolumeIntegral.dg_volume_integral_Ex_7 := expr54;
    VolumeIntegral.dg_volume_integral_Ex_8 := expr58;
  |}.

Definition volumeIntegrals (C : Coordinates.t) (P : Parameters.t) (U_DG : ModalState.t) : VolumeIntegral2D.t :=
  {|
    VolumeIntegral2D.xVolumeIntegral := xVolumeIntegralExprs C P U_DG;
    VolumeIntegral2D.vxVolumeIntegral := vxVolumeIntegralExprs C P U_DG;
  |}.

Theorem xVolumeIntegralConsistent (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_f_0 := U.(State.f);
        ModalState.dg_state_f_1 := 0;
        ModalState.dg_state_f_2 := 0;
        ModalState.dg_state_f_3 := 0;
        ModalState.dg_state_f_4 := 0;
        ModalState.dg_state_f_5 := 0;
        ModalState.dg_state_f_6 := 0;
        ModalState.dg_state_f_7 := 0;
        ModalState.dg_state_f_8 := 0;
        ModalState.dg_state_Ex_0 := U.(State.Ex);
        ModalState.dg_state_Ex_1 := 0;
        ModalState.dg_state_Ex_2 := 0;
        ModalState.dg_state_Ex_3 := 0;
        ModalState.dg_state_Ex_4 := 0;
        ModalState.dg_state_Ex_5 := 0;
        ModalState.dg_state_Ex_6 := 0;
        ModalState.dg_state_Ex_7 := 0;
        ModalState.dg_state_Ex_8 := 0;
      |} in
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_f_0)) = 0 /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Ex_0)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ]].
Qed.

Theorem vxVolumeIntegralConsistent (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_f_0 := U.(State.f);
        ModalState.dg_state_f_1 := 0;
        ModalState.dg_state_f_2 := 0;
        ModalState.dg_state_f_3 := 0;
        ModalState.dg_state_f_4 := 0;
        ModalState.dg_state_f_5 := 0;
        ModalState.dg_state_f_6 := 0;
        ModalState.dg_state_f_7 := 0;
        ModalState.dg_state_f_8 := 0;
        ModalState.dg_state_Ex_0 := U.(State.Ex);
        ModalState.dg_state_Ex_1 := 0;
        ModalState.dg_state_Ex_2 := 0;
        ModalState.dg_state_Ex_3 := 0;
        ModalState.dg_state_Ex_4 := 0;
        ModalState.dg_state_Ex_5 := 0;
        ModalState.dg_state_Ex_6 := 0;
        ModalState.dg_state_Ex_7 := 0;
        ModalState.dg_state_Ex_8 := 0;
      |} in
    ((vxVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_f_0)) = 0 /\
    ((vxVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Ex_0)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ]].
Qed.

Theorem xVolumeIntegralLinearityPreservation (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_f_0 := U.(State.f);
        ModalState.dg_state_f_1 := 0;
        ModalState.dg_state_f_2 := 0;
        ModalState.dg_state_f_3 := 0;
        ModalState.dg_state_f_4 := 0;
        ModalState.dg_state_f_5 := 0;
        ModalState.dg_state_f_6 := 0;
        ModalState.dg_state_f_7 := 0;
        ModalState.dg_state_f_8 := 0;
        ModalState.dg_state_Ex_0 := U.(State.Ex);
        ModalState.dg_state_Ex_1 := 0;
        ModalState.dg_state_Ex_2 := 0;
        ModalState.dg_state_Ex_3 := 0;
        ModalState.dg_state_Ex_4 := 0;
        ModalState.dg_state_Ex_5 := 0;
        ModalState.dg_state_Ex_6 := 0;
        ModalState.dg_state_Ex_7 := 0;
        ModalState.dg_state_Ex_8 := 0;
      |} in
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_f_1)) = 4 * (xFluxExprs C P U).(Flux.flux_f) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Ex_1)) = 4 * (xFluxExprs C P U).(Flux.flux_Ex).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ]].
Qed.

Theorem vxVolumeIntegralLinearityPreservation (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_f_0 := U.(State.f);
        ModalState.dg_state_f_1 := 0;
        ModalState.dg_state_f_2 := 0;
        ModalState.dg_state_f_3 := 0;
        ModalState.dg_state_f_4 := 0;
        ModalState.dg_state_f_5 := 0;
        ModalState.dg_state_f_6 := 0;
        ModalState.dg_state_f_7 := 0;
        ModalState.dg_state_f_8 := 0;
        ModalState.dg_state_Ex_0 := U.(State.Ex);
        ModalState.dg_state_Ex_1 := 0;
        ModalState.dg_state_Ex_2 := 0;
        ModalState.dg_state_Ex_3 := 0;
        ModalState.dg_state_Ex_4 := 0;
        ModalState.dg_state_Ex_5 := 0;
        ModalState.dg_state_Ex_6 := 0;
        ModalState.dg_state_Ex_7 := 0;
        ModalState.dg_state_Ex_8 := 0;
      |} in
    ((vxVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_f_3)) = 4 * (vxFluxExprs C P U).(Flux.flux_f) /\
    ((vxVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Ex_3)) = 4 * (vxFluxExprs C P U).(Flux.flux_Ex).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ]].
Qed.

End es_vlasov_1x1v_p2_modal_dg.

  Module es_vlasov_1x1v_ssp_rk3.

Import es_vlasov_1x1v.

Module Stage.
    Record t := mk {
        stage_f : R;
  stage_Ex : R;
    }.
End Stage.

Module StageFamily.
    Record t := mk {
        stage1 : Stage.t;
  stage2 : Stage.t;
  stage3 : Stage.t;
    }.
End StageFamily.

Module Stages2D.
    Record t := mk {
        xStageFamily : StageFamily.t;
  vxStageFamily : StageFamily.t;
  sourceStageFamily : StageFamily.t;
    }.
End Stages2D.

Definition xStageFamilyExprs (C0 : Coordinates.t) (C1 : Coordinates.t) (C2 : Coordinates.t)
    (U0 : State.t) (U1 : State.t) (U2 : State.t) (U0_RHS : State.t) (U1_RHS : State.t) (U2_RHS : State.t)
    (P : Parameters.t) (dt : R) : StageFamily.t :=  let x0 := C0.(Coordinates.x) in
  let x1 := C1.(Coordinates.x) in
  let x2 := C2.(Coordinates.x) in
  let vx0 := C0.(Coordinates.vx) in
  let vx1 := C1.(Coordinates.vx) in
  let vx2 := C2.(Coordinates.vx) in
  let f0 := U0.(State.f) in
  let f1 := U1.(State.f) in
  let f2 := U2.(State.f) in
  let Ex0 := U0.(State.Ex) in
  let Ex1 := U1.(State.Ex) in
  let Ex2 := U2.(State.Ex) in
  let f0_rhs := U0_RHS.(State.f) in
  let f1_rhs := U1_RHS.(State.f) in
  let f2_rhs := U2_RHS.(State.f) in
  let Ex0_rhs := U0_RHS.(State.Ex) in
  let Ex1_rhs := U1_RHS.(State.Ex) in
  let Ex2_rhs := U2_RHS.(State.Ex) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  {|
    StageFamily.stage1 :=
      {|
        Stage.stage_f := (f0 + (dt * f0_rhs));
        Stage.stage_Ex := (Ex0 + (dt * Ex0_rhs));
      |};
    StageFamily.stage2 :=
      {|
        Stage.stage_f := (((3 / 4 : R) * f0) + ((1 / 4 : R) * (f1 + (dt * f1_rhs))));
        Stage.stage_Ex := (((3 / 4 : R) * Ex0) + ((1 / 4 : R) * (Ex1 + (dt * Ex1_rhs))));
      |};
    StageFamily.stage3 :=
      {|
        Stage.stage_f := (((1 / 3) * f0) + ((2 / 3) * (f2 + (dt * f2_rhs))));
        Stage.stage_Ex := (((1 / 3) * Ex0) + ((2 / 3) * (Ex2 + (dt * Ex2_rhs))));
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
  let f0 := U0.(State.f) in
  let f1 := U1.(State.f) in
  let f2 := U2.(State.f) in
  let Ex0 := U0.(State.Ex) in
  let Ex1 := U1.(State.Ex) in
  let Ex2 := U2.(State.Ex) in
  let f0_rhs := U0_RHS.(State.f) in
  let f1_rhs := U1_RHS.(State.f) in
  let f2_rhs := U2_RHS.(State.f) in
  let Ex0_rhs := U0_RHS.(State.Ex) in
  let Ex1_rhs := U1_RHS.(State.Ex) in
  let Ex2_rhs := U2_RHS.(State.Ex) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  {|
    StageFamily.stage1 :=
      {|
        Stage.stage_f := (f0 + (dt * f0_rhs));
        Stage.stage_Ex := (Ex0 + (dt * Ex0_rhs));
      |};
    StageFamily.stage2 :=
      {|
        Stage.stage_f := (((3 / 4 : R) * f0) + ((1 / 4 : R) * (f1 + (dt * f1_rhs))));
        Stage.stage_Ex := (((3 / 4 : R) * Ex0) + ((1 / 4 : R) * (Ex1 + (dt * Ex1_rhs))));
      |};
    StageFamily.stage3 :=
      {|
        Stage.stage_f := (((1 / 3) * f0) + ((2 / 3) * (f2 + (dt * f2_rhs))));
        Stage.stage_Ex := (((1 / 3) * Ex0) + ((2 / 3) * (Ex2 + (dt * Ex2_rhs))));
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
  let f0 := U0.(State.f) in
  let f1 := U1.(State.f) in
  let f2 := U2.(State.f) in
  let Ex0 := U0.(State.Ex) in
  let Ex1 := U1.(State.Ex) in
  let Ex2 := U2.(State.Ex) in
  let f0_rhs := U0_RHS.(State.f) in
  let f1_rhs := U1_RHS.(State.f) in
  let f2_rhs := U2_RHS.(State.f) in
  let Ex0_rhs := U0_RHS.(State.Ex) in
  let Ex1_rhs := U1_RHS.(State.Ex) in
  let Ex2_rhs := U2_RHS.(State.Ex) in
  let q := P.(Parameters.q) in
  let m := P.(Parameters.m) in
  {|
    StageFamily.stage1 :=
      {|
        Stage.stage_f := (f0 + (dt * f0_rhs));
        Stage.stage_Ex := (Ex0 + (dt * Ex0_rhs));
      |};
    StageFamily.stage2 :=
      {|
        Stage.stage_f := (((3 / 4 : R) * f0) + ((1 / 4 : R) * (f1 + (dt * f1_rhs))));
        Stage.stage_Ex := (((3 / 4 : R) * Ex0) + ((1 / 4 : R) * (Ex1 + (dt * Ex1_rhs))));
      |};
    StageFamily.stage3 :=
      {|
        Stage.stage_f := (((1 / 3) * f0) + ((2 / 3) * (f2 + (dt * f2_rhs))));
        Stage.stage_Ex := (((1 / 3) * Ex0) + ((2 / 3) * (Ex2 + (dt * Ex2_rhs))));
      |};
  |}.

Definition stages (C0 : Coordinates.t) (C1 : Coordinates.t) (C2 : Coordinates.t) (U0 : State.t) (U1 : State.t) (U2 : State.t)
    (U0_RHS : State.t) (U1_RHS : State.t) (U2_RHS : State.t)
    (P : Parameters.t) (dt : R) : Stages2D.t :=
  {|
    Stages2D.xStageFamily := xStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt;
    Stages2D.vxStageFamily := vxStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt;
    Stages2D.sourceStageFamily := sourceStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt;
  |}.

Theorem xStageConsistency (C : Coordinates.t) (U : State.t) (U_RHS : State.t) (P : Parameters.t) :
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_f)) = U.(State.f) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_f)) = U.(State.f) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_f)) = U.(State.f) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Ex)) = U.(State.Ex).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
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
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Ex)) = U.(State.Ex).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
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
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Ex)) = U.(State.Ex).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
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
      |} in
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_f)) = U.(State.f) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_f)) = U.(State.f) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_f)) = U.(State.f) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Ex)) = U.(State.Ex).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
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
      |} in
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_f)) = U.(State.f) /\
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_f)) = U.(State.f) /\
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_f)) = U.(State.f) /\
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((vxStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Ex)) = U.(State.Ex).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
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
      |} in
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_f)) = U.(State.f) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_f)) = U.(State.f) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_f)) = U.(State.f) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Ex)) = U.(State.Ex).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

End es_vlasov_1x1v_ssp_rk3.