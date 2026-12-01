; GMWrealR_XORideal vs G2 (GMWidealR_OTsim).
; R's OT outputs w12, w32, w52 (the 1st, 2nd and 3rd OTP call in GMWrealR_XORideal) are the simulator's u1, u3, u5.
; otsim.OTSIM is called three times per VIEW in both games, so the simulator randomness r is matched call by call (same offset).
(define-fun randomness-mapping-VIEW
    ((id-0 SampleId) (id-1 SampleId) (offset-0 Int) (offset-1 Int))
    Bool
    (or
        (and (= offset-0 0)
             (= offset-1 0)
             (or
                (and (= id-0 (sample-id "view" "VIEW" "x2"))
                     (= id-1 (sample-id "sim"  "SIM"  "x2")))
                (and (= id-0 (sample-id "view" "VIEW" "y1"))
                     (= id-1 (sample-id "sim"  "SIM"  "y1")))
                (and (= id-0 (sample-id "otp"  "OTP"  "k"))
                     (= id-1 (sample-id "sim"  "SIM"  "u1")))))
        (and (= offset-0 1)
             (= offset-1 0)
             (= id-0 (sample-id "otp"  "OTP"  "k"))
             (= id-1 (sample-id "sim"  "SIM"  "u3")))
        (and (= offset-0 2)
             (= offset-1 0)
             (= id-0 (sample-id "otp"  "OTP"  "k"))
             (= id-1 (sample-id "sim"  "SIM"  "u5")))
        (and (= offset-0 offset-1)
             (= id-0 (sample-id "otsim" "OTSIM" "r"))
             (= id-1 (sample-id "otsim" "OTSIM" "r")))
    )
)

(define-fun randomness-mapping-SETx
    ((id-0 SampleId) (id-1 SampleId) (offset-0 Int) (offset-1 Int))
    Bool
    false
)

(define-fun randomness-mapping-SETy
    ((id-0 SampleId) (id-1 SampleId) (offset-0 Int) (offset-1 Int))
    Bool
    false
)

(define-state-relation invariant
    (state-left state-right)
    (and
        (= state-left.bit.x state-right.bit.x)
        (= state-left.bit.y state-right.bit.y)
    )
)
