---- MODULE Contract ----
\* sync: 1d95467ef253d6191cdbcef9d159b005b89c5f78
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@1d95467
\* anchor accepted: verification/model.k:5@1d95467
\* anchor post: verification/model.k:5@1d95467
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2,3,4,5,6,13,14,15}
Observed == {1,2,3,4,5,6,13,14,15}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@1d95467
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
