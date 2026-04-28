(define-fun randomness-mapping-VIEW-ignore
    (
        (old-ctr-left Int)
        (old-ctr-right Int)
        (sample-left SampleId)
        (sample-right SampleId)
        (ctr-left Int)
        (ctr-right Int)
    )
    Bool
    (or
        (and
            (= ctr-left old-ctr-left)
            (= ctr-right old-ctr-right)
            (= sample-left (sample-id "view" "VIEW" "rC"))
            (= sample-right (sample-id "sim" "SIM" "rC"))

        )
        (and
            (= ctr-left old-ctr-left)
            (= ctr-right old-ctr-right)
            (= sample-left (sample-id "view" "VIEW" "rA"))
            (= sample-right (sample-id "sim" "SIM" "rA"))
        )
        (and
            (= ctr-left old-ctr-left)
            (= ctr-right old-ctr-right)
            (= sample-left (sample-id "view" "VIEW" "rACC"))
            (= sample-right (sample-id "sim" "SIM" "rACC"))
        )
        (and
            (= ctr-left old-ctr-left)
            (= ctr-right old-ctr-right)
            (= sample-left (sample-id "view" "VIEW" "rBC"))
            (= sample-right (sample-id "sim" "SIM" "rBC"))
        )
    )
)

(define-fun randomness-mapping-VIEW
    (
        (old-ctr-left Int)
        (old-ctr-right Int)
        (sample-left SampleId)
        (sample-right SampleId)
        (ctr-left Int)
        (ctr-right Int)
    )
    Bool
    false
)

(define-fun randomness-mapping-SETA
    (
        (old-ctr-left Int)
        (old-ctr-right Int)
        (sample-left SampleId)
        (sample-right SampleId)
        (ctr-left Int)
        (ctr-right Int)
    )
    Bool
    false
)


(define-fun randomness-mapping-SETC
    (
        (old-ctr-left Int)
        (old-ctr-right Int)
        (sample-left SampleId)
        (sample-right SampleId)
        (ctr-left Int)
        (ctr-right Int)
    )
    Bool
    false
)

(define-state-relation relation-rand-is-eq
    (
        (state-left <GameState_ANDrealC_<$<!n!>$>>)
        (state-right <GameState_ANDidealC_<$<!n!>$>>)
    )
    (and 
        (rand-is-eq 
            (sample-id "view" "VIEW" "rC")
            (sample-id "sim" "SIM" "rC")
            (get-rand-ctr-ANDrealC (sample-id "view" "VIEW" "rC"))
            (get-rand-ctr-ANDidealC (sample-id "sim" "SIM" "rC"))
        )
        (rand-is-eq 
            (sample-id "view" "VIEW" "rA")
            (sample-id "sim" "SIM" "rA")
            (get-rand-ctr-ANDrealC (sample-id "view" "VIEW" "rA"))
            (get-rand-ctr-ANDidealC (sample-id "sim" "SIM" "rA"))
        )
        (rand-is-eq 
            (sample-id "view" "VIEW" "rACC")
            (sample-id "sim" "SIM" "rACC")
            (get-rand-ctr-ANDrealC (sample-id "view" "VIEW" "rACC"))
            (get-rand-ctr-ANDidealC (sample-id "sim" "SIM" "rACC"))
        )
        (rand-is-eq 
            (sample-id "view" "VIEW" "rBC")
            (sample-id "sim" "SIM" "rBC")
            (get-rand-ctr-ANDrealC (sample-id "view" "VIEW" "rBC"))
            (get-rand-ctr-ANDidealC (sample-id "sim" "SIM" "rBC"))
        )
    )
)

(define-state-relation invariant
    (
        (state-left <GameState_ANDrealC_<$<!n!>$>>)
        (state-right <GameState_ANDidealC_<$<!n!>$>>)
    )
    (and 
        (= state-left.bit.bA state-right.bit.bA)
        (= state-left.bit.bC state-right.bit.bC)
    )
)
