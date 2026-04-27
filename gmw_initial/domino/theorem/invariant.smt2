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
            (= sample-left (sample-id "sim" "VIEW" "rA"))
            (= sample-right (sample-id "view" "VIEW" "rA"))

        )
        (and
            (= ctr-left old-ctr-left)
            (= ctr-right old-ctr-right)
            (= sample-left (sample-id "sim" "VIEW" "rAC"))
            (= sample-right (sample-id "view" "VIEW" "rAC"))
        )
    )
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

(define-fun invariant
    (
        (state-right <GameState_ANDrealA_<$<!n!>$>>)
        (state-left <GameState_ANDidealA_<$<!n!>$>>)
        
    )
    Bool
        (let
            (
                (bA_ideal (<pkg-state-Bit-<$<!n!>$>-bA> (<game-ANDidealA-<$<!n!>$>-pkgstate-bit> state-left)))
                (bA_real  (<pkg-state-Bit-<$<!n!>$>-bA> (<game-ANDrealA-<$<!n!>$>-pkgstate-bit>  state-right)))
                (bC_ideal (<pkg-state-Bit-<$<!n!>$>-bC> (<game-ANDidealA-<$<!n!>$>-pkgstate-bit> state-left)))
                (bC_real  (<pkg-state-Bit-<$<!n!>$>-bC> (<game-ANDrealA-<$<!n!>$>-pkgstate-bit>  state-right)))
            )
            (and
                (= bA_ideal bA_real) 
                (= bC_ideal bC_real)
            )
        )
)