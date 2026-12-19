
#include <math.h>
#include <stdlib.h>
#include <stdbool.h>

typedef struct {
  double x;
  double vx;
} es_vlasov_1x1v_coordinates;

typedef struct {
  double f;
  double Ex;
} es_vlasov_1x1v_state;

static inline bool
es_vlasov_1x1v_state_valid(const es_vlasov_1x1v_state *U)
{
  double f = U->f;
  double Ex = U->Ex;
  
  return true;
}

typedef struct {
  double q;
  double m;
} es_vlasov_1x1v_parameters;

static inline bool
es_vlasov_1x1v_parameters_valid(const es_vlasov_1x1v_parameters *P)
{
  double q = P->q;
  double m = P->m;

  return (m > 0.0);
}

typedef struct {
  double flux_f;
  double flux_Ex;
} es_vlasov_1x1v_flux;

typedef struct {
  void (*x_flux)(const es_vlasov_1x1v_coordinates *C, const es_vlasov_1x1v_parameters *P,
    const es_vlasov_1x1v_state *U, es_vlasov_1x1v_flux *flux);
  void (*vx_flux)(const es_vlasov_1x1v_coordinates *C, const es_vlasov_1x1v_parameters *P,
    const es_vlasov_1x1v_state *U, es_vlasov_1x1v_flux *flux);
} es_vlasov_1x1v_fluxes_2D;

static inline void
es_vlasov_1x1v_x_flux(const es_vlasov_1x1v_coordinates *C, const es_vlasov_1x1v_parameters *P,
  const es_vlasov_1x1v_state *U, es_vlasov_1x1v_flux *flux)
{
  double x = C->x;
  double vx = C->vx;
  double q = P->q;
  double m = P->m;
  double f = U->f;
  double Ex = U->Ex;



  flux->flux_f = (vx * f);
  flux->flux_Ex = 0.0;
}

static inline void
es_vlasov_1x1v_vx_flux(const es_vlasov_1x1v_coordinates *C, const es_vlasov_1x1v_parameters *P,
  const es_vlasov_1x1v_state *U, es_vlasov_1x1v_flux *flux)
{
  double x = C->x;
  double vx = C->vx;
  double q = P->q;
  double m = P->m;
  double f = U->f;
  double Ex = U->Ex;



  flux->flux_f = (((q * Ex) * f) / m);
  flux->flux_Ex = 0.0;
}

static inline es_vlasov_1x1v_fluxes_2D
create_fluxes()
{
  es_vlasov_1x1v_fluxes_2D fluxes;

  fluxes.x_flux = es_vlasov_1x1v_x_flux;
  fluxes.vx_flux = es_vlasov_1x1v_vx_flux;
  
  return fluxes;
}

typedef struct {
  double mu1;
  double mu2;
} es_vlasov_1x1v_wavespeed;

typedef struct {
  void (*x_wavespeed)(const es_vlasov_1x1v_coordinates *C, const es_vlasov_1x1v_parameters *P,
    const es_vlasov_1x1v_state *U, es_vlasov_1x1v_wavespeed *wavespeed);
  void (*vx_wavespeed)(const es_vlasov_1x1v_coordinates *C, const es_vlasov_1x1v_parameters *P,
    const es_vlasov_1x1v_state *U, es_vlasov_1x1v_wavespeed *wavespeed);
} es_vlasov_1x1v_wavespeed_estimate_2D;

static inline void
es_vlasov_1x1v_x_wavespeed(const es_vlasov_1x1v_coordinates *C, const es_vlasov_1x1v_parameters *P,
  const es_vlasov_1x1v_state *U, es_vlasov_1x1v_wavespeed *wavespeed)
{
  double x = C->x;
  double vx = C->vx;
  double q = P->q;
  double m = P->m;
  double f = U->f;
  double Ex = U->Ex;



  wavespeed->mu1 = vx;
  wavespeed->mu2 = 0.0;
}

static inline void
es_vlasov_1x1v_vx_wavespeed(const es_vlasov_1x1v_coordinates *C, const es_vlasov_1x1v_parameters *P,
  const es_vlasov_1x1v_state *U, es_vlasov_1x1v_wavespeed *wavespeed)
{
  double x = C->x;
  double vx = C->vx;
  double q = P->q;
  double m = P->m;
  double f = U->f;
  double Ex = U->Ex;



  wavespeed->mu1 = ((q * Ex) / m);
  wavespeed->mu2 = 0.0;
}

static inline es_vlasov_1x1v_wavespeed_estimate_2D
create_wavespeeds()
{
  es_vlasov_1x1v_wavespeed_estimate_2D wavespeed_estimate;

  wavespeed_estimate.x_wavespeed = es_vlasov_1x1v_x_wavespeed;
  wavespeed_estimate.vx_wavespeed = es_vlasov_1x1v_vx_wavespeed;
  
  return wavespeed_estimate;
}

typedef struct {
  double f_x;
  double Ex_x;
  double f_vx;
  double Ex_vx;
} es_vlasov_1x1v_gradient;

typedef struct {
  double diffusive_flux_f;
  double diffusive_flux_Ex;
} es_vlasov_1x1v_diffusive_flux;

typedef struct {
  void (*x_diffusive_flux)(const es_vlasov_1x1v_coordinates *C, const es_vlasov_1x1v_parameters *P,
    const es_vlasov_1x1v_state *U, es_vlasov_1x1v_gradient *DU, es_vlasov_1x1v_diffusive_flux *flux);
  void (*vx_diffusive_flux)(const es_vlasov_1x1v_coordinates *C, const es_vlasov_1x1v_parameters *P,
    const es_vlasov_1x1v_state *U, es_vlasov_1x1v_gradient *DU, es_vlasov_1x1v_diffusive_flux *flux);
} es_vlasov_1x1v_diffusive_fluxes_2D;

static inline void
es_vlasov_1x1v_x_diffusive_flux(const es_vlasov_1x1v_coordinates *C, const es_vlasov_1x1v_parameters *P,
  const es_vlasov_1x1v_state *U, es_vlasov_1x1v_gradient *DU, es_vlasov_1x1v_diffusive_flux *diffusive_flux)
{
  double x = C->x;
  double vx = C->vx;
  double q = P->q;
  double m = P->m;
  double f = U->f;
  double Ex = U->Ex;
  double f_x = DU->f_x;
  double Ex_x = DU->Ex_x;
  double f_vx = DU->f_vx;
  double Ex_vx = DU->Ex_vx;



  diffusive_flux->diffusive_flux_f = 0.0;
  diffusive_flux->diffusive_flux_Ex = 0.0;
}

static inline void
es_vlasov_1x1v_vx_diffusive_flux(const es_vlasov_1x1v_coordinates *C, const es_vlasov_1x1v_parameters *P,
  const es_vlasov_1x1v_state *U, es_vlasov_1x1v_gradient *DU, es_vlasov_1x1v_diffusive_flux *diffusive_flux)
{
  double x = C->x;
  double vx = C->vx;
  double q = P->q;
  double m = P->m;
  double f = U->f;
  double Ex = U->Ex;
  double f_x = DU->f_x;
  double Ex_x = DU->Ex_x;
  double f_vx = DU->f_vx;
  double Ex_vx = DU->Ex_vx;



  diffusive_flux->diffusive_flux_f = 0.0;
  diffusive_flux->diffusive_flux_Ex = 0.0;
}

static inline es_vlasov_1x1v_diffusive_fluxes_2D
create_diffusive_fluxes()
{
  es_vlasov_1x1v_diffusive_fluxes_2D diffusive_fluxes;

  diffusive_fluxes.x_diffusive_flux = es_vlasov_1x1v_x_diffusive_flux;
  diffusive_fluxes.vx_diffusive_flux = es_vlasov_1x1v_vx_diffusive_flux;
  
  return diffusive_fluxes;
}

typedef struct {
  double source_f;
  double source_Ex;
} es_vlasov_1x1v_source;

static inline void
es_vlasov_1x1v_source_term(const es_vlasov_1x1v_coordinates *C, const es_vlasov_1x1v_parameters *P,
  const es_vlasov_1x1v_state *U, es_vlasov_1x1v_source *source)
{
  double x = C->x;
  double vx = C->vx;
  double q = P->q;
  double m = P->m;
  double f = U->f;
  double Ex = U->Ex;


  source->source_f = 0.0;
  source->source_Ex = 0.0;
}

