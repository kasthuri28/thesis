(define-fun randomness-mapping-VIEW
    ((id-0 SampleId) (id-1 SampleId) (offset-0 Int) (offset-1 Int))
    Bool
    (and
        (= offset-0 0)
        (= offset-1 0)
        (or
            (and (= id-0 (sample-id "view" "VIEW" "rA"))
                 (= id-1 (sample-id "sim"  "SIM"  "rA")))
            (and (= id-0 (sample-id "view" "VIEW" "rAC"))
                 (= id-1 (sample-id "sim"  "SIM"  "rAC")))
        )
    )
)

(define-state-relation invariant
    (state-left state-right)
    true
)
