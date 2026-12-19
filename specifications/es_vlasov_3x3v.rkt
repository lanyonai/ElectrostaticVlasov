
#lang racket

(define es-vlasov-3x3v
  (hash
   'name "es-vlasov-3x3v"
   'coordinates (list `x `y `z `vx `vy `vz)
   'state (list `f `Ex `Ey `Ez)
   'state-assumptions (list)
   'parameters (list `q `m)
   'parameters-assumptions (list `(> m 0.0))
   'fluxes (list
            (list `(* vx f)
                  0.0
                  0.0
                  0.0)
            (list `(* vy f)
                  0.0
                  0.0
                  0.0)
            (list `(* vz f)
                  0.0
                  0.0
                  0.0)
            (list `(/ (* (* q Ex) f) m)
                  0.0
                  0.0
                  0.0)
            (list `(/ (* (* q Ey) f) m)
                  0.0
                  0.0
                  0.0)
            (list `(/ (* (* q Ez) f) m)
                  0.0
                  0.0
                  0.0))
   'wavespeeds (list
                (list `vx
                      0.0
                      0.0
                      0.0)
                (list `vy
                      0.0
                      0.0
                      0.0)
                (list `vz
                      0.0
                      0.0
                      0.0)
                (list `(/ (* q Ex) m)
                      0.0
                      0.0
                      0.0)
                (list `(/ (* q Ey) m)
                      0.0
                      0.0
                      0.0)
                (list `(/ (* q Ez) m)
                      0.0
                      0.0
                      0.0))
   'diffusive-fluxes (list
                      (list 0.0 0.0 0.0 0.0)
                      (list 0.0 0.0 0.0 0.0)
                      (list 0.0 0.0 0.0 0.0)
                      (list 0.0 0.0 0.0 0.0)
                      (list 0.0 0.0 0.0 0.0)
                      (list 0.0 0.0 0.0 0.0))
   'sources (list 0.0 0.0 0.0 0.0)
   'source-speeds (list 0.0 0.0 0.0 0.0)
   )
  )