typedef struct {
  double mu1;
  double mu2;
} es_vlasov_1x1v_source_speed;

static inline void
es_vlasov_1x1v_source_speed_estimate(const es_vlasov_1x1v_coordinates *C, const es_vlasov_1x1v_parameters *P,
  const es_vlasov_1x1v_state *U, es_vlasov_1x1v_source_speed *source_speed)
{
  double x = C->x;
  double vx = C->vx;
  double q = P->q;
  double m = P->m;
  double f = U->f;
  double Ex = U->Ex;


  source_speed->mu1 = 0.0;
  source_speed->mu2 = 0.0;
}

typedef struct {
  double wave_f;
  double wave_Ex;
} es_vlasov_1x1v_lax_friedrichs_wave;

typedef struct {
  es_vlasov_1x1v_lax_friedrichs_wave wave1;
  es_vlasov_1x1v_lax_friedrichs_wave wave2;
} es_vlasov_1x1v_lax_friedrichs_wave_family;

typedef struct {
  void (*x_wave_family)(const es_vlasov_1x1v_coordinates *C_L, const es_vlasov_1x1v_coordinates *C_R,
    const es_vlasov_1x1v_state *U_L, const es_vlasov_1x1v_state *U_R,
    const es_vlasov_1x1v_parameters *P, es_vlasov_1x1v_lax_friedrichs_wave_family *wave_family);
  void (*vx_wave_family)(const es_vlasov_1x1v_coordinates *C_L, const es_vlasov_1x1v_coordinates *C_R,
    const es_vlasov_1x1v_state *U_L, const es_vlasov_1x1v_state *U_R,
    const es_vlasov_1x1v_parameters *P, es_vlasov_1x1v_lax_friedrichs_wave_family *wave_family);
} es_vlasov_1x1v_lax_friedrichs_waves_2D;

static inline void
es_vlasov_1x1v_lax_friedrichs_x_wave_family(const es_vlasov_1x1v_coordinates *C_L, const es_vlasov_1x1v_coordinates *C_R,
  const es_vlasov_1x1v_state *U_L, const es_vlasov_1x1v_state *U_R,
  const es_vlasov_1x1v_parameters *P, es_vlasov_1x1v_lax_friedrichs_wave_family *wave_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double vx_L = C_L->vx;
  double vx_R = C_R->vx;
  double f_L = U_L->f;
  double f_R = U_R->f;
  double Ex_L = U_L->Ex;
  double Ex_R = U_R->Ex;
  double q = P->q;
  double m = P->m;

  double expr1 = (f_R - f_L);
  double expr2 = fmax(fabs(vx_L), fabs(vx_R));
  double expr3 = (((vx_R * f_R) - (vx_L * f_L)) / expr2);
  double expr4 = (Ex_R - Ex_L);
  double expr5 = (0.0 - 0.0);
  double expr6 = (expr5 / expr2);
  double expr7 = (q * Ex_R);
  double expr8 = (q * Ex_L);
  double expr9 = fmax(fabs((expr8 / m)), fabs((expr7 / m)));
  double expr10 = ((((expr7 * f_R) / m) - ((expr8 * f_L) / m)) / expr9);
  double expr11 = (expr5 / expr9);

  wave_family->wave1.wave_f = (0.5 * (expr1 - expr3));
  wave_family->wave1.wave_Ex = (0.5 * (expr4 - expr6));

  wave_family->wave2.wave_f = (0.5 * (expr1 + expr3));
  wave_family->wave2.wave_Ex = (0.5 * (expr4 + expr6));
}

static inline void
es_vlasov_1x1v_lax_friedrichs_vx_wave_family(const es_vlasov_1x1v_coordinates *C_L, const es_vlasov_1x1v_coordinates *C_R,
  const es_vlasov_1x1v_state *U_L, const es_vlasov_1x1v_state *U_R,
  const es_vlasov_1x1v_parameters *P, es_vlasov_1x1v_lax_friedrichs_wave_family *wave_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double vx_L = C_L->vx;
  double vx_R = C_R->vx;
  double f_L = U_L->f;
  double f_R = U_R->f;
  double Ex_L = U_L->Ex;
  double Ex_R = U_R->Ex;
  double q = P->q;
  double m = P->m;

  double expr1 = (f_R - f_L);
  double expr2 = fmax(fabs(vx_L), fabs(vx_R));
  double expr3 = (((vx_R * f_R) - (vx_L * f_L)) / expr2);
  double expr4 = (Ex_R - Ex_L);
  double expr5 = (0.0 - 0.0);
  double expr6 = (expr5 / expr2);
  double expr7 = (q * Ex_R);
  double expr8 = (q * Ex_L);
  double expr9 = fmax(fabs((expr8 / m)), fabs((expr7 / m)));
  double expr10 = ((((expr7 * f_R) / m) - ((expr8 * f_L) / m)) / expr9);
  double expr11 = (expr5 / expr9);

  wave_family->wave1.wave_f = (0.5 * (expr1 - expr10));
  wave_family->wave1.wave_Ex = (0.5 * (expr4 - expr11));

  wave_family->wave2.wave_f = (0.5 * (expr1 + expr10));
  wave_family->wave2.wave_Ex = (0.5 * (expr4 + expr11));
}

static inline es_vlasov_1x1v_lax_friedrichs_waves_2D
create_waves()
{
  es_vlasov_1x1v_lax_friedrichs_waves_2D waves;

  waves.x_wave_family = es_vlasov_1x1v_lax_friedrichs_x_wave_family;
  waves.vx_wave_family = es_vlasov_1x1v_lax_friedrichs_vx_wave_family;
  
  return waves;
}

static inline bool
es_vlasov_1x1v_lax_friedrichs_x_waves_consistent(const es_vlasov_1x1v_coordinates *C, const es_vlasov_1x1v_state *U,
  const es_vlasov_1x1v_parameters *P)
{
  es_vlasov_1x1v_lax_friedrichs_wave_family wave_family;
  es_vlasov_1x1v_lax_friedrichs_x_wave_family(C, C, U, U, P, &wave_family);

  double f_wave1 = wave_family.wave1.wave_f;
  double f_wave2 = wave_family.wave2.wave_f;
  double Ex_wave1 = wave_family.wave1.wave_Ex;
  double Ex_wave2 = wave_family.wave2.wave_Ex;

  return ((fabs(f_wave1) < 1.0e-8) && (fabs(f_wave2) < 1.0e-8) &&
    (fabs(Ex_wave1) < 1.0e-8) && (fabs(Ex_wave2) < 1.0e-8));
}

static inline bool
es_vlasov_1x1v_lax_friedrichs_vx_waves_consistent(const es_vlasov_1x1v_coordinates *C, const es_vlasov_1x1v_state *U,
  const es_vlasov_1x1v_parameters *P)
{
  es_vlasov_1x1v_lax_friedrichs_wave_family wave_family;
  es_vlasov_1x1v_lax_friedrichs_vx_wave_family(C, C, U, U, P, &wave_family);

  double f_wave1 = wave_family.wave1.wave_f;
  double f_wave2 = wave_family.wave2.wave_f;
  double Ex_wave1 = wave_family.wave1.wave_Ex;
  double Ex_wave2 = wave_family.wave2.wave_Ex;

  return ((fabs(f_wave1) < 1.0e-8) && (fabs(f_wave2) < 1.0e-8) &&
    (fabs(Ex_wave1) < 1.0e-8) && (fabs(Ex_wave2) < 1.0e-8));
}

static inline bool
es_vlasov_1x1v_lax_friedrichs_x_waves_valid(const es_vlasov_1x1v_coordinates *C_L, const es_vlasov_1x1v_coordinates *C_R,
  const es_vlasov_1x1v_state *U_L, const es_vlasov_1x1v_state *U_R, const es_vlasov_1x1v_parameters *P)
{
  double f_L = U_L->f;
  double f_R = U_R->f;
  double Ex_L = U_L->Ex;
  double Ex_R = U_R->Ex;

  double f_jump = f_R - f_L;
  double Ex_jump = Ex_R - Ex_L;

  es_vlasov_1x1v_lax_friedrichs_wave_family wave_family;
  es_vlasov_1x1v_lax_friedrichs_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  double f_wave_sum = wave_family.wave1.wave_f + wave_family.wave2.wave_f;
  double Ex_wave_sum = wave_family.wave1.wave_Ex + wave_family.wave2.wave_Ex;

  return (fabs(f_jump - f_wave_sum) < 1.0e-8) && (fabs(Ex_jump - Ex_wave_sum) < 1.0e-8);
}

