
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

(define p2-modal-dg-1x1v
  (hash
   'name "p2-modal-dg"
   'order 3
   'basis (list
           (list
            1.0
            `xi
            `(* 0.5 (- (* 3.0 xi xi) 1.0)))
           (list
            1.0
            `eta
            `(* 0.5 (- (* 3.0 eta eta) 1.0))))
   'left-reconstruction (list
                         (list
                          `(+ (+ (- f_0 f_1) f_2) (* eta (+ (- f_3 f_4) f_5)) (* (* 0.5 (- (* 3.0 eta eta) 1.0)) (+ (- f_6 f_7) f_8)))
                          `(+ (+ (- Ex_0 Ex_1) Ex_2) (* eta (+ (- Ex_3 Ex_4) Ex_5)) (* (* 0.5 (- (* 3.0 eta eta) 1.0)) (+ (- Ex_6 Ex_7) Ex_8))))
                         (list
                          `(+ (+ (- f_0 f_3) f_6) (* xi (+ (- f_1 f_4) f_7)) (* (* 0.5 (- (* 3.0 xi xi) 1.0)) (+ (- f_2 f_5) f_8)))
                          `(+ (+ (- Ex_0 Ex_3) Ex_6) (* xi (+ (- Ex_1 Ex_4) Ex_7)) (* (* 0.5 (- (* 3.0 xi xi) 1.0)) (+ (- Ex_2 Ex_5) Ex_8)))))
   'right-reconstruction (list
                          (list
                           `(+ (+ (+ f_0 f_1) f_2) (* eta (+ (+ f_3 f_4) f_5)) (* (* 0.5 (- (* 3.0 eta eta) 1.0)) (+ (+ f_6 f_7) f_8)))
                           `(+ (+ (+ Ex_0 Ex_1) Ex_2) (* eta (+ (+ Ex_3 Ex_4) Ex_5)) (* (* 0.5 (- (* 3.0 eta eta) 1.0)) (+ (+ Ex_6 Ex_7) Ex_8))))
                          (list
                           `(+ (+ (+ f_0 f_3) f_6) (* xi (+ (+ f_1 f_4) f_7)) (* (* 0.5 (- (* 3.0 xi xi) 1.0)) (+ (+ f_2 f_5) f_8)))
                           `(+ (+ (+ Ex_0 Ex_3) Ex_6) (* xi (+ (+ Ex_1 Ex_4) Ex_7)) (* (* 0.5 (- (* 3.0 xi xi) 1.0)) (+ (+ Ex_2 Ex_5) Ex_8)))))
   'volume-integrals (let ([f_minus_minus `(+ (+ (- f_0 (* (sqrt (/ 3.0 5.0)) f_1)) (* 0.4 f_2)) (* (- (sqrt (/ 3.0 5.0))) (+ (- f_3 (* (sqrt (/ 3.0 5.0)) f_4)) (* 0.4 f_5)))
                                              (* 0.4 (+ (- f_6 (* (sqrt (/ 3.0 5.0)) f_7)) (* 0.4 f_8))))]
                           [Ex_minus_minus `(+ (+ (- Ex_0 (* (sqrt (/ 3.0 5.0)) Ex_1)) (* 0.4 Ex_2)) (* (- (sqrt (/ 3.0 5.0))) (+ (- Ex_3 (* (sqrt (/ 3.0 5.0)) Ex_4)) (* 0.4 Ex_5)))
                                               (* 0.4 (+ (- Ex_6 (* (sqrt (/ 3.0 5.0)) Ex_7)) (* 0.4 Ex_8))))]
                           [f_center_minus `(+ (- f_0 (* 0.5 f_2)) (* (- (sqrt (/ 3.0 5.0))) (- f_3 (* 0.5 f_5))) (* 0.4 (- f_6 (* 0.5 f_8))))]
                           [Ex_center_minus `(+ (- Ex_0 (* 0.5 Ex_2)) (* (- (sqrt (/ 3.0 5.0))) (- Ex_3 (* 0.5 Ex_5))) (* 0.4 (- Ex_6 (* 0.5 Ex_8))))]
                           [f_plus_minus `(+ (+ (+ f_0 (* (sqrt (/ 3.0 5.0)) f_1)) (* 0.4 f_2)) (* (- (sqrt (/ 3.0 5.0))) (+ (+ f_3 (* (sqrt (/ 3.0 5.0)) f_4)) (* 0.4 f_5)))
                                             (* 0.4 (+ (+ f_6 (* (sqrt (/ 3.0 5.0)) f_7)) (* 0.4 f_8))))]
                           [Ex_plus_minus `(+ (+ (+ Ex_0 (* (sqrt (/ 3.0 5.0)) Ex_1)) (* 0.4 Ex_2)) (* (- (sqrt (/ 3.0 5.0))) (+ (+ Ex_3 (* (sqrt (/ 3.0 5.0)) Ex_4)) (* 0.4 Ex_5)))
                                              (* 0.4 (+ (+ Ex_6 (* (sqrt (/ 3.0 5.0)) Ex_7)) (* 0.4 Ex_8))))]
                           [f_minus_center `(- (+ (- f_0 (* (sqrt (/ 3.0 5.0)) f_1)) (* 0.4 f_2)) (* 0.5 (+ (- f_6 (* (sqrt (/ 3.0 5.0)) f_7)) (* 0.4 f_8))))]
                           [Ex_minus_center `(- (+ (- Ex_0 (* (sqrt (/ 3.0 5.0)) Ex_1)) (* 0.4 Ex_2)) (* 0.5 (+ (- Ex_6 (* (sqrt (/ 3.0 5.0)) Ex_7)) (* 0.4 Ex_8))))]
                           [f_center_center `(- (- f_0 (* 0.5 f_2)) (* 0.5 (- f_6 (* 0.5 f_8))))]
                           [Ex_center_center `(- (- Ex_0 (* 0.5 Ex_2)) (* 0.5 (- Ex_6 (* 0.5 Ex_8))))]
                           [f_plus_center `(- (+ (+ f_0 (* (sqrt (/ 3.0 5.0)) f_1)) (* 0.4 f_2)) (* 0.5 (+ (+ f_6 (* (sqrt (/ 3.0 5.0)) f_7)) (* 0.4 f_8))))]
                           [Ex_plus_center `(- (+ (+ Ex_0 (* (sqrt (/ 3.0 5.0)) Ex_1)) (* 0.4 Ex_2)) (* 0.5 (+ (+ Ex_6 (* (sqrt (/ 3.0 5.0)) Ex_7)) (* 0.4 Ex_8))))]
                           [f_minus_plus `(+ (+ (- f_0 (* (sqrt (/ 3.0 5.0)) f_1)) (* 0.4 f_2)) (* (sqrt (/ 3.0 5.0)) (+ (- f_3 (* (sqrt (/ 3.0 5.0)) f_4)) (* 0.4 f_5)))
                                             (* 0.4 (+ (- f_6 (* (sqrt (/ 3.0 5.0)) f_7)) (* 0.4 f_8))))]
                           [Ex_minus_plus `(+ (+ (- Ex_0 (* (sqrt (/ 3.0 5.0)) Ex_1)) (* 0.4 Ex_2)) (* (sqrt (/ 3.0 5.0)) (+ (- Ex_3 (* (sqrt (/ 3.0 5.0)) Ex_4)) (* 0.4 Ex_5)))
                                              (* 0.4 (+ (- Ex_6 (* (sqrt (/ 3.0 5.0)) Ex_7)) (* 0.4 Ex_8))))]
                           [f_center_plus `(+ (- f_0 (* 0.5 f_2)) (* (sqrt (/ 3.0 5.0)) (- f_3 (* 0.5 f_5))) (* 0.4 (- f_6 (* 0.5 f_8))))]
                           [Ex_center_plus `(+ (- Ex_0 (* 0.5 Ex_2)) (* (sqrt (/ 3.0 5.0)) (- Ex_3 (* 0.5 Ex_5))) (* 0.4 (- Ex_6 (* 0.5 Ex_8))))]
                           [f_plus_plus `(+ (+ (+ f_0 (* (sqrt (/ 3.0 5.0)) f_1)) (* 0.4 f_2)) (* (sqrt (/ 3.0 5.0)) (+ (+ f_3 (* (sqrt (/ 3.0 5.0)) f_4)) (* 0.4 f_5)))
                                            (* 0.4 (+ (+ f_6 (* (sqrt (/ 3.0 5.0)) f_7)) (* 0.4 f_8))))]
                           [Ex_plus_plus `(+ (+ (+ Ex_0 (* (sqrt (/ 3.0 5.0)) Ex_1)) (* 0.4 Ex_2)) (* (sqrt (/ 3.0 5.0)) (+ (+ Ex_3 (* (sqrt (/ 3.0 5.0)) Ex_4)) (* 0.4 Ex_5)))
                                             (* 0.4 (+ (+ Ex_6 (* (sqrt (/ 3.0 5.0)) Ex_7)) (* 0.4 Ex_8))))])
                       (let ([flux_x_f_minus_minus `(* vx ,f_minus_minus)]
                             [flux_x_Ex_minus_minus `0.0]
                             [flux_x_f_center_minus `(* vx ,f_center_minus)]
                             [flux_x_Ex_center_minus `0.0]
                             [flux_x_f_plus_minus `(* vx ,f_plus_minus)]
                             [flux_x_Ex_plus_minus `0.0]
                             [flux_x_f_minus_center `(* vx ,f_minus_center)]
                             [flux_x_Ex_minus_center `0.0]
                             [flux_x_f_center_center `(* vx ,f_center_center)]
                             [flux_x_Ex_center_center `0.0]
                             [flux_x_f_plus_center `(* vx ,f_plus_center)]
                             [flux_x_Ex_plus_center `0.0]
                             [flux_x_f_minus_plus `(* vx ,f_minus_plus)]
                             [flux_x_Ex_minus_plus `0.0]
                             [flux_x_f_center_plus `(* vx ,f_center_plus)]
                             [flux_x_Ex_center_plus `0.0]
                             [flux_x_f_plus_plus `(* vx ,f_plus_plus)]
                             [flux_x_Ex_plus_plus `0.0]
                             [flux_vx_f_minus_minus `(/ (* (* q ,Ex_minus_minus) ,f_minus_minus) m)]
                             [flux_vx_Ex_minus_minus `0.0]
                             [flux_vx_f_center_minus `(/ (* (* q ,Ex_center_minus) ,f_center_minus) m)]
                             [flux_vx_Ex_center_minus `0.0]
                             [flux_vx_f_plus_minus `(/ (* (* q ,Ex_plus_minus) ,f_plus_minus) m)]
                             [flux_vx_Ex_plus_minus `0.0]
                             [flux_vx_f_minus_center `(/ (* (* q ,Ex_minus_center) ,f_minus_center) m)]
                             [flux_vx_Ex_minus_center `0.0]
                             [flux_vx_f_center_center `(/ (* (* q ,Ex_center_center) ,f_center_center) m)]
                             [flux_vx_Ex_center_center `0.0]
                             [flux_vx_f_plus_center `(/ (* (* q ,Ex_plus_center) ,f_plus_center) m)]
                             [flux_vx_Ex_plus_center `0.0]
                             [flux_vx_f_minus_plus `(/ (* (* q ,Ex_minus_plus) ,f_minus_plus) m)]
                             [flux_vx_Ex_minus_plus `0.0]
                             [flux_vx_f_center_plus `(/ (* (* q ,Ex_center_plus) ,f_center_plus) m)]
                             [flux_vx_Ex_center_plus `0.0]
                             [flux_vx_f_plus_plus `(/ (* (* q ,Ex_plus_plus) ,f_plus_plus) m)]
                             [flux_vx_Ex_plus_plus `0.0])
                         (list
                          (list
                           (list
                            `0.0
                            `0.0)
                           (list
                            `(+ (+ (* (/ 5.0 9.0) (+ (+ (* (/ 5.0 9.0) ,flux_x_f_minus_minus) (* (/ 8.0 9.0) ,flux_x_f_center_minus)) (* (/ 5.0 9.0) ,flux_x_f_plus_minus)))
                                   (* (/ 8.0 9.0) (+ (+ (* (/ 5.0 9.0) ,flux_x_f_minus_center) (* (/ 8.0 9.0) ,flux_x_f_center_center)) (* (/ 5.0 9.0) ,flux_x_f_plus_center))))
                                (* (/ 5.0 9.0) (+ (+ (* (/ 5.0 9.0) ,flux_x_f_minus_plus) (* (/ 8.0 9.0) ,flux_x_f_center_plus)) (* (/ 5.0 9.0) ,flux_x_f_plus_plus))))
                            `(+ (+ (* (/ 5.0 9.0) (+ (+ (* (/ 5.0 9.0) ,flux_x_Ex_minus_minus) (* (/ 8.0 9.0) ,flux_x_Ex_center_minus)) (* (/ 5.0 9.0) ,flux_x_Ex_plus_minus)))
                                   (* (/ 8.0 9.0) (+ (+ (* (/ 5.0 9.0) ,flux_x_Ex_minus_center) (* (/ 8.0 9.0) ,flux_x_Ex_center_center)) (* (/ 5.0 9.0) ,flux_x_Ex_plus_center))))
                                (* (/ 5.0 9.0) (+ (+ (* (/ 5.0 9.0) ,flux_x_Ex_minus_plus) (* (/ 8.0 9.0) ,flux_x_Ex_center_plus)) (* (/ 5.0 9.0) ,flux_x_Ex_plus_plus)))))
                           (list
                            `(+ (+ (* (/ 5.0 9.0) (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_x_f_plus_minus ,flux_x_f_minus_minus)))
                                   (* (/ 8.0 9.0) (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_x_f_plus_center ,flux_x_f_minus_center))))
                                (* (/ 5.0 9.0) (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_x_f_plus_plus ,flux_x_f_minus_plus))))
                            `(+ (+ (* (/ 5.0 9.0) (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_x_Ex_plus_minus ,flux_x_Ex_minus_minus)))
                                   (* (/ 8.0 9.0) (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_x_Ex_plus_center ,flux_x_Ex_minus_center))))
                                (* (/ 5.0 9.0) (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_x_Ex_plus_plus ,flux_x_Ex_minus_plus)))))
                           (list
                            `0.0
                            `0.0)
                           (list
                            `(* (* (/ 5.0 9.0) (sqrt (/ 3.0 5.0)))
                                (- (+ (+ (* (/ 5.0 9.0) ,flux_x_f_minus_plus) (* (/ 8.0 9.0) ,flux_x_f_center_plus)) (* (/ 5.0 9.0) ,flux_x_f_plus_plus))
                                   (+ (+ (* (/ 5.0 9.0) ,flux_x_f_minus_minus) (* (/ 8.0 9.0) ,flux_x_f_center_minus)) (* (/ 5.0 9.0) ,flux_x_f_plus_minus))))
                            `(* (* (/ 5.0 9.0) (sqrt (/ 3.0 5.0)))
                                (- (+ (+ (* (/ 5.0 9.0) ,flux_x_Ex_minus_plus) (* (/ 8.0 9.0) ,flux_x_Ex_center_plus)) (* (/ 5.0 9.0) ,flux_x_Ex_plus_plus))
                                   (+ (+ (* (/ 5.0 9.0) ,flux_x_Ex_minus_minus) (* (/ 8.0 9.0) ,flux_x_Ex_center_minus)) (* (/ 5.0 9.0) ,flux_x_Ex_plus_minus)))))
                           (list
                            `(* (* (/ 5.0 9.0) (sqrt (/ 3.0 5.0)))
                                (- (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_x_f_plus_plus ,flux_x_f_minus_plus))
                                   (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_x_f_plus_minus ,flux_x_f_minus_minus))))
                            `(* (* (/ 5.0 9.0) (sqrt (/ 3.0 5.0)))
                                (- (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_x_Ex_plus_plus ,flux_x_Ex_minus_plus))
                                   (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_x_Ex_plus_minus ,flux_x_Ex_minus_minus)))))
                           (list
                            `0.0
                            `0.0)
                           (list
                            `(+ (+ (* (/ 5.0 9.0) (* 0.4 (+ (+ (* (/ 5.0 9.0) ,flux_x_f_minus_minus) (* (/ 8.0 9.0) ,flux_x_f_center_minus)) (* (/ 5.0 9.0) ,flux_x_f_plus_minus))))
                                   (- (* (/ 8.0 9.0) (* 0.5 (+ (+ (* (/ 5.0 9.0) ,flux_x_f_minus_center) (* (/ 8.0 9.0) ,flux_x_f_center_center))
                                                               (* (/ 5.0 9.0) ,flux_x_f_plus_center))))))
                                (* (/ 5.0 9.0) (* 0.4 (+ (+ (* (/ 5.0 9.0) ,flux_x_f_minus_plus) (* (/ 8.0 9.0) ,flux_x_f_center_plus)) (* (/ 5.0 9.0) ,flux_x_f_plus_plus)))))
                            `(+ (+ (* (/ 5.0 9.0) (* 0.4 (+ (+ (* (/ 5.0 9.0) ,flux_x_Ex_minus_minus) (* (/ 8.0 9.0) ,flux_x_Ex_center_minus)) (* (/ 5.0 9.0) ,flux_x_Ex_plus_minus))))
                                   (- (* (/ 8.0 9.0) (* 0.5 (+ (+ (* (/ 5.0 9.0) ,flux_x_Ex_minus_center) (* (/ 8.0 9.0) ,flux_x_Ex_center_center))
                                                               (* (/ 5.0 9.0) ,flux_x_Ex_plus_center))))))
                                (* (/ 5.0 9.0) (* 0.4 (+ (+ (* (/ 5.0 9.0) ,flux_x_Ex_minus_plus) (* (/ 8.0 9.0) ,flux_x_Ex_center_plus)) (* (/ 5.0 9.0) ,flux_x_Ex_plus_plus))))))
                           (list
                            `(+ (+ (* (/ 5.0 9.0) (* 0.4 (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_x_f_plus_minus ,flux_x_f_minus_minus))))
                                   (- (* (/ 8.0 9.0) (* 0.5 (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_x_f_plus_center ,flux_x_f_minus_center))))))
                                (* (/ 5.0 9.0) (* 0.4 (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_x_f_plus_plus ,flux_x_f_minus_plus)))))
                            `(+ (+ (* (/ 5.0 9.0) (* 0.4 (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_x_Ex_plus_minus ,flux_x_Ex_minus_minus))))
                                   (- (* (/ 8.0 9.0) (* 0.5 (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_x_Ex_plus_center ,flux_x_Ex_minus_center))))))
                                (* (/ 5.0 9.0) (* 0.4 (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_x_Ex_plus_plus ,flux_x_Ex_minus_plus)))))))
                          (list
                           (list
                            `0.0
                            `0.0)
                           (list
                            `0.0
                            `0.0)
                           (list
                            `0.0
                            `0.0)
                           (list
                            `(+ (+ (* (/ 5.0 9.0) (+ (+ (* (/ 5.0 9.0) ,flux_vx_f_minus_minus) (* (/ 8.0 9.0) ,flux_vx_f_minus_center)) (* (/ 5.0 9.0) ,flux_vx_f_minus_plus)))
                                   (* (/ 8.0 9.0) (+ (+ (* (/ 5.0 9.0) ,flux_vx_f_center_minus) (* (/ 8.0 9.0) ,flux_vx_f_center_center)) (* (/ 5.0 9.0) ,flux_vx_f_center_plus))))
                                (* (/ 5.0 9.0) (+ (+ (* (/ 5.0 9.0) ,flux_vx_f_plus_minus) (* (/ 8.0 9.0) ,flux_vx_f_plus_center)) (* (/ 5.0 9.0) ,flux_vx_f_plus_plus))))
                            `(+ (+ (* (/ 5.0 9.0) (+ (+ (* (/ 5.0 9.0) ,flux_vx_Ex_minus_minus) (* (/ 8.0 9.0) ,flux_vx_Ex_minus_center)) (* (/ 5.0 9.0) ,flux_vx_Ex_minus_plus)))
                                   (* (/ 8.0 9.0) (+ (+ (* (/ 5.0 9.0) ,flux_vx_Ex_center_minus) (* (/ 8.0 9.0) ,flux_vx_Ex_center_center)) (* (/ 5.0 9.0) ,flux_vx_Ex_center_plus))))
                                (* (/ 5.0 9.0) (+ (+ (* (/ 5.0 9.0) ,flux_vx_Ex_plus_minus) (* (/ 8.0 9.0) ,flux_vx_Ex_plus_center)) (* (/ 5.0 9.0) ,flux_vx_Ex_plus_plus)))))
                           (list
                            `(* (* (/ 5.0 9.0) (sqrt (/ 3.0 5.0)))
                                (- (+ (+ (* (/ 5.0 9.0) ,flux_vx_f_plus_minus) (* (/ 8.0 9.0) ,flux_vx_f_plus_center)) (* (/ 5.0 9.0) ,flux_vx_f_plus_plus))
                                   (+ (+ (* (/ 5.0 9.0) ,flux_vx_f_minus_minus) (* (/ 8.0 9.0) ,flux_vx_f_minus_center)) (* (/ 5.0 9.0) ,flux_vx_f_minus_plus))))
                            `(* (* (/ 5.0 9.0) (sqrt (/ 3.0 5.0)))
                                (- (+ (+ (* (/ 5.0 9.0) ,flux_vx_Ex_plus_minus) (* (/ 8.0 9.0) ,flux_vx_Ex_plus_center)) (* (/ 5.0 9.0) ,flux_vx_Ex_plus_plus))
                                   (+ (+ (* (/ 5.0 9.0) ,flux_vx_Ex_minus_minus) (* (/ 8.0 9.0) ,flux_vx_Ex_minus_center)) (* (/ 5.0 9.0) ,flux_vx_Ex_minus_plus)))))
                           (list
                            `(+ (+ (* (/ 5.0 9.0) (* 0.4 (+ (+ (* (/ 5.0 9.0) ,flux_vx_f_minus_minus) (* (/ 8.0 9.0) ,flux_vx_f_minus_center)) (* (/ 5.0 9.0) ,flux_vx_f_minus_plus))))
                                   (- (* (/ 8.0 9.0) (* 0.5 (+ (+ (* (/ 5.0 9.0) ,flux_vx_f_center_minus) (* (/ 8.0 9.0) ,flux_vx_f_center_center))
                                                               (* (/ 5.0 9.0) ,flux_vx_f_center_plus))))))
                                (* (/ 5.0 9.0) (* 0.4 (+ (+ (* (/ 5.0 9.0) ,flux_vx_f_plus_minus) (* (/ 8.0 9.0) ,flux_vx_f_plus_center)) (* (/ 5.0 9.0) ,flux_vx_f_plus_plus)))))
                            `(+ (+ (* (/ 5.0 9.0) (* 0.4 (+ (+ (* (/ 5.0 9.0) ,flux_vx_Ex_minus_minus) (* (/ 8.0 9.0) ,flux_vx_Ex_minus_center)) (* (/ 5.0 9.0) ,flux_vx_Ex_minus_plus))))
                                   (- (* (/ 8.0 9.0) (* 0.5 (+ (+ (* (/ 5.0 9.0) ,flux_vx_Ex_center_minus) (* (/ 8.0 9.0) ,flux_vx_Ex_center_center))
                                                               (* (/ 5.0 9.0) ,flux_vx_Ex_center_plus))))))
                                (* (/ 5.0 9.0) (* 0.4 (+ (+ (* (/ 5.0 9.0) ,flux_vx_Ex_plus_minus) (* (/ 8.0 9.0) ,flux_vx_Ex_plus_center)) (* (/ 5.0 9.0) ,flux_vx_Ex_plus_plus))))))
                           (list
                            `(+ (+ (* (/ 5.0 9.0) (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_vx_f_minus_plus ,flux_vx_f_minus_minus)))
                                   (* (/ 8.0 9.0) (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_vx_f_center_plus ,flux_vx_f_center_minus))))
                                (* (/ 5.0 9.0) (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_vx_f_plus_plus ,flux_vx_f_plus_minus))))
                            `(+ (+ (* (/ 5.0 9.0) (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_vx_Ex_minus_plus ,flux_vx_Ex_minus_minus)))
                                   (* (/ 8.0 9.0) (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_vx_Ex_center_plus ,flux_vx_Ex_center_minus))))
                                (* (/ 5.0 9.0) (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_vx_Ex_plus_plus ,flux_vx_Ex_plus_minus)))))
                           (list
                            `(* (* (/ 5.0 9.0) (sqrt (/ 3.0 5.0)))
                                (- (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_vx_f_plus_plus ,flux_vx_f_plus_minus))
                                   (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_vx_f_minus_plus ,flux_vx_f_minus_minus))))
                            `(* (* (/ 5.0 9.0) (sqrt (/ 3.0 5.0)))
                                (- (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_vx_Ex_plus_plus ,flux_vx_Ex_plus_minus))
                                   (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_vx_Ex_minus_plus ,flux_vx_Ex_minus_minus)))))
                           (list
                            `(+ (+ (* (/ 5.0 9.0) (* 0.4 (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_vx_f_minus_plus ,flux_vx_f_minus_minus))))
                                   (- (* (/ 8.0 9.0) (* 0.5 (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_vx_f_center_plus ,flux_vx_f_center_minus))))))
                                (* (/ 5.0 9.0) (* 0.4 (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_vx_f_plus_plus ,flux_vx_f_plus_minus)))))
                            `(+ (+ (* (/ 5.0 9.0) (* 0.4 (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_vx_Ex_minus_plus ,flux_vx_Ex_minus_minus))))
                                   (- (* (/ 8.0 9.0) (* 0.5 (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_vx_Ex_center_plus ,flux_vx_Ex_center_minus))))))
                                (* (/ 5.0 9.0) (* 0.4 (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_vx_Ex_plus_plus ,flux_vx_Ex_plus_minus))))))))))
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
                            