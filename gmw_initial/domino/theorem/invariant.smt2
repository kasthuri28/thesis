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
; should this be two functions?

(define-fun invariant
    (
        (state-left <GameState_ANDidealA>)
        (state-right <GameState_ANDrealA>)
    )
    Bool
    
        (let
            (
                (bA_ideal (<pkg-state-Bits-bA> (<game-ANDidealA-pkgstate-bit> state-left)))
                (bA_real (<pkg-state-Bits-bA> (<game-ANDrealA-pkgstate-bit> state-right)))
                (bC_ideal (<pkg-state-Bits-bC> (<game-ANDidealA-pkgstate-bit> state-left)))
                (bC_real (<pkg-state-Bits-bC> (<game-ANDrealA-pkgstate-bit> state-right)))
            )
            (and
                (= bA_ideal bA_real) 
                (= bC_ideal bC_real)
                
            )
        )
)
; assume left is ideal and right is real