static inline bool
es_vlasov_1x1v_lax_friedrichs_vx_waves_valid(const es_vlasov_1x1v_coordinates *C_L, const es_vlasov_1x1v_coordinates *C_R,
  const es_vlasov_1x1v_state *U_L, const es_vlasov_1x1v_state *U_R, const es_vlasov_1x1v_parameters *P)
{
  double f_L = U_L->f;
  double f_R = U_R->f;
  double Ex_L = U_L->Ex;
  double Ex_R = U_R->Ex;

  double f_jump = f_R - f_L;
  double Ex_jump = Ex_R - Ex_L;

  es_vlasov_1x1v_lax_friedrichs_wave_family wave_family;
  es_vlasov_1x1v_lax_friedrichs_vx_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  double f_wave_sum = wave_family.wave1.wave_f + wave_family.wave2.wave_f;
  double Ex_wave_sum = wave_family.wave1.wave_Ex + wave_family.wave2.wave_Ex;

  return (fabs(f_jump - f_wave_sum) < 1.0e-8) && (fabs(Ex_jump - Ex_wave_sum) < 1.0e-8);
}

typedef struct {
  double speed1;
  double speed2;
} es_vlasov_1x1v_lax_friedrichs_speed_family;

typedef struct {
  void (*x_speed_family)(const es_vlasov_1x1v_coordinates *C_L, const es_vlasov_1x1v_coordinates *C_R,
    const es_vlasov_1x1v_state *U_L, const es_vlasov_1x1v_state *U_R,
    const es_vlasov_1x1v_parameters *P, es_vlasov_1x1v_lax_friedrichs_speed_family *speed_family);
  void (*vx_speed_family)(const es_vlasov_1x1v_coordinates *C_L, const es_vlasov_1x1v_coordinates *C_R,
    const es_vlasov_1x1v_state *U_L, const es_vlasov_1x1v_state *U_R,
    const es_vlasov_1x1v_parameters *P, es_vlasov_1x1v_lax_friedrichs_speed_family *speed_family);
} es_vlasov_1x1v_lax_friedrichs_speeds_2D;

static inline void
es_vlasov_1x1v_lax_friedrichs_x_speed_family(const es_vlasov_1x1v_coordinates *C_L, const es_vlasov_1x1v_coordinates *C_R,
  const es_vlasov_1x1v_state *U_L, const es_vlasov_1x1v_state *U_R,
  const es_vlasov_1x1v_parameters *P, es_vlasov_1x1v_lax_friedrichs_speed_family *speed_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double vx_L = C_L->vx;
  double vx_R = C_R->vx;
  double f_L = U_L->f;
  double f_R = U_R->f;
  double Ex_L = U_L->Ex;
  double Ex_R = U_R->Ex;
  double q = P->q;
  double m = P->m;

  double expr1 = fmax(fabs(vx_L), fabs(vx_R));
  double expr2 = fmax(fabs(((q * Ex_L) / m)), fabs(((q * Ex_R) / m)));

  speed_family->speed1 = -(expr1);
  speed_family->speed2 = expr1;
}

static inline void
es_vlasov_1x1v_lax_friedrichs_vx_speed_family(const es_vlasov_1x1v_coordinates *C_L, const es_vlasov_1x1v_coordinates *C_R,
  const es_vlasov_1x1v_state *U_L, const es_vlasov_1x1v_state *U_R,
  const es_vlasov_1x1v_parameters *P, es_vlasov_1x1v_lax_friedrichs_speed_family *speed_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double vx_L = C_L->vx;
  double vx_R = C_R->vx;
  double f_L = U_L->f;
  double f_R = U_R->f;
  double Ex_L = U_L->Ex;
  double Ex_R = U_R->Ex;
  double q = P->q;
  double m = P->m;

  double expr1 = fmax(fabs(vx_L), fabs(vx_R));
  double expr2 = fmax(fabs(((q * Ex_L) / m)), fabs(((q * Ex_R) / m)));

  speed_family->speed1 = -(expr2);
  speed_family->speed2 = expr2;
}

static inline es_vlasov_1x1v_lax_friedrichs_speeds_2D
create_speeds()
{
  es_vlasov_1x1v_lax_friedrichs_speeds_2D speeds;

  speeds.x_speed_family = es_vlasov_1x1v_lax_friedrichs_x_speed_family;
  speeds.vx_speed_family = es_vlasov_1x1v_lax_friedrichs_vx_speed_family;

  return speeds;
}

typedef struct {
  double fluctuation_f;
  double fluctuation_Ex;
} es_vlasov_1x1v_lax_friedrichs_fluctuation;

typedef struct {
  void (*x_fluctuation)(const es_vlasov_1x1v_coordinates *C_L, const es_vlasov_1x1v_coordinates *C_R,
    const es_vlasov_1x1v_state *U_L, const es_vlasov_1x1v_state *U_R,
    const es_vlasov_1x1v_parameters *P, es_vlasov_1x1v_lax_friedrichs_fluctuation *fluctuation);
  void (*vx_fluctuation)(const es_vlasov_1x1v_coordinates *C_L, const es_vlasov_1x1v_coordinates *C_R,
    const es_vlasov_1x1v_state *U_L, const es_vlasov_1x1v_state *U_R,
    const es_vlasov_1x1v_parameters *P, es_vlasov_1x1v_lax_friedrichs_fluctuation *fluctuation);
} es_vlasov_1x1v_lax_friedrichs_fluctuations_2D;

static inline void
es_vlasov_1x1v_lax_friedrichs_x_left_fluctuation(const es_vlasov_1x1v_coordinates *C_L, const es_vlasov_1x1v_coordinates *C_R,
  const es_vlasov_1x1v_state *U_L, const es_vlasov_1x1v_state *U_R,
  const es_vlasov_1x1v_parameters *P, es_vlasov_1x1v_lax_friedrichs_fluctuation *left_fluctuation)
{
  es_vlasov_1x1v_lax_friedrichs_wave_family wave_family;
  es_vlasov_1x1v_lax_friedrichs_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  es_vlasov_1x1v_lax_friedrichs_speed_family speed_family;
  es_vlasov_1x1v_lax_friedrichs_x_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

  left_fluctuation->fluctuation_f = 
    (wave_family.wave1.wave_f * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_f * fmin(speed_family.speed2, 0.0));

  left_fluctuation->fluctuation_Ex = 
    (wave_family.wave1.wave_Ex * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Ex * fmin(speed_family.speed2, 0.0));
}

static inline void
es_vlasov_1x1v_lax_friedrichs_vx_left_fluctuation(const es_vlasov_1x1v_coordinates *C_L, const es_vlasov_1x1v_coordinates *C_R,
  const es_vlasov_1x1v_state *U_L, const es_vlasov_1x1v_state *U_R,
  const es_vlasov_1x1v_parameters *P, es_vlasov_1x1v_lax_friedrichs_fluctuation *left_fluctuation)
{
  es_vlasov_1x1v_lax_friedrichs_wave_family wave_family;
  es_vlasov_1x1v_lax_friedrichs_vx_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  es_vlasov_1x1v_lax_friedrichs_speed_family speed_family;
  es_vlasov_1x1v_lax_friedrichs_vx_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

  left_fluctuation->fluctuation_f = 
    (wave_family.wave1.wave_f * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_f * fmin(speed_family.speed2, 0.0));

  left_fluctuation->fluctuation_Ex = 
    (wave_family.wave1.wave_Ex * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Ex * fmin(speed_family.speed2, 0.0));
}