(define lax-friedrichs-3x3v
  (hash
   'name "lax-friedrichs"
   'waves (list
           (let ([flux_f_L `(* vx_L f_L)]
                 [flux_f_R `(* vx_R f_R)]
                 [flux_Ex_L 0.0]
                 [flux_Ex_R 0.0]
                 [flux_Ey_L 0.0]
                 [flux_Ey_R 0.0]
                 [flux_Ez_L 0.0]
                 [flux_Ez_R 0.0]
                 [amax `(max (abs vx_L) (abs vx_R))])
             (list
              (list `(* 0.5 (- (- f_R f_L) (/ (- ,flux_f_R ,flux_f_L) ,amax)))
                    `(* 0.5 (- (- Ex_R Ex_L) (/ (- ,flux_Ex_R ,flux_Ex_L) ,amax)))
                    `(* 0.5 (- (- Ey_R Ey_L) (/ (- ,flux_Ey_R ,flux_Ey_L) ,amax)))
                    `(* 0.5 (- (- Ez_R Ez_L) (/ (- ,flux_Ez_R ,flux_Ez_L) ,amax))))
              (list `(* 0.5 (+ (- f_R f_L) (/ (- ,flux_f_R ,flux_f_L) ,amax)))
                    `(* 0.5 (+ (- Ex_R Ex_L) (/ (- ,flux_Ex_R ,flux_Ex_L) ,amax)))
                    `(* 0.5 (+ (- Ey_R Ey_L) (/ (- ,flux_Ey_R ,flux_Ey_L) ,amax)))
                    `(* 0.5 (+ (- Ez_R Ez_L) (/ (- ,flux_Ez_R ,flux_Ez_L) ,amax))))
              )
             )
           (let ([flux_f_L `(* vy_L f_L)]
                 [flux_f_R `(* vy_R f_R)]
                 [flux_Ex_L 0.0]
                 [flux_Ex_R 0.0]
                 [flux_Ey_L 0.0]
                 [flux_Ey_R 0.0]
                 [flux_Ez_L 0.0]
                 [flux_Ez_R 0.0]
                 [amax `(max (abs vy_L) (abs vy_R))])
             (list
              (list `(* 0.5 (- (- f_R f_L) (/ (- ,flux_f_R ,flux_f_L) ,amax)))
                    `(* 0.5 (- (- Ex_R Ex_L) (/ (- ,flux_Ex_R ,flux_Ex_L) ,amax)))
                    `(* 0.5 (- (- Ey_R Ey_L) (/ (- ,flux_Ey_R ,flux_Ey_L) ,amax)))
                    `(* 0.5 (- (- Ez_R Ez_L) (/ (- ,flux_Ez_R ,flux_Ez_L) ,amax))))
              (list `(* 0.5 (+ (- f_R f_L) (/ (- ,flux_f_R ,flux_f_L) ,amax)))
                    `(* 0.5 (+ (- Ex_R Ex_L) (/ (- ,flux_Ex_R ,flux_Ex_L) ,amax)))
                    `(* 0.5 (+ (- Ey_R Ey_L) (/ (- ,flux_Ey_R ,flux_Ey_L) ,amax)))
                    `(* 0.5 (+ (- Ez_R Ez_L) (/ (- ,flux_Ez_R ,flux_Ez_L) ,amax))))
              )
             )
           (let ([flux_f_L `(* vz_L f_L)]
                 [flux_f_R `(* vz_R f_R)]
                 [flux_Ex_L 0.0]
                 [flux_Ex_R 0.0]
                 [flux_Ey_L 0.0]
                 [flux_Ey_R 0.0]
                 [flux_Ez_L 0.0]
                 [flux_Ez_R 0.0]
                 [amax `(max (abs vz_L) (abs vz_R))])
             (list
              (list `(* 0.5 (- (- f_R f_L) (/ (- ,flux_f_R ,flux_f_L) ,amax)))
                    `(* 0.5 (- (- Ex_R Ex_L) (/ (- ,flux_Ex_R ,flux_Ex_L) ,amax)))
                    `(* 0.5 (- (- Ey_R Ey_L) (/ (- ,flux_Ey_R ,flux_Ey_L) ,amax)))
                    `(* 0.5 (- (- Ez_R Ez_L) (/ (- ,flux_Ez_R ,flux_Ez_L) ,amax))))
              (list `(* 0.5 (+ (- f_R f_L) (/ (- ,flux_f_R ,flux_f_L) ,amax)))
                    `(* 0.5 (+ (- Ex_R Ex_L) (/ (- ,flux_Ex_R ,flux_Ex_L) ,amax)))
                    `(* 0.5 (+ (- Ey_R Ey_L) (/ (- ,flux_Ey_R ,flux_Ey_L) ,amax)))
                    `(* 0.5 (+ (- Ez_R Ez_L) (/ (- ,flux_Ez_R ,flux_Ez_L) ,amax))))
              )
             )
           (let ([flux_f_L `(/ (* (* q Ex_L) f_L) m)]
                 [flux_f_R `(/ (* (* q Ex_R) f_R) m)]
                 [flux_Ex_L 0.0]
                 [flux_Ex_R 0.0]
                 [flux_Ey_L 0.0]
                 [flux_Ey_R 0.0]
                 [flux_Ez_L 0.0]
                 [flux_Ez_R 0.0]
                 [amax `(max (abs (/ (* q Ex_L) m)) (abs (/ (* q Ex_R) m)))])
             (list
              (list `(* 0.5 (- (- f_R f_L) (/ (- ,flux_f_R ,flux_f_L) ,amax)))
                    `(* 0.5 (- (- Ex_R Ex_L) (/ (- ,flux_Ex_R ,flux_Ex_L) ,amax)))
                    `(* 0.5 (- (- Ey_R Ey_L) (/ (- ,flux_Ey_R ,flux_Ey_L) ,amax)))
                    `(* 0.5 (- (- Ez_R Ez_L) (/ (- ,flux_Ez_R ,flux_Ez_L) ,amax))))
              (list `(* 0.5 (+ (- f_R f_L) (/ (- ,flux_f_R ,flux_f_L) ,amax)))
                    `(* 0.5 (+ (- Ex_R Ex_L) (/ (- ,flux_Ex_R ,flux_Ex_L) ,amax)))
                    `(* 0.5 (+ (- Ey_R Ey_L) (/ (- ,flux_Ey_R ,flux_Ey_L) ,amax)))
                    `(* 0.5 (+ (- Ez_R Ez_L) (/ (- ,flux_Ez_R ,flux_Ez_L) ,amax))))
              )
             )
           (let ([flux_f_L `(/ (* (* q Ey_L) f_L) m)]
                 [flux_f_R `(/ (* (* q Ey_R) f_R) m)]
                 [flux_Ex_L 0.0]
                 [flux_Ex_R 0.0]
                 [flux_Ey_L 0.0]
                 [flux_Ey_R 0.0]
                 [flux_Ez_L 0.0]
                 [flux_Ez_R 0.0]
                 [amax `(max (abs (/ (* q Ey_L) m)) (abs (/ (* q Ey_R) m)))])
             (list
              (list `(* 0.5 (- (- f_R f_L) (/ (- ,flux_f_R ,flux_f_L) ,amax)))
                    `(* 0.5 (- (- Ex_R Ex_L) (/ (- ,flux_Ex_R ,flux_Ex_L) ,amax)))
                    `(* 0.5 (- (- Ey_R Ey_L) (/ (- ,flux_Ey_R ,flux_Ey_L) ,amax)))
                    `(* 0.5 (- (- Ez_R Ez_L) (/ (- ,flux_Ez_R ,flux_Ez_L) ,amax))))
              (list `(* 0.5 (+ (- f_R f_L) (/ (- ,flux_f_R ,flux_f_L) ,amax)))
                    `(* 0.5 (+ (- Ex_R Ex_L) (/ (- ,flux_Ex_R ,flux_Ex_L) ,amax)))
                    `(* 0.5 (+ (- Ey_R Ey_L) (/ (- ,flux_Ey_R ,flux_Ey_L) ,amax)))
                    `(* 0.5 (+ (- Ez_R Ez_L) (/ (- ,flux_Ez_R ,flux_Ez_L) ,amax))))
              )
             )
           (let ([flux_f_L `(/ (* (* q Ez_L) f_L) m)]
                 [flux_f_R `(/ (* (* q Ez_R) f_R) m)]
                 [flux_Ex_L 0.0]
                 [flux_Ex_R 0.0]
                 [flux_Ey_L 0.0]
                 [flux_Ey_R 0.0]
                 [flux_Ez_L 0.0]
                 [flux_Ez_R 0.0]
                 [amax `(max (abs (/ (* q Ez_L) m)) (abs (/ (* q Ez_R) m)))])
             (list
              (list `(* 0.5 (- (- f_R f_L) (/ (- ,flux_f_R ,flux_f_L) ,amax)))
                    `(* 0.5 (- (- Ex_R Ex_L) (/ (- ,flux_Ex_R ,flux_Ex_L) ,amax)))
                    `(* 0.5 (- (- Ey_R Ey_L) (/ (- ,flux_Ey_R ,flux_Ey_L) ,amax)))
                    `(* 0.5 (- (- Ez_R Ez_L) (/ (- ,flux_Ez_R ,flux_Ez_L) ,amax))))
              (list `(* 0.5 (+ (- f_R f_L) (/ (- ,flux_f_R ,flux_f_L) ,amax)))
                    `(* 0.5 (+ (- Ex_R Ex_L) (/ (- ,flux_Ex_R ,flux_Ex_L) ,amax)))
                    `(* 0.5 (+ (- Ey_R Ey_L) (/ (- ,flux_Ey_R ,flux_Ey_L) ,amax)))
                    `(* 0.5 (+ (- Ez_R Ez_L) (/ (- ,flux_Ez_R ,flux_Ez_L) ,amax))))
              )
             )
           )
   'speeds (list
            (let ([amax `(max (abs vx_L) (abs vx_R))])
              (list `(- ,amax) amax))
            (let ([amax `(max (abs vy_L) (abs vy_R))])
              (list `(- ,amax) amax))
            (let ([amax `(max (abs vz_L) (abs vz_R))])
              (list `(- ,amax) amax))
            (let ([amax `(max (abs (/ (* q Ex_L) m)) (abs (/ (* q  Ex_R) m)))])
              (list `(- ,amax) amax))
            (let ([amax `(max (abs (/ (* q Ey_L) m)) (abs (/ (* q  Ey_R) m)))])
              (list `(- ,amax) amax))
            (let ([amax `(max (abs (/ (* q Ez_L) m)) (abs (/ (* q  Ez_R) m)))])
              (list `(- ,amax) amax)))
   )
  )

(define minmod-3x3v
  (hash
   'name "minmod"
   'order 2
   'left-reconstruction (list
                         (let ([minmod_f `(+ (max 0.0 (min (- f f_L) (- f_R f))) (min 0.0 (max (- f f_L) (- f_R f))))]
                               [minmod_Ex `(+ (max 0.0 (min (- Ex Ex_L) (- Ex_R Ex))) (min 0.0 (max (- Ex Ex_L) (- Ex_R Ex))))]
                               [minmod_Ey `(+ (max 0.0 (min (- Ey Ey_L) (- Ey_R Ey))) (min 0.0 (max (- Ey Ey_L) (- Ey_R Ey))))]
                               [minmod_Ez `(+ (max 0.0 (min (- Ez Ez_L) (- Ez_R Ez))) (min 0.0 (max (- Ez Ez_L) (- Ez_R Ez))))])
                           (list `(- f (* 0.5 ,minmod_f))
                                 `(- Ex (* 0.5 ,minmod_Ex))
                                 `(- Ey (* 0.5 ,minmod_Ey))
                                 `(- Ez (* 0.5 ,minmod_Ez))))
                         (let ([minmod_f `(+ (max 0.0 (min (- f f_L) (- f_R f))) (min 0.0 (max (- f f_L) (- f_R f))))]
                               [minmod_Ex `(+ (max 0.0 (min (- Ex Ex_L) (- Ex_R Ex))) (min 0.0 (max (- Ex Ex_L) (- Ex_R Ex))))]
                               [minmod_Ey `(+ (max 0.0 (min (- Ey Ey_L) (- Ey_R Ey))) (min 0.0 (max (- Ey Ey_L) (- Ey_R Ey))))]
                               [minmod_Ez `(+ (max 0.0 (min (- Ez Ez_L) (- Ez_R Ez))) (min 0.0 (max (- Ez Ez_L) (- Ez_R Ez))))])
                           (list `(- f (* 0.5 ,minmod_f))
                                 `(- Ex (* 0.5 ,minmod_Ex))
                                 `(- Ey (* 0.5 ,minmod_Ey))
                                 `(- Ez (* 0.5 ,minmod_Ez))))
                         (let ([minmod_f `(+ (max 0.0 (min (- f f_L) (- f_R f))) (min 0.0 (max (- f f_L) (- f_R f))))]
                               [minmod_Ex `(+ (max 0.0 (min (- Ex Ex_L) (- Ex_R Ex))) (min 0.0 (max (- Ex Ex_L) (- Ex_R Ex))))]
                               [minmod_Ey `(+ (max 0.0 (min (- Ey Ey_L) (- Ey_R Ey))) (min 0.0 (max (- Ey Ey_L) (- Ey_R Ey))))]
                               [minmod_Ez `(+ (max 0.0 (min (- Ez Ez_L) (- Ez_R Ez))) (min 0.0 (max (- Ez Ez_L) (- Ez_R Ez))))])
                           (list `(- f (* 0.5 ,minmod_f))
                                 `(- Ex (* 0.5 ,minmod_Ex))
                                 `(- Ey (* 0.5 ,minmod_Ey))
                                 `(- Ez (* 0.5 ,minmod_Ez))))
                         (let ([minmod_f `(+ (max 0.0 (min (- f f_L) (- f_R f))) (min 0.0 (max (- f f_L) (- f_R f))))]
                               [minmod_Ex `(+ (max 0.0 (min (- Ex Ex_L) (- Ex_R Ex))) (min 0.0 (max (- Ex Ex_L) (- Ex_R Ex))))]
                               [minmod_Ey `(+ (max 0.0 (min (- Ey Ey_L) (- Ey_R Ey))) (min 0.0 (max (- Ey Ey_L) (- Ey_R Ey))))]
                               [minmod_Ez `(+ (max 0.0 (min (- Ez Ez_L) (- Ez_R Ez))) (min 0.0 (max (- Ez Ez_L) (- Ez_R Ez))))])
                           (list `(- f (* 0.5 ,minmod_f))
                                 `(- Ex (* 0.5 ,minmod_Ex))
                                 `(- Ey (* 0.5 ,minmod_Ey))
                                 `(- Ez (* 0.5 ,minmod_Ez))))
                         (let ([minmod_f `(+ (max 0.0 (min (- f f_L) (- f_R f))) (min 0.0 (max (- f f_L) (- f_R f))))]
                               [minmod_Ex `(+ (max 0.0 (min (- Ex Ex_L) (- Ex_R Ex))) (min 0.0 (max (- Ex Ex_L) (- Ex_R Ex))))]
                               [minmod_Ey `(+ (max 0.0 (min (- Ey Ey_L) (- Ey_R Ey))) (min 0.0 (max (- Ey Ey_L) (- Ey_R Ey))))]
                               [minmod_Ez `(+ (max 0.0 (min (- Ez Ez_L) (- Ez_R Ez))) (min 0.0 (max (- Ez Ez_L) (- Ez_R Ez))))])
                           (list `(- f (* 0.5 ,minmod_f))
                                 `(- Ex (* 0.5 ,minmod_Ex))
                                 `(- Ey (* 0.5 ,minmod_Ey))
                                 `(- Ez (* 0.5 ,minmod_Ez))))
                         (let ([minmod_f `(+ (max 0.0 (min (- f f_L) (- f_R f))) (min 0.0 (max (- f f_L) (- f_R f))))]
                               [minmod_Ex `(+ (max 0.0 (min (- Ex Ex_L) (- Ex_R Ex))) (min 0.0 (max (- Ex Ex_L) (- Ex_R Ex))))]
                               [minmod_Ey `(+ (max 0.0 (min (- Ey Ey_L) (- Ey_R Ey))) (min 0.0 (max (- Ey Ey_L) (- Ey_R Ey))))]
                               [minmod_Ez `(+ (max 0.0 (min (- Ez Ez_L) (- Ez_R Ez))) (min 0.0 (max (- Ez Ez_L) (- Ez_R Ez))))])
                           (list `(- f (* 0.5 ,minmod_f))
                                 `(- Ex (* 0.5 ,minmod_Ex))
                                 `(- Ey (* 0.5 ,minmod_Ey))
                                 `(- Ez (* 0.5 ,minmod_Ez)))))
   'right-reconstruction (list
                          (let ([minmod_f `(+ (max 0.0 (min (- f f_L) (- f_R f))) (min 0.0 (max (- f f_L) (- f_R f))))]
                                [minmod_Ex `(+ (max 0.0 (min (- Ex Ex_L) (- Ex_R Ex))) (min 0.0 (max (- Ex Ex_L) (- Ex_R Ex))))]
                                [minmod_Ey `(+ (max 0.0 (min (- Ey Ey_L) (- Ey_R Ey))) (min 0.0 (max (- Ey Ey_L) (- Ey_R Ey))))]
                                [minmod_Ez `(+ (max 0.0 (min (- Ez Ez_L) (- Ez_R Ez))) (min 0.0 (max (- Ez Ez_L) (- Ez_R Ez))))])
                            (list `(+ f (* 0.5 ,minmod_f))
                                  `(+ Ex (* 0.5 ,minmod_Ex))
                                  `(+ Ey (* 0.5 ,minmod_Ey))
                                  `(+ Ez (* 0.5 ,minmod_Ez))))
                          (let ([minmod_f `(+ (max 0.0 (min (- f f_L) (- f_R f))) (min 0.0 (max (- f f_L) (- f_R f))))]
                                [minmod_Ex `(+ (max 0.0 (min (- Ex Ex_L) (- Ex_R Ex))) (min 0.0 (max (- Ex Ex_L) (- Ex_R Ex))))]
                                [minmod_Ey `(+ (max 0.0 (min (- Ey Ey_L) (- Ey_R Ey))) (min 0.0 (max (- Ey Ey_L) (- Ey_R Ey))))]
                                [minmod_Ez `(+ (max 0.0 (min (- Ez Ez_L) (- Ez_R Ez))) (min 0.0 (max (- Ez Ez_L) (- Ez_R Ez))))])
                            (list `(+ f (* 0.5 ,minmod_f))
                                  `(+ Ex (* 0.5 ,minmod_Ex))
                                  `(+ Ey (* 0.5 ,minmod_Ey))
                                  `(+ Ez (* 0.5 ,minmod_Ez))))
                          (let ([minmod_f `(+ (max 0.0 (min (- f f_L) (- f_R f))) (min 0.0 (max (- f f_L) (- f_R f))))]
                                [minmod_Ex `(+ (max 0.0 (min (- Ex Ex_L) (- Ex_R Ex))) (min 0.0 (max (- Ex Ex_L) (- Ex_R Ex))))]
                                [minmod_Ey `(+ (max 0.0 (min (- Ey Ey_L) (- Ey_R Ey))) (min 0.0 (max (- Ey Ey_L) (- Ey_R Ey))))]
                                [minmod_Ez `(+ (max 0.0 (min (- Ez Ez_L) (- Ez_R Ez))) (min 0.0 (max (- Ez Ez_L) (- Ez_R Ez))))])
                            (list `(+ f (* 0.5 ,minmod_f))
                                  `(+ Ex (* 0.5 ,minmod_Ex))
                                  `(+ Ey (* 0.5 ,minmod_Ey))
                                  `(+ Ez (* 0.5 ,minmod_Ez))))
                          (let ([minmod_f `(+ (max 0.0 (min (- f f_L) (- f_R f))) (min 0.0 (max (- f f_L) (- f_R f))))]
                                [minmod_Ex `(+ (max 0.0 (min (- Ex Ex_L) (- Ex_R Ex))) (min 0.0 (max (- Ex Ex_L) (- Ex_R Ex))))]
                                [minmod_Ey `(+ (max 0.0 (min (- Ey Ey_L) (- Ey_R Ey))) (min 0.0 (max (- Ey Ey_L) (- Ey_R Ey))))]
                                [minmod_Ez `(+ (max 0.0 (min (- Ez Ez_L) (- Ez_R Ez))) (min 0.0 (max (- Ez Ez_L) (- Ez_R Ez))))])
                            (list `(+ f (* 0.5 ,minmod_f))
                                  `(+ Ex (* 0.5 ,minmod_Ex))
                                  `(+ Ey (* 0.5 ,minmod_Ey))
                                  `(+ Ez (* 0.5 ,minmod_Ez))))
                          (let ([minmod_f `(+ (max 0.0 (min (- f f_L) (- f_R f))) (min 0.0 (max (- f f_L) (- f_R f))))]
                                [minmod_Ex `(+ (max 0.0 (min (- Ex Ex_L) (- Ex_R Ex))) (min 0.0 (max (- Ex Ex_L) (- Ex_R Ex))))]
                                [minmod_Ey `(+ (max 0.0 (min (- Ey Ey_L) (- Ey_R Ey))) (min 0.0 (max (- Ey Ey_L) (- Ey_R Ey))))]
                                [minmod_Ez `(+ (max 0.0 (min (- Ez Ez_L) (- Ez_R Ez))) (min 0.0 (max (- Ez Ez_L) (- Ez_R Ez))))])
                            (list `(+ f (* 0.5 ,minmod_f))
                                  `(+ Ex (* 0.5 ,minmod_Ex))
                                  `(+ Ey (* 0.5 ,minmod_Ey))
                                  `(+ Ez (* 0.5 ,minmod_Ez))))
                          (let ([minmod_f `(+ (max 0.0 (min (- f f_L) (- f_R f))) (min 0.0 (max (- f f_L) (- f_R f))))]
                                [minmod_Ex `(+ (max 0.0 (min (- Ex Ex_L) (- Ex_R Ex))) (min 0.0 (max (- Ex Ex_L) (- Ex_R Ex))))]
                                [minmod_Ey `(+ (max 0.0 (min (- Ey Ey_L) (- Ey_R Ey))) (min 0.0 (max (- Ey Ey_L) (- Ey_R Ey))))]
                                [minmod_Ez `(+ (max 0.0 (min (- Ez Ez_L) (- Ez_R Ez))) (min 0.0 (max (- Ez Ez_L) (- Ez_R Ez))))])
                            (list `(+ f (* 0.5 ,minmod_f))
                                  `(+ Ex (* 0.5 ,minmod_Ex))
                                  `(+ Ey (* 0.5 ,minmod_Ey))
                                  `(+ Ez (* 0.5 ,minmod_Ez)))))
   )
  )

(define ssp-rk3-3x3v
  (hash
   'name "ssp-rk3"
   'order 3
   'stages (list
            (list
             (list `(+ f0 (* dt f0_rhs))
                   `(+ Ex0 (* dt Ex0_rhs))
                   `(+ Ey0 (* dt Ey0_rhs))
                   `(+ Ez0 (* dt Ez0_rhs)))
             (list `(+ (* 0.75 f0) (* 0.25 (+ f1 (* dt f1_rhs))))
                   `(+ (* 0.75 Ex0) (* 0.25 (+ Ex1 (* dt Ex1_rhs))))
                   `(+ (* 0.75 Ey0) (* 0.25 (+ Ey1 (* dt Ey1_rhs))))
                   `(+ (* 0.75 Ez0) (* 0.25 (+ Ez1 (* dt Ez1_rhs)))))
             (list `(+ (* (/ 1.0 3.0) f0) (* (/ 2.0 3.0) (+ f2 (* dt f2_rhs))))
                   `(+ (* (/ 1.0 3.0) Ex0) (* (/ 2.0 3.0) (+ Ex2 (* dt Ex2_rhs))))
                   `(+ (* (/ 1.0 3.0) Ey0) (* (/ 2.0 3.0) (+ Ey2 (* dt Ey2_rhs))))
                   `(+ (* (/ 1.0 3.0) Ez0) (* (/ 2.0 3.0) (+ Ez2 (* dt Ez2_rhs)))))
             )
            (list
             (list `(+ f0 (* dt f0_rhs))
                   `(+ Ex0 (* dt Ex0_rhs))
                   `(+ Ey0 (* dt Ey0_rhs))
                   `(+ Ez0 (* dt Ez0_rhs)))
             (list `(+ (* 0.75 f0) (* 0.25 (+ f1 (* dt f1_rhs))))
                   `(+ (* 0.75 Ex0) (* 0.25 (+ Ex1 (* dt Ex1_rhs))))
                   `(+ (* 0.75 Ey0) (* 0.25 (+ Ey1 (* dt Ey1_rhs))))
                   `(+ (* 0.75 Ez0) (* 0.25 (+ Ez1 (* dt Ez1_rhs)))))
             (list `(+ (* (/ 1.0 3.0) f0) (* (/ 2.0 3.0) (+ f2 (* dt f2_rhs))))
                   `(+ (* (/ 1.0 3.0) Ex0) (* (/ 2.0 3.0) (+ Ex2 (* dt Ex2_rhs))))
                   `(+ (* (/ 1.0 3.0) Ey0) (* (/ 2.0 3.0) (+ Ey2 (* dt Ey2_rhs))))
                   `(+ (* (/ 1.0 3.0) Ez0) (* (/ 2.0 3.0) (+ Ez2 (* dt Ez2_rhs)))))
             )
            (list
             (list `(+ f0 (* dt f0_rhs))
                   `(+ Ex0 (* dt Ex0_rhs))
                   `(+ Ey0 (* dt Ey0_rhs))
                   `(+ Ez0 (* dt Ez0_rhs)))
             (list `(+ (* 0.75 f0) (* 0.25 (+ f1 (* dt f1_rhs))))
                   `(+ (* 0.75 Ex0) (* 0.25 (+ Ex1 (* dt Ex1_rhs))))
                   `(+ (* 0.75 Ey0) (* 0.25 (+ Ey1 (* dt Ey1_rhs))))
                   `(+ (* 0.75 Ez0) (* 0.25 (+ Ez1 (* dt Ez1_rhs)))))
             (list `(+ (* (/ 1.0 3.0) f0) (* (/ 2.0 3.0) (+ f2 (* dt f2_rhs))))
                   `(+ (* (/ 1.0 3.0) Ex0) (* (/ 2.0 3.0) (+ Ex2 (* dt Ex2_rhs))))
                   `(+ (* (/ 1.0 3.0) Ey0) (* (/ 2.0 3.0) (+ Ey2 (* dt Ey2_rhs))))
                   `(+ (* (/ 1.0 3.0) Ez0) (* (/ 2.0 3.0) (+ Ez2 (* dt Ez2_rhs)))))
             )
            (list
             (list `(+ f0 (* dt f0_rhs))
                   `(+ Ex0 (* dt Ex0_rhs))
                   `(+ Ey0 (* dt Ey0_rhs))
                   `(+ Ez0 (* dt Ez0_rhs)))
             (list `(+ (* 0.75 f0) (* 0.25 (+ f1 (* dt f1_rhs))))
                   `(+ (* 0.75 Ex0) (* 0.25 (+ Ex1 (* dt Ex1_rhs))))
                   `(+ (* 0.75 Ey0) (* 0.25 (+ Ey1 (* dt Ey1_rhs))))
                   `(+ (* 0.75 Ez0) (* 0.25 (+ Ez1 (* dt Ez1_rhs)))))
             (list `(+ (* (/ 1.0 3.0) f0) (* (/ 2.0 3.0) (+ f2 (* dt f2_rhs))))
                   `(+ (* (/ 1.0 3.0) Ex0) (* (/ 2.0 3.0) (+ Ex2 (* dt Ex2_rhs))))
                   `(+ (* (/ 1.0 3.0) Ey0) (* (/ 2.0 3.0) (+ Ey2 (* dt Ey2_rhs))))
                   `(+ (* (/ 1.0 3.0) Ez0) (* (/ 2.0 3.0) (+ Ez2 (* dt Ez2_rhs)))))
             )
            (list
             (list `(+ f0 (* dt f0_rhs))
                   `(+ Ex0 (* dt Ex0_rhs))
                   `(+ Ey0 (* dt Ey0_rhs))
                   `(+ Ez0 (* dt Ez0_rhs)))
             (list `(+ (* 0.75 f0) (* 0.25 (+ f1 (* dt f1_rhs))))
                   `(+ (* 0.75 Ex0) (* 0.25 (+ Ex1 (* dt Ex1_rhs))))
                   `(+ (* 0.75 Ey0) (* 0.25 (+ Ey1 (* dt Ey1_rhs))))
                   `(+ (* 0.75 Ez0) (* 0.25 (+ Ez1 (* dt Ez1_rhs)))))
             (list `(+ (* (/ 1.0 3.0) f0) (* (/ 2.0 3.0) (+ f2 (* dt f2_rhs))))
                   `(+ (* (/ 1.0 3.0) Ex0) (* (/ 2.0 3.0) (+ Ex2 (* dt Ex2_rhs))))
                   `(+ (* (/ 1.0 3.0) Ey0) (* (/ 2.0 3.0) (+ Ey2 (* dt Ey2_rhs))))
                   `(+ (* (/ 1.0 3.0) Ez0) (* (/ 2.0 3.0) (+ Ez2 (* dt Ez2_rhs)))))
             )
            (list
             (list `(+ f0 (* dt f0_rhs))
                   `(+ Ex0 (* dt Ex0_rhs))
                   `(+ Ey0 (* dt Ey0_rhs))
                   `(+ Ez0 (* dt Ez0_rhs)))
             (list `(+ (* 0.75 f0) (* 0.25 (+ f1 (* dt f1_rhs))))
                   `(+ (* 0.75 Ex0) (* 0.25 (+ Ex1 (* dt Ex1_rhs))))
                   `(+ (* 0.75 Ey0) (* 0.25 (+ Ey1 (* dt Ey1_rhs))))
                   `(+ (* 0.75 Ez0) (* 0.25 (+ Ez1 (* dt Ez1_rhs)))))
             (list `(+ (* (/ 1.0 3.0) f0) (* (/ 2.0 3.0) (+ f2 (* dt f2_rhs))))
                   `(+ (* (/ 1.0 3.0) Ex0) (* (/ 2.0 3.0) (+ Ex2 (* dt Ex2_rhs))))
                   `(+ (* (/ 1.0 3.0) Ey0) (* (/ 2.0 3.0) (+ Ey2 (* dt Ey2_rhs))))
                   `(+ (* (/ 1.0 3.0) Ez0) (* (/ 2.0 3.0) (+ Ez2 (* dt Ez2_rhs)))))
             )
            )
   'source-stages (list
                   (list `(+ f0 (* dt f0_rhs))
                         `(+ Ex0 (* dt Ex0_rhs))
                         `(+ Ey0 (* dt Ey0_rhs))
                         `(+ Ez0 (* dt Ez0_rhs)))
                   (list `(+ (* 0.75 f0) (* 0.25 (+ f1 (* dt f1_rhs))))
                         `(+ (* 0.75 Ex0) (* 0.25 (+ Ex1 (* dt Ex1_rhs))))
                         `(+ (* 0.75 Ey0) (* 0.25 (+ Ey1 (* dt Ey1_rhs))))
                         `(+ (* 0.75 Ez0) (* 0.25 (+ Ez1 (* dt Ez1_rhs)))))
                   (list `(+ (* (/ 1.0 3.0) f0) (* (/ 2.0 3.0) (+ f2 (* dt f2_rhs))))
                         `(+ (* (/ 1.0 3.0) Ex0) (* (/ 2.0 3.0) (+ Ex2 (* dt Ex2_rhs))))
                         `(+ (* (/ 1.0 3.0) Ey0) (* (/ 2.0 3.0) (+ Ey2 (* dt Ey2_rhs))))
                         `(+ (* (/ 1.0 3.0) Ez0) (* (/ 2.0 3.0) (+ Ez2 (* dt Ez2_rhs)))))
                   )
   )
  )
                            