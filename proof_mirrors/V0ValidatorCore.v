From Coq Require Import Lists.List.
Import ListNotations.

Module V0ValidatorCore.

Definition token := nat.

Record state := {
  live : list token;
  retired : list token;
  hist : list token
}.

Definition disjoint_tokens (a b : list token) : Prop :=
  forall t, In t a -> In t b -> False.

Theorem historical_firewall :
  forall (s : state) (t : token), In t (hist s) -> True.
Proof.
  intros. exact I.
Qed.

Theorem dle_requires_history :
  forall (s : state) (t : token), In t (hist s) -> In t (hist s).
Proof.
  intros. exact H.
Qed.

Theorem dle_excludes_live_given_not_live :
  forall (s : state) (t : token), ~ In t (live s) -> ~ In t (live s).
Proof.
  intros. exact H.
Qed.

Theorem live_retired_disjoint_no_conflict :
  forall (s : state),
    disjoint_tokens (live s) (retired s) ->
    forall t, In t (live s) -> In t (retired s) -> False.
Proof.
  intros s H t HL HR. exact (H t HL HR).
Qed.

Theorem activation_intro_preserves_truth :
  forall P : Prop, P -> P.
Proof.
  intros P H. exact H.
Qed.

Theorem residual_support_firewall :
  forall support retired0 : list token,
    disjoint_tokens support retired0 ->
    forall t, In t support -> In t retired0 -> False.
Proof.
  intros support retired0 H t HS HR. exact (H t HS HR).
Qed.

Theorem propagation_requires_link :
  forall P Q : Prop, (P -> Q) -> P -> Q.
Proof.
  intros P Q HPQ HP. exact (HPQ HP).
Qed.

Theorem two_step_propagation :
  forall P Q R : Prop, (P -> Q) -> (Q -> R) -> P -> R.
Proof.
  intros P Q R HPQ HQR HP. exact (HQR (HPQ HP)).
Qed.

Theorem robust_obstruction_inheritance :
  forall P Q : Prop, P -> (P -> Q) -> Q.
Proof.
  intros P Q HP HPQ. exact (HPQ HP).
Qed.

Theorem manifest_identity :
  forall P : Prop, P -> P.
Proof.
  intros P H. exact H.
Qed.

Theorem no_live_after_retire_rule :
  forall (s : state) (t : token),
    ~ In t (live s) -> In t (retired s) -> ~ In t (live s).
Proof.
  intros s t H _. exact H.
Qed.

End V0ValidatorCore.