static inline void
es_vlasov_1x1v_lax_friedrichs_x_right_fluctuation(const es_vlasov_1x1v_coordinates *C_L, const es_vlasov_1x1v_coordinates *C_R,
  const es_vlasov_1x1v_state *U_L, const es_vlasov_1x1v_state *U_R,
  const es_vlasov_1x1v_parameters *P, es_vlasov_1x1v_lax_friedrichs_fluctuation *right_fluctuation)
{
  es_vlasov_1x1v_lax_friedrichs_wave_family wave_family;
  es_vlasov_1x1v_lax_friedrichs_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  es_vlasov_1x1v_lax_friedrichs_speed_family speed_family;
  es_vlasov_1x1v_lax_friedrichs_x_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

  right_fluctuation->fluctuation_f = 
    (wave_family.wave1.wave_f * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_f * fmax(speed_family.speed2, 0.0));

  right_fluctuation->fluctuation_Ex = 
    (wave_family.wave1.wave_Ex * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Ex * fmax(speed_family.speed2, 0.0));
}

static inline void
es_vlasov_1x1v_lax_friedrichs_vx_right_fluctuation(const es_vlasov_1x1v_coordinates *C_L, const es_vlasov_1x1v_coordinates *C_R,
  const es_vlasov_1x1v_state *U_L, const es_vlasov_1x1v_state *U_R,
  const es_vlasov_1x1v_parameters *P, es_vlasov_1x1v_lax_friedrichs_fluctuation *right_fluctuation)
{
  es_vlasov_1x1v_lax_friedrichs_wave_family wave_family;
  es_vlasov_1x1v_lax_friedrichs_vx_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  es_vlasov_1x1v_lax_friedrichs_speed_family speed_family;
  es_vlasov_1x1v_lax_friedrichs_vx_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

  right_fluctuation->fluctuation_f = 
    (wave_family.wave1.wave_f * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_f * fmax(speed_family.speed2, 0.0));

  right_fluctuation->fluctuation_Ex = 
    (wave_family.wave1.wave_Ex * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Ex * fmax(speed_family.speed2, 0.0));
}

static inline es_vlasov_1x1v_lax_friedrichs_fluctuations_2D
create_left_fluctuations()
{
  es_vlasov_1x1v_lax_friedrichs_fluctuations_2D left_fluctuations;

  left_fluctuations.x_fluctuation = es_vlasov_1x1v_lax_friedrichs_x_left_fluctuation;
  left_fluctuations.vx_fluctuation = es_vlasov_1x1v_lax_friedrichs_vx_left_fluctuation;

  return left_fluctuations;
}

static inline es_vlasov_1x1v_lax_friedrichs_fluctuations_2D
create_right_fluctuations()
{
  es_vlasov_1x1v_lax_friedrichs_fluctuations_2D right_fluctuations;

  right_fluctuations.x_fluctuation = es_vlasov_1x1v_lax_friedrichs_x_right_fluctuation;
  right_fluctuations.vx_fluctuation = es_vlasov_1x1v_lax_friedrichs_vx_right_fluctuation;

  return right_fluctuations;
}

static inline bool
es_vlasov_1x1v_lax_friedrichs_x_left_fluctuations_consistent(const es_vlasov_1x1v_coordinates *C, const es_vlasov_1x1v_state *U,
  const es_vlasov_1x1v_parameters *P)
{
  es_vlasov_1x1v_lax_friedrichs_fluctuation left_fluctuation;
  es_vlasov_1x1v_lax_friedrichs_x_left_fluctuation(C, C, U, U, P, &left_fluctuation);

  double f_left_fluctuation = left_fluctuation.fluctuation_f;
  double Ex_left_fluctuation = left_fluctuation.fluctuation_Ex;

  return ((fabs(f_left_fluctuation) < 1.0e-8) && (fabs(Ex_left_fluctuation) < 1.0e-8));
}

static inline bool
es_vlasov_1x1v_lax_friedrichs_vx_left_fluctuations_consistent(const es_vlasov_1x1v_coordinates *C, const es_vlasov_1x1v_state *U,
  const es_vlasov_1x1v_parameters *P)
{
  es_vlasov_1x1v_lax_friedrichs_fluctuation left_fluctuation;
  es_vlasov_1x1v_lax_friedrichs_vx_left_fluctuation(C, C, U, U, P, &left_fluctuation);

  double f_left_fluctuation = left_fluctuation.fluctuation_f;
  double Ex_left_fluctuation = left_fluctuation.fluctuation_Ex;

  return ((fabs(f_left_fluctuation) < 1.0e-8) && (fabs(Ex_left_fluctuation) < 1.0e-8));
}

static inline bool
es_vlasov_1x1v_lax_friedrichs_x_right_fluctuations_consistent(const es_vlasov_1x1v_coordinates *C, const es_vlasov_1x1v_state *U,
  const es_vlasov_1x1v_parameters *P)
{
  es_vlasov_1x1v_lax_friedrichs_fluctuation right_fluctuation;
  es_vlasov_1x1v_lax_friedrichs_x_right_fluctuation(C, C, U, U, P, &right_fluctuation);

  double f_right_fluctuation = right_fluctuation.fluctuation_f;
  double Ex_right_fluctuation = right_fluctuation.fluctuation_Ex;

  return ((fabs(f_right_fluctuation) < 1.0e-8) && (fabs(Ex_right_fluctuation) < 1.0e-8));
}

static inline bool
es_vlasov_1x1v_lax_friedrichs_vx_right_fluctuations_consistent(const es_vlasov_1x1v_coordinates *C, const es_vlasov_1x1v_state *U,
  const es_vlasov_1x1v_parameters *P)
{
  es_vlasov_1x1v_lax_friedrichs_fluctuation right_fluctuation;
  es_vlasov_1x1v_lax_friedrichs_vx_right_fluctuation(C, C, U, U, P, &right_fluctuation);

  double f_right_fluctuation = right_fluctuation.fluctuation_f;
  double Ex_right_fluctuation = right_fluctuation.fluctuation_Ex;

  return ((fabs(f_right_fluctuation) < 1.0e-8) && (fabs(Ex_right_fluctuation) < 1.0e-8));
}

static inline bool
es_vlasov_1x1v_lax_friedrichs_x_fluctuations_valid(const es_vlasov_1x1v_coordinates *C_L, const es_vlasov_1x1v_coordinates *C_R,
  const es_vlasov_1x1v_state *U_L, const es_vlasov_1x1v_state *U_R, const es_vlasov_1x1v_parameters *P)
{
  es_vlasov_1x1v_flux left_flux;
  es_vlasov_1x1v_x_flux(C_L, P, U_L, &left_flux);

  es_vlasov_1x1v_flux right_flux;
  es_vlasov_1x1v_x_flux(C_R, P, U_R, &right_flux);

  double f_flux_jump = right_flux.flux_f - left_flux.flux_f;
  double Ex_flux_jump = right_flux.flux_Ex - left_flux.flux_Ex;

  es_vlasov_1x1v_lax_friedrichs_fluctuation left_fluctuation;
  es_vlasov_1x1v_lax_friedrichs_x_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  es_vlasov_1x1v_lax_friedrichs_fluctuation right_fluctuation;
  es_vlasov_1x1v_lax_friedrichs_x_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

  double f_fluctuation_sum = left_fluctuation.fluctuation_f + right_fluctuation.fluctuation_f;
  double Ex_fluctuation_sum = left_fluctuation.fluctuation_Ex + right_fluctuation.fluctuation_Ex;

  return (fabs(f_flux_jump - f_fluctuation_sum) < 1.0e-8) && (fabs(Ex_flux_jump - Ex_fluctuation_sum) < 1.0e-8);
}

