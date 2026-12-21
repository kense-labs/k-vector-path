---- MODULE Contract ----
\* sync: 5bd84ec31e73b2f8ab380b508c3a5fb8d51eb537
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@5bd84ec
\* anchor accepted: verification/model.k:5@5bd84ec
\* anchor post: verification/model.k:5@5bd84ec
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4,6}
Observed == {4,6}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@5bd84ec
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
