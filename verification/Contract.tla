---- MODULE Contract ----
\* sync: 5887a3f3e774aa2027c6e1fe8c1f7532f84891e4
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@5887a3f
\* anchor accepted: verification/model.k:5@5887a3f
\* anchor post: verification/model.k:5@5887a3f
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {9,17,18,19}
Observed == {9,17,18,19}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@5887a3f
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