static inline bool
es_vlasov_1x1v_lax_friedrichs_vx_fluctuations_valid(const es_vlasov_1x1v_coordinates *C_L, const es_vlasov_1x1v_coordinates *C_R,
  const es_vlasov_1x1v_state *U_L, const es_vlasov_1x1v_state *U_R, const es_vlasov_1x1v_parameters *P)
{
  es_vlasov_1x1v_flux left_flux;
  es_vlasov_1x1v_vx_flux(C_L, P, U_L, &left_flux);

  es_vlasov_1x1v_flux right_flux;
  es_vlasov_1x1v_vx_flux(C_R, P, U_R, &right_flux);

  double f_flux_jump = right_flux.flux_f - left_flux.flux_f;
  double Ex_flux_jump = right_flux.flux_Ex - left_flux.flux_Ex;

  es_vlasov_1x1v_lax_friedrichs_fluctuation left_fluctuation;
  es_vlasov_1x1v_lax_friedrichs_vx_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  es_vlasov_1x1v_lax_friedrichs_fluctuation right_fluctuation;
  es_vlasov_1x1v_lax_friedrichs_vx_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

  double f_fluctuation_sum = left_fluctuation.fluctuation_f + right_fluctuation.fluctuation_f;
  double Ex_fluctuation_sum = left_fluctuation.fluctuation_Ex + right_fluctuation.fluctuation_Ex;

  return (fabs(f_flux_jump - f_fluctuation_sum) < 1.0e-8) && (fabs(Ex_flux_jump - Ex_fluctuation_sum) < 1.0e-8);
}

typedef struct {
  double dg_state_f_0;
  double dg_state_f_1;
  double dg_state_f_2;
  double dg_state_f_3;
  double dg_state_Ex_0;
  double dg_state_Ex_1;
  double dg_state_Ex_2;
  double dg_state_Ex_3;
} es_vlasov_1x1v_p1_modal_dg_state;

typedef struct {
  double dg_basis_0;
  double dg_basis_1;
} es_vlasov_1x1v_p1_modal_dg_basis;

typedef struct {
  void (*x_basis)(const double xi, es_vlasov_1x1v_p1_modal_dg_basis *basis);
  void (*vx_basis)(const double eta, es_vlasov_1x1v_p1_modal_dg_basis *basis);
} es_vlasov_1x1v_p1_modal_dg_basis_2D;

static inline void
es_vlasov_1x1v_p1_modal_dg_x_basis(const double xi, es_vlasov_1x1v_p1_modal_dg_basis *basis)
{
  basis->dg_basis_0 = 1.0;
  basis->dg_basis_1 = xi;
}

static inline void
es_vlasov_1x1v_p1_modal_dg_vx_basis(const double eta, es_vlasov_1x1v_p1_modal_dg_basis *basis)
{
  basis->dg_basis_0 = 1.0;
  basis->dg_basis_1 = eta;
}

static inline es_vlasov_1x1v_p1_modal_dg_basis_2D
create_basis()
{
  es_vlasov_1x1v_p1_modal_dg_basis_2D basis;

  basis.x_basis = es_vlasov_1x1v_p1_modal_dg_x_basis;
  basis.vx_basis = es_vlasov_1x1v_p1_modal_dg_vx_basis;

  return basis;
}

typedef struct {
  double dg_reconstruction_f;
  double dg_reconstruction_Ex;
} es_vlasov_1x1v_p1_modal_dg_reconstruction;

typedef struct {
  void (*x_dg_reconstruction)(const double xi, const double eta, const es_vlasov_1x1v_coordinates *C, const es_vlasov_1x1v_parameters *P,
    const es_vlasov_1x1v_p1_modal_dg_state *dg_state, es_vlasov_1x1v_p1_modal_dg_reconstruction *dg_reconstruction);
  void (*vx_dg_reconstruction)(const double xi, const double eta, const es_vlasov_1x1v_coordinates *C, const es_vlasov_1x1v_parameters *P,
    const es_vlasov_1x1v_p1_modal_dg_state *dg_state, es_vlasov_1x1v_p1_modal_dg_reconstruction *dg_reconstruction);
} es_vlasov_1x1v_p1_modal_dg_reconstruction_2D;

static inline void
es_vlasov_1x1v_p1_modal_dg_x_left_reconstruction(const double xi, const double eta, const es_vlasov_1x1v_coordinates *C,
  const es_vlasov_1x1v_parameters *P, const es_vlasov_1x1v_p1_modal_dg_state *dg_state,
  es_vlasov_1x1v_p1_modal_dg_reconstruction *left_reconstruction)
{
  double x = C->x;
  double vx = C->vx;
  double q = P->q;
  double m = P->m;
  double f_0 = dg_state->dg_state_f_0;
  double f_1 = dg_state->dg_state_f_1;
  double f_2 = dg_state->dg_state_f_2;
  double f_3 = dg_state->dg_state_f_3;
  double Ex_0 = dg_state->dg_state_Ex_0;
  double Ex_1 = dg_state->dg_state_Ex_1;
  double Ex_2 = dg_state->dg_state_Ex_2;
  double Ex_3 = dg_state->dg_state_Ex_3;

  left_reconstruction->dg_reconstruction_f = ((f_0 - f_1) + (eta * (f_2 - f_3)));
  left_reconstruction->dg_reconstruction_Ex = ((Ex_0 - Ex_1) + (eta * (Ex_2 - Ex_3)));
}

static inline void
es_vlasov_1x1v_p1_modal_dg_vx_left_reconstruction(const double xi, const double eta, const es_vlasov_1x1v_coordinates *C,
  const es_vlasov_1x1v_parameters *P, const es_vlasov_1x1v_p1_modal_dg_state *dg_state,
  es_vlasov_1x1v_p1_modal_dg_reconstruction *left_reconstruction)
{
  double x = C->x;
  double vx = C->vx;
  double q = P->q;
  double m = P->m;
  double f_0 = dg_state->dg_state_f_0;
  double f_1 = dg_state->dg_state_f_1;
  double f_2 = dg_state->dg_state_f_2;
  double f_3 = dg_state->dg_state_f_3;
  double Ex_0 = dg_state->dg_state_Ex_0;
  double Ex_1 = dg_state->dg_state_Ex_1;
  double Ex_2 = dg_state->dg_state_Ex_2;
  double Ex_3 = dg_state->dg_state_Ex_3;

  left_reconstruction->dg_reconstruction_f = ((f_0 - f_2) + (xi * (f_1 - f_3)));
  left_reconstruction->dg_reconstruction_Ex = ((Ex_0 - Ex_2) + (xi * (Ex_1 - Ex_3)));
}

static inline void
es_vlasov_1x1v_p1_modal_dg_x_right_reconstruction(const double xi, const double eta, const es_vlasov_1x1v_coordinates *C,
  const es_vlasov_1x1v_parameters *P, const es_vlasov_1x1v_p1_modal_dg_state *dg_state,
  es_vlasov_1x1v_p1_modal_dg_reconstruction *right_reconstruction)
{
  double x = C->x;
  double vx = C->vx;
  double q = P->q;
  double m = P->m;
  double f_0 = dg_state->dg_state_f_0;
  double f_1 = dg_state->dg_state_f_1;
  double f_2 = dg_state->dg_state_f_2;
  double f_3 = dg_state->dg_state_f_3;
  double Ex_0 = dg_state->dg_state_Ex_0;
  double Ex_1 = dg_state->dg_state_Ex_1;
  double Ex_2 = dg_state->dg_state_Ex_2;
  double Ex_3 = dg_state->dg_state_Ex_3;

  right_reconstruction->dg_reconstruction_f = ((f_0 + f_1) + (eta * (f_2 + f_3)));
  right_reconstruction->dg_reconstruction_Ex = ((Ex_0 + Ex_1) + (eta * (Ex_2 + Ex_3)));
}

static inline void
es_vlasov_1x1v_p1_modal_dg_vx_right_reconstruction(const double xi, const double eta, const es_vlasov_1x1v_coordinates *C,
  const es_vlasov_1x1v_parameters *P, const es_vlasov_1x1v_p1_modal_dg_state *dg_state,
  es_vlasov_1x1v_p1_modal_dg_reconstruction *right_reconstruction)
{
  double x = C->x;
  double vx = C->vx;
  double q = P->q;
  double m = P->m;
  double f_0 = dg_state->dg_state_f_0;
  double f_1 = dg_state->dg_state_f_1;
  double f_2 = dg_state->dg_state_f_2;
  double f_3 = dg_state->dg_state_f_3;
  double Ex_0 = dg_state->dg_state_Ex_0;
  double Ex_1 = dg_state->dg_state_Ex_1;
  double Ex_2 = dg_state->dg_state_Ex_2;
  double Ex_3 = dg_state->dg_state_Ex_3;

  right_reconstruction->dg_reconstruction_f = ((f_0 + f_2) + (xi * (f_1 + f_3)));
  right_reconstruction->dg_reconstruction_Ex = ((Ex_0 + Ex_2) + (xi * (Ex_1 + Ex_3)));
}

