; H2 (GMWrealA_H2) vs G2 (GMWidealA_OT).
; The fresh OT outputs of the 1st, 2nd and 3rd OTP call in H2 are the simulator's u3, u5, u7.
; otsim.OTSIM is called three times per VIEW in both games, so its samples are matched call by call (same offset).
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
                     (= id-1 (sample-id "sim"  "SIM"  "u3")))))
        (and (= offset-0 1)
             (= offset-1 0)
             (= id-0 (sample-id "otp"  "OTP"  "k"))
             (= id-1 (sample-id "sim"  "SIM"  "u5")))
        (and (= offset-0 2)
             (= offset-1 0)
             (= id-0 (sample-id "otp"  "OTP"  "k"))
             (= id-1 (sample-id "sim"  "SIM"  "u7")))
        (and (= offset-0 offset-1)
             (or
                (and (= id-0 (sample-id "otsim" "OTSIM" "k00"))
                     (= id-1 (sample-id "otsim" "OTSIM" "k00")))
                (and (= id-0 (sample-id "otsim" "OTSIM" "k01"))
                     (= id-1 (sample-id "otsim" "OTSIM" "k01")))
                (and (= id-0 (sample-id "otsim" "OTSIM" "k10"))
                     (= id-1 (sample-id "otsim" "OTSIM" "k10")))
                (and (= id-0 (sample-id "otsim" "OTSIM" "k11"))
                     (= id-1 (sample-id "otsim" "OTSIM" "k11")))
                (and (= id-0 (sample-id "otsim" "OTSIM" "e00"))
                     (= id-1 (sample-id "otsim" "OTSIM" "e00")))
                (and (= id-0 (sample-id "otsim" "OTSIM" "e01"))
                     (= id-1 (sample-id "otsim" "OTSIM" "e01")))
                (and (= id-0 (sample-id "otsim" "OTSIM" "e10"))
                     (= id-1 (sample-id "otsim" "OTSIM" "e10")))
                (and (= id-0 (sample-id "otsim" "OTSIM" "e11"))
                     (= id-1 (sample-id "otsim" "OTSIM" "e11")))))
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
