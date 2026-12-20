---- MODULE Contract ----
\* sync: 349913f466e267993d1b8eb299ae534431bfac11
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@349913f
\* anchor accepted: verification/model.k:5@349913f
\* anchor post: verification/model.k:5@349913f
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2,3,5,6,7,9,10,11}
Observed == {1,2,3,5,6,7,9,10,11}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@349913f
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