static inline es_vlasov_1x1v_p1_modal_dg_reconstruction_2D
create_left_reconstruction()
{
  es_vlasov_1x1v_p1_modal_dg_reconstruction_2D left_reconstruction;

  left_reconstruction.x_dg_reconstruction = es_vlasov_1x1v_p1_modal_dg_x_left_reconstruction;
  left_reconstruction.vx_dg_reconstruction = es_vlasov_1x1v_p1_modal_dg_vx_left_reconstruction;

  return left_reconstruction;
}

static inline es_vlasov_1x1v_p1_modal_dg_reconstruction_2D
create_right_reconstruction()
{
  es_vlasov_1x1v_p1_modal_dg_reconstruction_2D right_reconstruction;

  right_reconstruction.x_dg_reconstruction = es_vlasov_1x1v_p1_modal_dg_x_right_reconstruction;
  right_reconstruction.vx_dg_reconstruction = es_vlasov_1x1v_p1_modal_dg_vx_right_reconstruction;

  return right_reconstruction;
}

typedef struct {
  double dg_volume_integral_f_0;
  double dg_volume_integral_f_1;
  double dg_volume_integral_f_2;
  double dg_volume_integral_f_3;
  double dg_volume_integral_Ex_0;
  double dg_volume_integral_Ex_1;
  double dg_volume_integral_Ex_2;
  double dg_volume_integral_Ex_3;
} es_vlasov_1x1v_p1_modal_dg_volume_integral;

typedef struct {
  void (*x_volume_integral)(const es_vlasov_1x1v_coordinates *C, const es_vlasov_1x1v_parameters *P,
    const es_vlasov_1x1v_p1_modal_dg_state *dg_state, es_vlasov_1x1v_p1_modal_dg_volume_integral *volume_integral);
  void (*vx_volume_integral)(const es_vlasov_1x1v_coordinates *C, const es_vlasov_1x1v_parameters *P,
    const es_vlasov_1x1v_p1_modal_dg_state *dg_state, es_vlasov_1x1v_p1_modal_dg_volume_integral *volume_integral);
} es_vlasov_1x1v_p1_modal_dg_volume_integrals_2D;

static inline void
es_vlasov_1x1v_p1_modal_dg_x_volume_integral(const es_vlasov_1x1v_coordinates *C, const es_vlasov_1x1v_parameters *P,
  const es_vlasov_1x1v_p1_modal_dg_state *dg_state, es_vlasov_1x1v_p1_modal_dg_volume_integral *volume_integral)
{
  double x = C->x;
  double vx = C->vx;
  double q = P->q;
  double m = P->m;
  double f_0 = dg_state->dg_state_f_0;
  double f_1 = dg_state->dg_state_f_1;
  double f_2 = dg_state->dg_state_f_2;
  double f_3 = dg_state->dg_state_f_3;
  double Ex_0 = dg_state->dg_state_Ex_0;
  double Ex_1 = dg_state->dg_state_Ex_1;
  double Ex_2 = dg_state->dg_state_Ex_2;
  double Ex_3 = dg_state->dg_state_Ex_3;
  double expr1 = (1.0 / sqrt(3.0));
  double expr2 = (expr1 * f_1);
  double expr3 = (f_0 - expr2);
  double expr4 = (expr1 * f_2);
  double expr5 = (1.0 / 3.0);
  double expr6 = (expr5 * f_3);
  double expr7 = ((expr3 - expr4) + expr6);
  double expr8 = (((f_0 - expr4) + expr2) - expr6);
  double expr9 = ((vx * expr7) + (vx * expr8));
  double expr10 = ((expr3 + expr4) - expr6);
  double expr11 = (vx * expr10);
  double expr12 = (((f_0 + expr2) + expr4) + expr6);
  double expr13 = (vx * expr12);
  double expr14 = (0.0 + 0.0);
  double expr15 = ((expr14 + 0.0) + 0.0);
  double expr16 = (expr1 * (expr14 - expr14));
  double expr17 = (expr1 * Ex_1);
  double expr18 = (Ex_0 - expr17);
  double expr19 = (expr1 * Ex_2);
  double expr20 = (expr5 * Ex_3);
  double expr21 = ((((q * ((expr18 - expr19) + expr20)) * expr7) / m) + (((q * (((Ex_0 - expr19) + expr17) - expr20)) *
    expr8) / m));
  double expr22 = (((q * ((expr18 + expr19) - expr20)) * expr10) / m);
  double expr23 = (((q * (((Ex_0 + expr17) + expr19) + expr20)) * expr12) / m);

  volume_integral->dg_volume_integral_f_0 = 0.0;
  volume_integral->dg_volume_integral_f_1 = ((expr9 + expr11) + expr13);
  volume_integral->dg_volume_integral_f_2 = 0.0;
  volume_integral->dg_volume_integral_f_3 = (expr1 * ((expr11 + expr13) - expr9));

  volume_integral->dg_volume_integral_Ex_0 = 0.0;
  volume_integral->dg_volume_integral_Ex_1 = expr15;
  volume_integral->dg_volume_integral_Ex_2 = 0.0;
  volume_integral->dg_volume_integral_Ex_3 = expr16;
}

static inline void
es_vlasov_1x1v_p1_modal_dg_vx_volume_integral(const es_vlasov_1x1v_coordinates *C, const es_vlasov_1x1v_parameters *P,
  const es_vlasov_1x1v_p1_modal_dg_state *dg_state, es_vlasov_1x1v_p1_modal_dg_volume_integral *volume_integral)
{
  double x = C->x;
  double vx = C->vx;
  double q = P->q;
  double m = P->m;
  double f_0 = dg_state->dg_state_f_0;
  double f_1 = dg_state->dg_state_f_1;
  double f_2 = dg_state->dg_state_f_2;
  double f_3 = dg_state->dg_state_f_3;
  double Ex_0 = dg_state->dg_state_Ex_0;
  double Ex_1 = dg_state->dg_state_Ex_1;
  double Ex_2 = dg_state->dg_state_Ex_2;
  double Ex_3 = dg_state->dg_state_Ex_3;
  double expr1 = (1.0 / sqrt(3.0));
  double expr2 = (expr1 * f_1);
  double expr3 = (f_0 - expr2);
  double expr4 = (expr1 * f_2);
  double expr5 = (1.0 / 3.0);
  double expr6 = (expr5 * f_3);
  double expr7 = ((expr3 - expr4) + expr6);
  double expr8 = (((f_0 - expr4) + expr2) - expr6);
  double expr9 = ((vx * expr7) + (vx * expr8));
  double expr10 = ((expr3 + expr4) - expr6);
  double expr11 = (vx * expr10);
  double expr12 = (((f_0 + expr2) + expr4) + expr6);
  double expr13 = (vx * expr12);
  double expr14 = (0.0 + 0.0);
  double expr15 = ((expr14 + 0.0) + 0.0);
  double expr16 = (expr1 * (expr14 - expr14));
  double expr17 = (expr1 * Ex_1);
  double expr18 = (Ex_0 - expr17);
  double expr19 = (expr1 * Ex_2);
  double expr20 = (expr5 * Ex_3);
  double expr21 = ((((q * ((expr18 - expr19) + expr20)) * expr7) / m) + (((q * (((Ex_0 - expr19) + expr17) - expr20)) *
    expr8) / m));
  double expr22 = (((q * ((expr18 + expr19) - expr20)) * expr10) / m);
  double expr23 = (((q * (((Ex_0 + expr17) + expr19) + expr20)) * expr12) / m);

  volume_integral->dg_volume_integral_f_0 = 0.0;
  volume_integral->dg_volume_integral_f_1 = 0.0;
  volume_integral->dg_volume_integral_f_2 = ((expr21 + expr22) + expr23);
  volume_integral->dg_volume_integral_f_3 = (expr1 * ((expr22 + expr23) - expr21));

  volume_integral->dg_volume_integral_Ex_0 = 0.0;
  volume_integral->dg_volume_integral_Ex_1 = 0.0;
  volume_integral->dg_volume_integral_Ex_2 = expr15;
  volume_integral->dg_volume_integral_Ex_3 = expr16;
}

