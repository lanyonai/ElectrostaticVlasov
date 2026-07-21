
#lang racket

(define es-vlasov-1x1v
  (hash
   'name "es-vlasov-1x1v"
   'coordinates (list `x `vx)
   'state (list `f `Ex)
   'state-assumptions (list)
   'parameters (list `q `m)
   'parameters-assumptions (list `(> m 0.0))
   'fluxes (list
            (list `(* vx f)
                  0.0)
            (list `(/ (* (* q Ex) f) m)
                  0.0))
   'wavespeeds (list
                (list `vx
                      0.0)
                (list `(/ (* q Ex) m)
                      0.0))
   'diffusive-fluxes (list
                      (list 0.0 0.0)
                      (list 0.0 0.0))
   )
  )

(define lax-friedrichs-1x1v
  (hash
   'name "lax-friedrichs"
   'waves (list
           (let ([flux_f_L `(* vx_L f_L)]
                 [flux_f_R `(* vx_R f_R)]
                 [flux_Ex_L 0.0]
                 [flux_Ex_R 0.0]
                 [amax `(max (abs vx_L) (abs vx_R))])
             (list
              (list `(* 0.5 (- (- f_R f_L) (/ (- ,flux_f_R ,flux_f_L) ,amax)))
                    `(* 0.5 (- (- Ex_R Ex_L) (/ (- ,flux_Ex_R ,flux_Ex_L) ,amax))))
              (list `(* 0.5 (+ (- f_R f_L) (/ (- ,flux_f_R ,flux_f_L) ,amax)))
                    `(* 0.5 (+ (- Ex_R Ex_L) (/ (- ,flux_Ex_R ,flux_Ex_L) ,amax))))
              )
             )
           (let ([flux_f_L `(/ (* (* q Ex_L) f_L) m)]
                 [flux_f_R `(/ (* (* q Ex_R) f_R) m)]
                 [flux_Ex_L 0.0]
                 [flux_Ex_R 0.0]
                 [amax `(max (abs (/ (* q Ex_L) m)) (abs (/ (* q Ex_R) m)))])
             (list
              (list `(* 0.5 (- (- f_R f_L) (/ (- ,flux_f_R ,flux_f_L) ,amax)))
                    `(* 0.5 (- (- Ex_R Ex_L) (/ (- ,flux_Ex_R ,flux_Ex_L) ,amax))))
              (list `(* 0.5 (+ (- f_R f_L) (/ (- ,flux_f_R ,flux_f_L) ,amax)))
                    `(* 0.5 (+ (- Ex_R Ex_L) (/ (- ,flux_Ex_R ,flux_Ex_L) ,amax))))
              )
             )
           )
   'speeds (list
            (let ([amax `(max (abs vx_L) (abs vx_R))])
              (list `(- ,amax) amax))
            (let ([amax `(max (abs (/ (* q Ex_L) m)) (abs (/ (* q  Ex_R) m)))])
              (list `(- ,amax) amax)))
   )
  )

(define minmod-1x1v
  (hash
   'name "minmod"
   'order 2
   'left-reconstruction (list
                         (let ([minmod_f `(+ (max 0.0 (min (- f f_L) (- f_R f))) (min 0.0 (max (- f f_L) (- f_R f))))]
                               [minmod_Ex `(+ (max 0.0 (min (- Ex Ex_L) (- Ex_R Ex))) (min 0.0 (max (- Ex Ex_L) (- Ex_R Ex))))])
                           (list `(- f (* 0.5 ,minmod_f))
                                 `(- Ex (* 0.5 ,minmod_Ex))))
                         (let ([minmod_f `(+ (max 0.0 (min (- f f_L) (- f_R f))) (min 0.0 (max (- f f_L) (- f_R f))))]
                               [minmod_Ex `(+ (max 0.0 (min (- Ex Ex_L) (- Ex_R Ex))) (min 0.0 (max (- Ex Ex_L) (- Ex_R Ex))))])
                           (list `(- f (* 0.5 ,minmod_f))
                                 `(- Ex (* 0.5 ,minmod_Ex)))))
   'right-reconstruction (list
                          (let ([minmod_f `(+ (max 0.0 (min (- f f_L) (- f_R f))) (min 0.0 (max (- f f_L) (- f_R f))))]
                                [minmod_Ex `(+ (max 0.0 (min (- Ex Ex_L) (- Ex_R Ex))) (min 0.0 (max (- Ex Ex_L) (- Ex_R Ex))))])
                            (list `(+ f (* 0.5 ,minmod_f))
                                  `(+ Ex (* 0.5 ,minmod_Ex))))
                          (let ([minmod_f `(+ (max 0.0 (min (- f f_L) (- f_R f))) (min 0.0 (max (- f f_L) (- f_R f))))]
                                [minmod_Ex `(+ (max 0.0 (min (- Ex Ex_L) (- Ex_R Ex))) (min 0.0 (max (- Ex Ex_L) (- Ex_R Ex))))])
                            (list `(+ f (* 0.5 ,minmod_f))
                                  `(+ Ex (* 0.5 ,minmod_Ex)))))
   )
  )
            