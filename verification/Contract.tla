---- MODULE Contract ----
\* sync: 8c3435a9e3be41b447e017b118edf016ca8ccbf1
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@8c3435a
\* anchor accepted: verification/model.k:5@8c3435a
\* anchor post: verification/model.k:5@8c3435a
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4,6,8}
Observed == {4,6,8}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@8c3435a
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
