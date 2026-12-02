;; ANDrealC == ANDrealC_XORreal: A's key rA becomes the OTP key k, and A's mask rACC the OTP's s
(define-fun randomness-mapping-VIEW
    ((id-0 SampleId) (id-1 SampleId) (offset-0 Int) (offset-1 Int))
    Bool
    (and
        (= offset-0 0)
        (= offset-1 0)
        (or
            (and (= id-0 (sample-id "view" "VIEW" "rA"))
                 (= id-1 (sample-id "otp" "OTP" "k")))
            (and (= id-0 (sample-id "view" "VIEW" "rC"))
                 (= id-1 (sample-id "view_xor" "VIEW" "rC")))
            (and (= id-0 (sample-id "view" "VIEW" "rACC"))
                 (= id-1 (sample-id "otp" "OTP" "s")))
            (and (= id-0 (sample-id "view" "VIEW" "rCA"))
                 (= id-1 (sample-id "view_xor" "VIEW" "rCA")))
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
