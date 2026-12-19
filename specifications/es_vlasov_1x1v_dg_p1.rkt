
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
   'sources (list 0.0 0.0)
   'source-speeds (list 0.0 0.0)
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

(define p1-modal-dg-1x1v
  (hash
   'name "p1-modal-dg"
   'order 2
   'basis (list
           (list
            1.0
            `xi)
           (list
            1.0
            `eta))
   'left-reconstruction (list
                         (list
                          `(+ (- f_0 f_1) (* eta (- f_2 f_3)))
                          `(+ (- Ex_0 Ex_1) (* eta (- Ex_2 Ex_3))))
                         (list
                          `(+ (- f_0 f_2) (* xi (- f_1 f_3)))
                          `(+ (- Ex_0 Ex_2) (* xi (- Ex_1 Ex_3)))))
   'right-reconstruction (list
                          (list
                           `(+ (+ f_0 f_1) (* eta (+ f_2 f_3)))
                           `(+ (+ Ex_0 Ex_1) (* eta (+ Ex_2 Ex_3))))
                          (list
                           `(+ (+ f_0 f_2) (* xi (+ f_1 f_3)))
                           `(+ (+ Ex_0 Ex_2) (* xi (+ Ex_1 Ex_3)))))
   'volume-integrals (let ([f_minus_minus `(+ (- (- f_0 (* (/ 1.0 (sqrt 3.0)) f_1)) (* (/ 1.0 (sqrt 3.0)) f_2)) (* (/ 1.0 3.0) f_3))]
                           [Ex_minus_minus `(+ (- (- Ex_0 (* (/ 1.0 (sqrt 3.0)) Ex_1)) (* (/ 1.0 (sqrt 3.0)) Ex_2)) (* (/ 1.0 3.0) Ex_3))]
                           [f_plus_minus `(- (+ (- f_0 (* (/ 1.0 (sqrt 3.0)) f_2)) (* (/ 1.0 (sqrt 3.0)) f_1)) (* (/ 1.0 3.0) f_3))]
                           [Ex_plus_minus `(- (+ (- Ex_0 (* (/ 1.0 (sqrt 3.0)) Ex_2)) (* (/ 1.0 (sqrt 3.0)) Ex_1)) (* (/ 1.0 3.0) Ex_3))]
                           [f_minus_plus `(- (+ (- f_0 (* (/ 1.0 (sqrt 3.0)) f_1)) (* (/ 1.0 (sqrt 3.0)) f_2)) (* (/ 1.0 3.0) f_3))]
                           [Ex_minus_plus `(- (+ (- Ex_0 (* (/ 1.0 (sqrt 3.0)) Ex_1)) (* (/ 1.0 (sqrt 3.0)) Ex_2)) (* (/ 1.0 3.0) Ex_3))]
                           [f_plus_plus `(+ (+ (+ f_0 (* (/ 1.0 (sqrt 3.0)) f_1)) (* (/ 1.0 (sqrt 3.0)) f_2)) (* (/ 1.0 3.0) f_3))]
                           [Ex_plus_plus `(+ (+ (+ Ex_0 (* (/ 1.0 (sqrt 3.0)) Ex_1)) (* (/ 1.0 (sqrt 3.0)) Ex_2)) (* (/ 1.0 3.0) Ex_3))])
                       (let ([flux_x_f_minus_minus `(* vx ,f_minus_minus)]
                             [flux_x_Ex_minus_minus `0.0]
                             [flux_x_f_plus_minus `(* vx ,f_plus_minus)]
                             [flux_x_Ex_plus_minus `0.0]
                             [flux_x_f_minus_plus `(* vx ,f_minus_plus)]
                             [flux_x_Ex_minus_plus `0.0]
                             [flux_x_f_plus_plus `(* vx ,f_plus_plus)]
                             [flux_x_Ex_plus_plus `0.0]
                             [flux_vx_f_minus_minus `(/ (* (* q ,Ex_minus_minus) ,f_minus_minus) m)]
                             [flux_vx_Ex_minus_minus `0.0]
                             [flux_vx_f_plus_minus `(/ (* (* q ,Ex_plus_minus) ,f_plus_minus) m)]
                             [flux_vx_Ex_plus_minus `0.0]
                             [flux_vx_f_minus_plus `(/ (* (* q ,Ex_minus_plus) ,f_minus_plus) m)]
                             [flux_vx_Ex_minus_plus `0.0]
                             [flux_vx_f_plus_plus `(/ (* (* q ,Ex_plus_plus) ,f_plus_plus) m)]
                             [flux_vx_Ex_plus_plus `0.0])
                         (list
                          (list
                           (list
                            `0.0
                            `0.0)
                           (list
                            `(+ (+ (+ ,flux_x_f_minus_minus ,flux_x_f_plus_minus) ,flux_x_f_minus_plus) ,flux_x_f_plus_plus)
                            `(+ (+ (+ ,flux_x_Ex_minus_minus ,flux_x_Ex_plus_minus) ,flux_x_Ex_minus_plus) ,flux_x_Ex_plus_plus))
                           (list
                            `0.0
                            `0.0)
                           (list
                            `(* (/ 1.0 (sqrt 3.0)) (- (+ ,flux_x_f_minus_plus ,flux_x_f_plus_plus) (+ ,flux_x_f_minus_minus ,flux_x_f_plus_minus)))
                            `(* (/ 1.0 (sqrt 3.0)) (- (+ ,flux_x_Ex_minus_plus ,flux_x_Ex_plus_plus) (+ ,flux_x_Ex_minus_minus ,flux_x_Ex_plus_minus)))))
                          (list
                           (list
                            `0.0
                            `0.0)
                           (list
                            `0.0
                            `0.0)
                           (list
                            `(+ (+ (+ ,flux_vx_f_minus_minus ,flux_vx_f_plus_minus) ,flux_vx_f_minus_plus) ,flux_vx_f_plus_plus)
                            `(+ (+ (+ ,flux_vx_Ex_minus_minus ,flux_vx_Ex_plus_minus) ,flux_vx_Ex_minus_plus) ,flux_vx_Ex_plus_plus))
                           (list
                            `(* (/ 1.0 (sqrt 3.0)) (- (+ ,flux_vx_f_minus_plus ,flux_vx_f_plus_plus) (+ ,flux_vx_f_minus_minus ,flux_vx_f_plus_minus)))
                            `(* (/ 1.0 (sqrt 3.0)) (- (+ ,flux_vx_Ex_minus_plus ,flux_vx_Ex_plus_plus) (+ ,flux_vx_Ex_minus_minus ,flux_vx_Ex_plus_minus))))))))
   )
  )

(define ssp-rk3-1x1v
  (hash
   'name "ssp-rk3"
   'order 3
   'stages (list
            (list
             (list `(+ f0 (* dt f0_rhs))
                   `(+ Ex0 (* dt Ex0_rhs)))
             (list `(+ (* 0.75 f0) (* 0.25 (+ f1 (* dt f1_rhs))))
                   `(+ (* 0.75 Ex0) (* 0.25 (+ Ex1 (* dt Ex1_rhs)))))
             (list `(+ (* (/ 1.0 3.0) f0) (* (/ 2.0 3.0) (+ f2 (* dt f2_rhs))))
                   `(+ (* (/ 1.0 3.0) Ex0) (* (/ 2.0 3.0) (+ Ex2 (* dt Ex2_rhs)))))
             )
            (list
             (list `(+ f0 (* dt f0_rhs))
                   `(+ Ex0 (* dt Ex0_rhs)))
             (list `(+ (* 0.75 f0) (* 0.25 (+ f1 (* dt f1_rhs))))
                   `(+ (* 0.75 Ex0) (* 0.25 (+ Ex1 (* dt Ex1_rhs)))))
             (list `(+ (* (/ 1.0 3.0) f0) (* (/ 2.0 3.0) (+ f2 (* dt f2_rhs))))
                   `(+ (* (/ 1.0 3.0) Ex0) (* (/ 2.0 3.0) (+ Ex2 (* dt Ex2_rhs)))))
             )
            )
   'source-stages (list
                   (list `(+ f0 (* dt f0_rhs))
                         `(+ Ex0 (* dt Ex0_rhs)))
                   (list `(+ (* 0.75 f0) (* 0.25 (+ f1 (* dt f1_rhs))))
                         `(+ (* 0.75 Ex0) (* 0.25 (+ Ex1 (* dt Ex1_rhs)))))
                   (list `(+ (* (/ 1.0 3.0) f0) (* (/ 2.0 3.0) (+ f2 (* dt f2_rhs))))
                         `(+ (* (/ 1.0 3.0) Ex0) (* (/ 2.0 3.0) (+ Ex2 (* dt Ex2_rhs)))))
                   )
   )
  )
                            