static inline es_vlasov_1x1v_p1_modal_dg_volume_integrals_2D
create_volume_integrals()
{
  es_vlasov_1x1v_p1_modal_dg_volume_integrals_2D volume_integrals;

  volume_integrals.x_volume_integral = es_vlasov_1x1v_p1_modal_dg_x_volume_integral;
  volume_integrals.vx_volume_integral = es_vlasov_1x1v_p1_modal_dg_vx_volume_integral;

  return volume_integrals;
}

static inline void
es_vlasov_1x1v_p1_modal_dg_evaluate_reference(const double xi, const double eta, const es_vlasov_1x1v_p1_modal_dg_state *dg_state,
    es_vlasov_1x1v_state *U_eval)
{
  es_vlasov_1x1v_p1_modal_dg_basis x_basis;
  es_vlasov_1x1v_p1_modal_dg_x_basis(xi, &x_basis);
  es_vlasov_1x1v_p1_modal_dg_basis vx_basis;
  es_vlasov_1x1v_p1_modal_dg_vx_basis(eta, &vx_basis);

  U_eval->f = 
    (dg_state->dg_state_f_0 * x_basis.dg_basis_0 * vx_basis.dg_basis_0) + 
    (dg_state->dg_state_f_1 * x_basis.dg_basis_0 * vx_basis.dg_basis_1) + 
    (dg_state->dg_state_f_2 * x_basis.dg_basis_1 * vx_basis.dg_basis_0) + 
    (dg_state->dg_state_f_3 * x_basis.dg_basis_1 * vx_basis.dg_basis_1);

  U_eval->Ex = 
    (dg_state->dg_state_Ex_0 * x_basis.dg_basis_0 * vx_basis.dg_basis_0) + 
    (dg_state->dg_state_Ex_1 * x_basis.dg_basis_0 * vx_basis.dg_basis_1) + 
    (dg_state->dg_state_Ex_2 * x_basis.dg_basis_1 * vx_basis.dg_basis_0) + 
    (dg_state->dg_state_Ex_3 * x_basis.dg_basis_1 * vx_basis.dg_basis_1);
}

static inline void
es_vlasov_1x1v_p1_modal_dg_evaluate(const es_vlasov_1x1v_coordinates *C_L, const es_vlasov_1x1v_coordinates *C,
  const es_vlasov_1x1v_coordinates *C_R, const es_vlasov_1x1v_p1_modal_dg_state *dg_state,
  es_vlasov_1x1v_state *U_eval)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;
  double vx_L = C_L->vx;
  double vx = C->vx; 
  double vx_R = C_R->vx;

  double xi = ((2.0 * x) - x_L - x_R) / (x_R - x_L);
  double eta = ((2.0 * vx) - vx_L - vx_R) / (vx_R - vx_L);

  es_vlasov_1x1v_p1_modal_dg_evaluate_reference(xi, eta, dg_state, U_eval);
}

typedef struct {
  double stage_f;
  double stage_Ex;
} es_vlasov_1x1v_ssp_rk3_stage;

typedef struct {
  es_vlasov_1x1v_ssp_rk3_stage stage1;
  es_vlasov_1x1v_ssp_rk3_stage stage2;
  es_vlasov_1x1v_ssp_rk3_stage stage3;
} es_vlasov_1x1v_ssp_rk3_stage_family;

typedef struct {
  void (*x_stage_family)(const es_vlasov_1x1v_coordinates *C0, const es_vlasov_1x1v_coordinates *C1,
    const es_vlasov_1x1v_coordinates *C2, const es_vlasov_1x1v_state *U0, const es_vlasov_1x1v_state *U1,
    const es_vlasov_1x1v_state *U2, const es_vlasov_1x1v_state *U0_RHS, const es_vlasov_1x1v_state *U1_RHS,
    const es_vlasov_1x1v_state *U2_RHS, const es_vlasov_1x1v_parameters *P, const double dt,
    es_vlasov_1x1v_ssp_rk3_stage_family *stage_family);
  void (*vx_stage_family)(const es_vlasov_1x1v_coordinates *C0, const es_vlasov_1x1v_coordinates *C1,
    const es_vlasov_1x1v_coordinates *C2, const es_vlasov_1x1v_state *U0, const es_vlasov_1x1v_state *U1,
    const es_vlasov_1x1v_state *U2, const es_vlasov_1x1v_state *U0_RHS, const es_vlasov_1x1v_state *U1_RHS,
    const es_vlasov_1x1v_state *U2_RHS, const es_vlasov_1x1v_parameters *P, const double dt,
    es_vlasov_1x1v_ssp_rk3_stage_family *stage_family);
  void (*source_stage_family)(const es_vlasov_1x1v_coordinates *C0, const es_vlasov_1x1v_coordinates *C1,
    const es_vlasov_1x1v_coordinates *C2, const es_vlasov_1x1v_state *U0, const es_vlasov_1x1v_state *U1,
    const es_vlasov_1x1v_state *U2, const es_vlasov_1x1v_state *U0_RHS, const es_vlasov_1x1v_state *U1_RHS,
    const es_vlasov_1x1v_state *U2_RHS, const es_vlasov_1x1v_parameters *P, const double dt,
    es_vlasov_1x1v_ssp_rk3_stage_family *stage_family);
} es_vlasov_1x1v_ssp_rk3_stages_2D;

static inline void
es_vlasov_1x1v_ssp_rk3_x_stage_family(const es_vlasov_1x1v_coordinates *C0, const es_vlasov_1x1v_coordinates *C1,
  const es_vlasov_1x1v_coordinates *C2, const es_vlasov_1x1v_state *U0, const es_vlasov_1x1v_state *U1,
  const es_vlasov_1x1v_state *U2, const es_vlasov_1x1v_state *U0_RHS, const es_vlasov_1x1v_state *U1_RHS,
  const es_vlasov_1x1v_state *U2_RHS, const es_vlasov_1x1v_parameters *P, const double dt,
  es_vlasov_1x1v_ssp_rk3_stage_family *stage_family)
{
  double x0 = C0->x;
  double x1 = C1->x;
  double x2 = C2->x;
  double vx0 = C0->vx;
  double vx1 = C1->vx;
  double vx2 = C2->vx;
  double f0 = U0->f;
  double f1 = U1->f;
  double f2 = U2->f;
  double Ex0 = U0->Ex;
  double Ex1 = U1->Ex;
  double Ex2 = U2->Ex;
  double f0_rhs = U0_RHS->f;
  double f1_rhs = U1_RHS->f;
  double f2_rhs = U2_RHS->f;
  double Ex0_rhs = U0_RHS->Ex;
  double Ex1_rhs = U1_RHS->Ex;
  double Ex2_rhs = U2_RHS->Ex;
  double q = P->q;
  double m = P->m;

  stage_family->stage1.stage_f = (f0 + (dt * f0_rhs));
  stage_family->stage1.stage_Ex = (Ex0 + (dt * Ex0_rhs));

  stage_family->stage2.stage_f = ((0.75 * f0) + (0.25 * (f1 + (dt * f1_rhs))));
  stage_family->stage2.stage_Ex = ((0.75 * Ex0) + (0.25 * (Ex1 + (dt * Ex1_rhs))));

  stage_family->stage3.stage_f = (((1.0 / 3.0) * f0) + ((2.0 / 3.0) * (f2 + (dt * f2_rhs))));
  stage_family->stage3.stage_Ex = (((1.0 / 3.0) * Ex0) + ((2.0 / 3.0) * (Ex2 + (dt * Ex2_rhs))));
}

