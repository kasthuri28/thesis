; G1 (GMWrealA_OTideal) vs H1 (GMWrealA_H1).
; C's masks r3, r5, r7 in G1 are the one-time-pad keys of the 1st, 2nd and 3rd OTP call in H1.
; otsim.OTSIM is called three times per VIEW in both games, so its samples are matched call by call (same offset).
(define-fun randomness-mapping-VIEW
    ((id-0 SampleId) (id-1 SampleId) (offset-0 Int) (offset-1 Int))
    Bool
    (or
        (and (= offset-0 0)
             (= offset-1 0)
             (or
                (and (= id-0 (sample-id "view" "VIEW" "x2"))
                     (= id-1 (sample-id "view" "VIEW" "x2")))
                (and (= id-0 (sample-id "view" "VIEW" "y1"))
                     (= id-1 (sample-id "view" "VIEW" "y1")))
                (and (= id-0 (sample-id "view" "VIEW" "r3"))
                     (= id-1 (sample-id "otp"  "OTP"  "k")))))
        (and (= offset-0 0)
             (= offset-1 1)
             (= id-0 (sample-id "view" "VIEW" "r5"))
             (= id-1 (sample-id "otp"  "OTP"  "k")))
        (and (= offset-0 0)
             (= offset-1 2)
             (= id-0 (sample-id "view" "VIEW" "r7"))
             (= id-1 (sample-id "otp"  "OTP"  "k")))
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
