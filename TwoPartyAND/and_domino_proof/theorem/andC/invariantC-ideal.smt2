;; ANDidealC_H1 == ANDidealC: the OTP key k becomes the simulator's rA
(define-fun randomness-mapping-VIEW
    ((id-0 SampleId) (id-1 SampleId) (offset-0 Int) (offset-1 Int))
    Bool
    (and
        (= offset-0 0)
        (= offset-1 0)
        (or ;;each game has its own randomness, so we map the ranfomness differently
            (and (= id-0 (sample-id "otp" "OTP" "k"))
                 (= id-1 (sample-id "sim" "SIM" "rA")))
            (and (= id-0 (sample-id "sim1" "SIM" "rC"))
                 (= id-1 (sample-id "sim" "SIM" "rC")))
            (and (= id-0 (sample-id "sim1" "SIM" "rACC"))
                 (= id-1 (sample-id "sim" "SIM" "rACC")))
            (and (= id-0 (sample-id "sim1" "SIM" "rCA"))
                 (= id-1 (sample-id "sim" "SIM" "rCA")))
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
