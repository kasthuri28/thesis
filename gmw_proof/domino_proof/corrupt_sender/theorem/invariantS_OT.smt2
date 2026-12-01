; G1 (GMWrealS_OTideal) vs G2 (GMWidealS_OTsim): view samples map to sim samples.
; otsim.OTSIM is called three times per VIEW, so the simulator randomness r is matched call by call (same offset).
(define-fun randomness-mapping-VIEW
    ((id-0 SampleId) (id-1 SampleId) (offset-0 Int) (offset-1 Int)) ;id-0/offset-0 refer to the left game and id-1/offset-1 to the right game
    Bool
    (or
        (and (= offset-0 0)
             (= offset-1 0)
             (or
                (and (= id-0 (sample-id "view" "VIEW" "x2")) ; (sample-id  <package instance>  <oracle>  <sample-name>)
                     (= id-1 (sample-id "sim"  "SIM"    "x2"))) ;  instance name from the composition file
                (and (= id-0 (sample-id "view" "VIEW" "y1"))
                     (= id-1 (sample-id "sim"  "SIM"    "y1")))
                (and (= id-0 (sample-id "view" "VIEW" "w11"))
                     (= id-1 (sample-id "sim"  "SIM"    "w11")))
                (and (= id-0 (sample-id "view" "VIEW" "w31"))
                     (= id-1 (sample-id "sim"  "SIM"    "w31")))
                (and (= id-0 (sample-id "view" "VIEW" "w51"))
                     (= id-1 (sample-id "sim"  "SIM"    "w51")))))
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