static inline void
es_vlasov_1x1v_ssp_rk3_vx_stage_family(const es_vlasov_1x1v_coordinates *C0, const es_vlasov_1x1v_coordinates *C1,
  const es_vlasov_1x1v_coordinates *C2, const es_vlasov_1x1v_state *U0, const es_vlasov_1x1v_state *U1,
  const es_vlasov_1x1v_state *U2, const es_vlasov_1x1v_state *U0_RHS, const es_vlasov_1x1v_state *U1_RHS,
  const es_vlasov_1x1v_state *U2_RHS, const es_vlasov_1x1v_parameters *P, const double dt,
  es_vlasov_1x1v_ssp_rk3_stage_family *stage_family)
{
  double x0 = C0->x;
  double x1 = C1->x;
  double x2 = C2->x;
  double vx0 = C0->vx;
  double vx1 = C1->vx;
  double vx2 = C2->vx;
  double f0 = U0->f;
  double f1 = U1->f;
  double f2 = U2->f;
  double Ex0 = U0->Ex;
  double Ex1 = U1->Ex;
  double Ex2 = U2->Ex;
  double f0_rhs = U0_RHS->f;
  double f1_rhs = U1_RHS->f;
  double f2_rhs = U2_RHS->f;
  double Ex0_rhs = U0_RHS->Ex;
  double Ex1_rhs = U1_RHS->Ex;
  double Ex2_rhs = U2_RHS->Ex;
  double q = P->q;
  double m = P->m;

  stage_family->stage1.stage_f = (f0 + (dt * f0_rhs));
  stage_family->stage1.stage_Ex = (Ex0 + (dt * Ex0_rhs));

  stage_family->stage2.stage_f = ((0.75 * f0) + (0.25 * (f1 + (dt * f1_rhs))));
  stage_family->stage2.stage_Ex = ((0.75 * Ex0) + (0.25 * (Ex1 + (dt * Ex1_rhs))));

  stage_family->stage3.stage_f = (((1.0 / 3.0) * f0) + ((2.0 / 3.0) * (f2 + (dt * f2_rhs))));
  stage_family->stage3.stage_Ex = (((1.0 / 3.0) * Ex0) + ((2.0 / 3.0) * (Ex2 + (dt * Ex2_rhs))));
}

static inline void
es_vlasov_1x1v_ssp_rk3_source_stage_family(const es_vlasov_1x1v_coordinates *C0, const es_vlasov_1x1v_coordinates *C1,
  const es_vlasov_1x1v_coordinates *C2, const es_vlasov_1x1v_state *U0, const es_vlasov_1x1v_state *U1,
  const es_vlasov_1x1v_state *U2, const es_vlasov_1x1v_state *U0_RHS, const es_vlasov_1x1v_state *U1_RHS,
  const es_vlasov_1x1v_state *U2_RHS, const es_vlasov_1x1v_parameters *P, const double dt,
  es_vlasov_1x1v_ssp_rk3_stage_family *stage_family)
{
  double x0 = C0->x;
  double x1 = C1->x;
  double x2 = C2->x;
  double vx0 = C0->vx;
  double vx1 = C1->vx;
  double vx2 = C2->vx;
  double f0 = U0->f;
  double f1 = U1->f;
  double f2 = U2->f;
  double Ex0 = U0->Ex;
  double Ex1 = U1->Ex;
  double Ex2 = U2->Ex;
  double f0_rhs = U0_RHS->f;
  double f1_rhs = U1_RHS->f;
  double f2_rhs = U2_RHS->f;
  double Ex0_rhs = U0_RHS->Ex;
  double Ex1_rhs = U1_RHS->Ex;
  double Ex2_rhs = U2_RHS->Ex;
  double q = P->q;
  double m = P->m;

  stage_family->stage1.stage_f = (f0 + (dt * f0_rhs));
  stage_family->stage1.stage_Ex = (Ex0 + (dt * Ex0_rhs));

  stage_family->stage2.stage_f = ((0.75 * f0) + (0.25 * (f1 + (dt * f1_rhs))));
  stage_family->stage2.stage_Ex = ((0.75 * Ex0) + (0.25 * (Ex1 + (dt * Ex1_rhs))));

  stage_family->stage3.stage_f = (((1.0 / 3.0) * f0) + ((2.0 / 3.0) * (f2 + (dt * f2_rhs))));
  stage_family->stage3.stage_Ex = (((1.0 / 3.0) * Ex0) + ((2.0 / 3.0) * (Ex2 + (dt * Ex2_rhs))));
}

static inline es_vlasov_1x1v_ssp_rk3_stages_2D
create_stages()
{
  es_vlasov_1x1v_ssp_rk3_stages_2D stages;

  stages.x_stage_family = es_vlasov_1x1v_ssp_rk3_x_stage_family;
  stages.vx_stage_family = es_vlasov_1x1v_ssp_rk3_vx_stage_family;
  stages.source_stage_family = es_vlasov_1x1v_ssp_rk3_source_stage_family;
  
  return stages;
}

static inline bool
es_vlasov_1x1v_ssp_rk3_x_stages_consistent(const es_vlasov_1x1v_coordinates *C, const es_vlasov_1x1v_state *U,
  const es_vlasov_1x1v_state *U_RHS, const es_vlasov_1x1v_parameters *P)
{
  es_vlasov_1x1v_ssp_rk3_stage_family stage_family;
  es_vlasov_1x1v_ssp_rk3_x_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

  double f_stage1 = stage_family.stage1.stage_f;
  double f_stage2 = stage_family.stage2.stage_f;
  double f_stage3 = stage_family.stage3.stage_f;
  double Ex_stage1 = stage_family.stage1.stage_Ex;
  double Ex_stage2 = stage_family.stage2.stage_Ex;
  double Ex_stage3 = stage_family.stage3.stage_Ex;

  double f = U->f;
  double Ex = U->Ex;

  return ((fabs(f_stage1 - f) < 1.0e-8) && (fabs(f_stage2 - f) < 1.0e-8) && (fabs(f_stage3 - f) < 1.0e-8) &&
    (fabs(Ex_stage1 - Ex) < 1.0e-8) && (fabs(Ex_stage2 - Ex) < 1.0e-8) && (fabs(Ex_stage3 - Ex) < 1.0e-8));
}

static inline bool
es_vlasov_1x1v_ssp_rk3_vx_stages_consistent(const es_vlasov_1x1v_coordinates *C, const es_vlasov_1x1v_state *U,
  const es_vlasov_1x1v_state *U_RHS, const es_vlasov_1x1v_parameters *P)
{
  es_vlasov_1x1v_ssp_rk3_stage_family stage_family;
  es_vlasov_1x1v_ssp_rk3_vx_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

  double f_stage1 = stage_family.stage1.stage_f;
  double f_stage2 = stage_family.stage2.stage_f;
  double f_stage3 = stage_family.stage3.stage_f;
  double Ex_stage1 = stage_family.stage1.stage_Ex;
  double Ex_stage2 = stage_family.stage2.stage_Ex;
  double Ex_stage3 = stage_family.stage3.stage_Ex;

  double f = U->f;
  double Ex = U->Ex;

  return ((fabs(f_stage1 - f) < 1.0e-8) && (fabs(f_stage2 - f) < 1.0e-8) && (fabs(f_stage3 - f) < 1.0e-8) &&
    (fabs(Ex_stage1 - Ex) < 1.0e-8) && (fabs(Ex_stage2 - Ex) < 1.0e-8) && (fabs(Ex_stage3 - Ex) < 1.0e-8));
}

static inline bool
es_vlasov_1x1v_ssp_rk3_source_stages_consistent(const es_vlasov_1x1v_coordinates *C, const es_vlasov_1x1v_state *U,
  const es_vlasov_1x1v_state *U_RHS, const es_vlasov_1x1v_parameters *P)
{
  es_vlasov_1x1v_ssp_rk3_stage_family stage_family;
  es_vlasov_1x1v_ssp_rk3_source_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

  double f_stage1 = stage_family.stage1.stage_f;
  double f_stage2 = stage_family.stage2.stage_f;
  double f_stage3 = stage_family.stage3.stage_f;
  double Ex_stage1 = stage_family.stage1.stage_Ex;
  double Ex_stage2 = stage_family.stage2.stage_Ex;
  double Ex_stage3 = stage_family.stage3.stage_Ex;

  double f = U->f;
  double Ex = U->Ex;

  return ((fabs(f_stage1 - f) < 1.0e-8) && (fabs(f_stage2 - f) < 1.0e-8) && (fabs(f_stage3 - f) < 1.0e-8) &&
    (fabs(Ex_stage1 - Ex) < 1.0e-8) && (fabs(Ex_stage2 - Ex) < 1.0e-8) && (fabs(Ex_stage3 - Ex) < 1.0e-8));
}

int
main(int argc, char *argv[])
{
  // Insert simulation drivers here.
  
  return 0;
}
                    