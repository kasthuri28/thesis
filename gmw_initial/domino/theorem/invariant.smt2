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
    (or
        (and
            (= ctr-left old-ctr-left)
            (= ctr-right old-ctr-right)
            (= sample-left (sample-id "view" "VIEW" "rA"))
            (= sample-right (sample-id "sim" "SIM" "rA"))

        )
        (and
            (= ctr-left old-ctr-left)
            (= ctr-right old-ctr-right)
            (= sample-left (sample-id "view" "VIEW" "rAC"))
            (= sample-right (sample-id "sim" "SIM" "rAC"))
        )
    )
)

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
; should this be two functions?

(define-state-relation relation-rand-is-eq
    (
        (state-left <GameState_ANDrealA_<$<!n!>$>>)
        (state-right <GameState_ANDidealA_<$<!n!>$>>)
    )
    (and 
        (rand-is-eq 
            (sample-id "view" "VIEW" "rA")
            (sample-id "sim" "SIM" "rA")
            (get-rand-ctr-ANDreal (sample-id "view" "VIEW" "rA"))
            (get-rand-ctr-ANDideal (sample-id "sim" "SIM" "rA"))
        )
        (rand-is-eq 
            (sample-id "view" "VIEW" "rAC")
            (sample-id "sim" "SIM" "rAC")
            (get-rand-ctr-ANDreal (sample-id "view" "VIEW" "rAC"))
            (get-rand-ctr-ANDideal (sample-id "sim" "SIM" "rAC"))
        )
    )
)

(define-state-relation invariant
    (
        (state-left <GameState_ANDrealA_<$<!n!>$>>)
        (state-right <GameState_ANDidealA_<$<!n!>$>>)
    )
    (and 
        (= state-left.bit.bA state-right.bit.bA)
        (= state-left.bit.bC state-right.bit.bC)
    )
)

(define-fun invariant-ignore
    (
        (state-left <GameState_ANDrealA_<$<!n!>$>>)
        (state-right <GameState_ANDidealA_<$<!n!>$>>)
    )
    Bool
        (let
            (
                (bA_ideal (<pkg-state-Bit-<$<!n!>$>-bA> (<game-ANDidealA-<$<!n!>$>-pkgstate-bit> state-right)))
                (bA_real  (<pkg-state-Bit-<$<!n!>$>-bA> (<game-ANDrealA-<$<!n!>$>-pkgstate-bit>  state-left)))
                (bC_ideal (<pkg-state-Bit-<$<!n!>$>-bC> (<game-ANDidealA-<$<!n!>$>-pkgstate-bit> state-right)))
                (bC_real  (<pkg-state-Bit-<$<!n!>$>-bC> (<game-ANDrealA-<$<!n!>$>-pkgstate-bit>  state-left)))
            )
            (and
                (= bA_ideal bA_real) 
                (= bC_ideal bC_real)
            )
        )
)