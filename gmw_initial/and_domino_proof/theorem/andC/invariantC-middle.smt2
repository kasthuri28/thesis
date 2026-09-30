;; ANDrealC_H2 == ANDidealC_H2: rAC is the fresh key k on both sides; rACC stays unmapped
(define-fun randomness-mapping-VIEW
    ((id-0 SampleId) (id-1 SampleId) (offset-0 Int) (offset-1 Int))
    Bool
    (and
        (= offset-0 0)
        (= offset-1 0)
        (or
            (and (= id-0 (sample-id "view1" "VIEW" "rC"))
                 (= id-1 (sample-id "sim1" "SIM" "rC")))
            (and (= id-0 (sample-id "otp" "OTP" "k"))
                 (= id-1 (sample-id "otp" "OTP" "k")))
            (and (= id-0 (sample-id "view1" "VIEW" "rCA"))
                 (= id-1 (sample-id "sim1" "SIM" "rCA")))
        )
    )
)

(define-fun randomness-mapping-SETA
    ((id-0 SampleId) (id-1 SampleId) (offset-0 Int) (offset-1 Int))
    Bool
    false
)

(define-fun randomness-mapping-SETC
    ((id-0 SampleId) (id-1 SampleId) (offset-0 Int) (offset-1 Int))
    Bool
    false
)

(define-state-relation invariant
    (state-left state-right)
    (and
        (= state-left.bit.bA state-right.bit.bA)
        (= state-left.bit.bC state-right.bit.bC)
    )
)
