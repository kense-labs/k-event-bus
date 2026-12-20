---- MODULE Contract ----
\* sync: 71eb6191dfdd7e9ee4ad32253b2af4ee80090ca9
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@71eb619
\* anchor accepted: verification/model.k:5@71eb619
\* anchor post: verification/model.k:5@71eb619
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {7,10,14,15}
Observed == {7,10,14,15}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@71eb619
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
