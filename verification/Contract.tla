---- MODULE Contract ----
\* sync: b5da40484955323943372ce63ab665eb8c9e7a7d
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@b5da404
\* anchor accepted: verification/model.k:5@b5da404
\* anchor post: verification/model.k:5@b5da404
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {14,15,16,19,20,24}
Observed == {14,15,16,19,20,24}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@b5da404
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
