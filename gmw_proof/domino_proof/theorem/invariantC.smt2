(define-fun randomness-mapping-VIEW
    ((id-0 SampleId) (id-1 SampleId) (offset-0 Int) (offset-1 Int))
    Bool
    (and
        (= offset-0 0)
        (= offset-1 0)
        (or
            (and (= id-0 (sample-id "view" "VIEW" "y1"))
                 (= id-1 (sample-id "sim"  "SIM"  "y1")))
            (and (= id-0 (sample-id "view" "VIEW" "x2"))
                 (= id-1 (sample-id "sim"  "SIM"  "x2")))
            (and (= id-0 (sample-id "view" "VIEW" "r3"))    
                 (= id-1 (sample-id "sim"  "SIM"  "r3")))
            (and (= id-0 (sample-id "view" "VIEW" "r3"))
                 (= id-1 (sample-id "sim"  "SIM"  "r3")))
            (and (= id-0 (sample-id "view" "VIEW" "r5"))
                 (= id-1 (sample-id "sim"  "SIM"  "r5")))
            (and (= id-0 (sample-id "view" "VIEW" "r7"))
                 (= id-1 (sample-id "sim"  "SIM"  "r7")))
        )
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
