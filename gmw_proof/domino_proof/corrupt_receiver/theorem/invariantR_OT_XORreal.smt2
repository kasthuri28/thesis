; G1 (GMWrealR_OTideal) vs GMWrealR_XORreal.
; S's random shares w11, w31, w51 of the AND gates G1, G3, G5 in G1 are the one-time-pad keys
; of the 1st, 2nd and 3rd OTP call in GMWrealR_XORreal.
; otsim.OTSIM is called three times per VIEW in both games, so the simulator randomness r is matched call by call (same offset).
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
                (and (= id-0 (sample-id "view" "VIEW" "w11"))
                     (= id-1 (sample-id "otp"  "OTP"  "k")))))
        (and (= offset-0 0)
             (= offset-1 1)
             (= id-0 (sample-id "view" "VIEW" "w31"))
             (= id-1 (sample-id "otp"  "OTP"  "k")))
        (and (= offset-0 0)
             (= offset-1 2)
             (= id-0 (sample-id "view" "VIEW" "w51"))
             (= id-1 (sample-id "otp"  "OTP"  "k")))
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
