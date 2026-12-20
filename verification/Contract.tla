---- MODULE Contract ----
\* sync: 7dd78746ef05331a6a2c64220973def3a716972a
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@7dd7874
\* anchor accepted: verification/model.k:5@7dd7874
\* anchor post: verification/model.k:5@7dd7874
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4,6}
Observed == {4,6}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@7dd7874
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
