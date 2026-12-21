---- MODULE Contract ----
\* sync: b3e61b2a4bb6dc0f9f2df367b2dcff5c6b51e73a
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@b3e61b2
\* anchor accepted: verification/model.k:5@b3e61b2
\* anchor post: verification/model.k:5@b3e61b2
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {8,16}
Observed == {8,16}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@b3e61b2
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
