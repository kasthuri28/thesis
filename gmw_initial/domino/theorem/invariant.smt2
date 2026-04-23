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
            (= sample-left sample-right)

        )
        (and
            (= ctr-left old-ctr-left)
            (= ctr-right old-ctr-right)
            (= sample-left (sample-id "sim" "VIEW" "rAC"))
            (= sample-right (sample-id "view" "VIEW" "rAC"))
            (= sample-left sample-right)
        )
    )
)
; should this be two functions?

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

(define-fun invariant
    (
        (state-left <GameState_AND_ideal_A>)
        (state-right <GameState_AND_real_A>)
    )
    Bool
    
        (let
            (
                (bA_ideal (<pkg-state-Set-bA> (<game-AND_ideal_A-pkgstate-set> state-left)))
                (bA_real (<pkg-state-Set-bA> (<game-AND_real_A-pkgstate-set> state-right)))
                (bC_ideal (<pkg-state-Set-bC> (<game-AND_ideal_A-pkgstate-set> state-left)))
                (bC_real (<pkg-state-Set-bC> (<game-AND_real_A-pkgstate-set> state-right)))
            )
            (and
                (= bA_ideal bA_real) 
                (= bC_ideal bC_real)
                
            )
        )
)
; assume left is ideal and right is real