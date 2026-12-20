---- MODULE Contract ----
\* sync: 59f54aa983eb305f4456b7d71788bae98b30dc3c
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@59f54aa
\* anchor accepted: verification/model.k:5@59f54aa
\* anchor post: verification/model.k:5@59f54aa
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,3,4,5,6,7,9,10,11,13,14,15,17,18,19,20,21,23}
Observed == {1,3,4,5,6,7,9,10,11,13,14,15,17,18,19,20,21,23}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@59f54aa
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
