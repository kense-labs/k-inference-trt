---- MODULE Contract ----
\* sync: f3f932c55f1b2d3925ec1123b5214aa7abf9e1fa
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@f3f932c
\* anchor accepted: verification/model.k:5@f3f932c
\* anchor post: verification/model.k:5@f3f932c
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2,3,5,6,7,9,10,11}
Observed == {1,2,3,5,6,7,9,10,11}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@f3f932c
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
