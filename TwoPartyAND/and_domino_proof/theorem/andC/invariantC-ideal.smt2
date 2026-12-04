;; ANDrealC_XORideal == ANDidealC: rAC is the fresh OTP key k on the left and the simulator's sample rAC on the right
(define-fun randomness-mapping-VIEW
    ((id-0 SampleId) (id-1 SampleId) (offset-0 Int) (offset-1 Int))
    Bool
    (and
        (= offset-0 0)
        (= offset-1 0)
        (or
            (and (= id-0 (sample-id "view_xor" "VIEW" "rC"))
                 (= id-1 (sample-id "sim" "SIM" "rC")))
            (and (= id-0 (sample-id "otp" "OTP" "k"))
                 (= id-1 (sample-id "sim" "SIM" "rAC")))
            (and (= id-0 (sample-id "view_xor" "VIEW" "rCA"))
                 (= id-1 (sample-id "sim" "SIM" "rCA")))
        )
    )
)

(define-state-relation invariant
    (state-left state-right)
    true
)
