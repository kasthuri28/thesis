;; ANDrealC_XORideal == ANDidealC.
;; A's message rAC is the hybrid's rA when bA = 1 and the fresh OTP key k when bA = 0;
;; either way it corresponds to the simulator's sample rAC, so the mapping branches on bA.
(define-fun randomness-mapping-VIEW
    ((id-0 SampleId) (id-1 SampleId) (offset-0 Int) (offset-1 Int))
    Bool
    (and
        (= offset-0 0)
        (= offset-1 0)
        (or
            (and (= id-0 (sample-id "view_xor" "VIEW" "rC"))
                 (= id-1 (sample-id "sim" "SIM" "rC")))
            (and (ite <arg-ANDrealC_XORideal-VIEW-bA>
                      (= id-0 (sample-id "view_xor" "VIEW" "rA"))
                      (= id-0 (sample-id "otp" "OTP" "k")))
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
