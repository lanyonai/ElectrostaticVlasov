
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
  double dg_state_f_4;
  double dg_state_f_5;
  double dg_state_f_6;
  double dg_state_f_7;
  double dg_state_f_8;
  double dg_state_Ex_0;
  double dg_state_Ex_1;
  double dg_state_Ex_2;
  double dg_state_Ex_3;
  double dg_state_Ex_4;
  double dg_state_Ex_5;
  double dg_state_Ex_6;
  double dg_state_Ex_7;
  double dg_state_Ex_8;
} es_vlasov_1x1v_p2_modal_dg_state;

typedef struct {
  double dg_basis_0;
  double dg_basis_1;
  double dg_basis_2;
} es_vlasov_1x1v_p2_modal_dg_basis;

typedef struct {
  void (*x_basis)(const double xi, es_vlasov_1x1v_p2_modal_dg_basis *basis);
  void (*vx_basis)(const double eta, es_vlasov_1x1v_p2_modal_dg_basis *basis);
} es_vlasov_1x1v_p2_modal_dg_basis_2D;

static inline void
es_vlasov_1x1v_p2_modal_dg_x_basis(const double xi, es_vlasov_1x1v_p2_modal_dg_basis *basis)
{
  basis->dg_basis_0 = 1.0;
  basis->dg_basis_1 = xi;
  basis->dg_basis_2 = (0.5 * ((3.0 * xi * xi) - 1.0));
}

static inline void
es_vlasov_1x1v_p2_modal_dg_vx_basis(const double eta, es_vlasov_1x1v_p2_modal_dg_basis *basis)
{
  basis->dg_basis_0 = 1.0;
  basis->dg_basis_1 = eta;
  basis->dg_basis_2 = (0.5 * ((3.0 * eta * eta) - 1.0));
}

static inline es_vlasov_1x1v_p2_modal_dg_basis_2D
create_basis()
{
  es_vlasov_1x1v_p2_modal_dg_basis_2D basis;

  basis.x_basis = es_vlasov_1x1v_p2_modal_dg_x_basis;
  basis.vx_basis = es_vlasov_1x1v_p2_modal_dg_vx_basis;

  return basis;
}

typedef struct {
  double dg_reconstruction_f;
  double dg_reconstruction_Ex;
} es_vlasov_1x1v_p2_modal_dg_reconstruction;

typedef struct {
  void (*x_dg_reconstruction)(const double xi, const double eta, const es_vlasov_1x1v_coordinates *C, const es_vlasov_1x1v_parameters *P,
    const es_vlasov_1x1v_p2_modal_dg_state *dg_state, es_vlasov_1x1v_p2_modal_dg_reconstruction *dg_reconstruction);
  void (*vx_dg_reconstruction)(const double xi, const double eta, const es_vlasov_1x1v_coordinates *C, const es_vlasov_1x1v_parameters *P,
    const es_vlasov_1x1v_p2_modal_dg_state *dg_state, es_vlasov_1x1v_p2_modal_dg_reconstruction *dg_reconstruction);
} es_vlasov_1x1v_p2_modal_dg_reconstruction_2D;

static inline void
es_vlasov_1x1v_p2_modal_dg_x_left_reconstruction(const double xi, const double eta, const es_vlasov_1x1v_coordinates *C,
  const es_vlasov_1x1v_parameters *P, const es_vlasov_1x1v_p2_modal_dg_state *dg_state,
  es_vlasov_1x1v_p2_modal_dg_reconstruction *left_reconstruction)
{
  double x = C->x;
  double vx = C->vx;
  double q = P->q;
  double m = P->m;
  double f_0 = dg_state->dg_state_f_0;
  double f_1 = dg_state->dg_state_f_1;
  double f_2 = dg_state->dg_state_f_2;
  double f_3 = dg_state->dg_state_f_3;
  double f_4 = dg_state->dg_state_f_4;
  double f_5 = dg_state->dg_state_f_5;
  double f_6 = dg_state->dg_state_f_6;
  double f_7 = dg_state->dg_state_f_7;
  double f_8 = dg_state->dg_state_f_8;
  double Ex_0 = dg_state->dg_state_Ex_0;
  double Ex_1 = dg_state->dg_state_Ex_1;
  double Ex_2 = dg_state->dg_state_Ex_2;
  double Ex_3 = dg_state->dg_state_Ex_3;
  double Ex_4 = dg_state->dg_state_Ex_4;
  double Ex_5 = dg_state->dg_state_Ex_5;
  double Ex_6 = dg_state->dg_state_Ex_6;
  double Ex_7 = dg_state->dg_state_Ex_7;
  double Ex_8 = dg_state->dg_state_Ex_8;

  left_reconstruction->dg_reconstruction_f = (((f_0 - f_1) + f_2) + (eta * ((f_3 - f_4) + f_5)) + ((0.5 * ((3.0 * eta *
    eta) - 1.0)) * ((f_6 - f_7) + f_8)));
  left_reconstruction->dg_reconstruction_Ex = (((Ex_0 - Ex_1) + Ex_2) + (eta * ((Ex_3 - Ex_4) + Ex_5)) + ((0.5 * ((3.0 *
    eta * eta) - 1.0)) * ((Ex_6 - Ex_7) + Ex_8)));
}

static inline void
es_vlasov_1x1v_p2_modal_dg_vx_left_reconstruction(const double xi, const double eta, const es_vlasov_1x1v_coordinates *C,
  const es_vlasov_1x1v_parameters *P, const es_vlasov_1x1v_p2_modal_dg_state *dg_state,
  es_vlasov_1x1v_p2_modal_dg_reconstruction *left_reconstruction)
{
  double x = C->x;
  double vx = C->vx;
  double q = P->q;
  double m = P->m;
  double f_0 = dg_state->dg_state_f_0;
  double f_1 = dg_state->dg_state_f_1;
  double f_2 = dg_state->dg_state_f_2;
  double f_3 = dg_state->dg_state_f_3;
  double f_4 = dg_state->dg_state_f_4;
  double f_5 = dg_state->dg_state_f_5;
  double f_6 = dg_state->dg_state_f_6;
  double f_7 = dg_state->dg_state_f_7;
  double f_8 = dg_state->dg_state_f_8;
  double Ex_0 = dg_state->dg_state_Ex_0;
  double Ex_1 = dg_state->dg_state_Ex_1;
  double Ex_2 = dg_state->dg_state_Ex_2;
  double Ex_3 = dg_state->dg_state_Ex_3;
  double Ex_4 = dg_state->dg_state_Ex_4;
  double Ex_5 = dg_state->dg_state_Ex_5;
  double Ex_6 = dg_state->dg_state_Ex_6;
  double Ex_7 = dg_state->dg_state_Ex_7;
  double Ex_8 = dg_state->dg_state_Ex_8;

  left_reconstruction->dg_reconstruction_f = (((f_0 - f_3) + f_6) + (xi * ((f_1 - f_4) + f_7)) + ((0.5 * ((3.0 * xi *
    xi) - 1.0)) * ((f_2 - f_5) + f_8)));
  left_reconstruction->dg_reconstruction_Ex = (((Ex_0 - Ex_3) + Ex_6) + (xi * ((Ex_1 - Ex_4) + Ex_7)) + ((0.5 * ((3.0 *
    xi * xi) - 1.0)) * ((Ex_2 - Ex_5) + Ex_8)));
}

static inline void
es_vlasov_1x1v_p2_modal_dg_x_right_reconstruction(const double xi, const double eta, const es_vlasov_1x1v_coordinates *C,
  const es_vlasov_1x1v_parameters *P, const es_vlasov_1x1v_p2_modal_dg_state *dg_state,
  es_vlasov_1x1v_p2_modal_dg_reconstruction *right_reconstruction)
{
  double x = C->x;
  double vx = C->vx;
  double q = P->q;
  double m = P->m;
  double f_0 = dg_state->dg_state_f_0;
  double f_1 = dg_state->dg_state_f_1;
  double f_2 = dg_state->dg_state_f_2;
  double f_3 = dg_state->dg_state_f_3;
  double f_4 = dg_state->dg_state_f_4;
  double f_5 = dg_state->dg_state_f_5;
  double f_6 = dg_state->dg_state_f_6;
  double f_7 = dg_state->dg_state_f_7;
  double f_8 = dg_state->dg_state_f_8;
  double Ex_0 = dg_state->dg_state_Ex_0;
  double Ex_1 = dg_state->dg_state_Ex_1;
  double Ex_2 = dg_state->dg_state_Ex_2;
  double Ex_3 = dg_state->dg_state_Ex_3;
  double Ex_4 = dg_state->dg_state_Ex_4;
  double Ex_5 = dg_state->dg_state_Ex_5;
  double Ex_6 = dg_state->dg_state_Ex_6;
  double Ex_7 = dg_state->dg_state_Ex_7;
  double Ex_8 = dg_state->dg_state_Ex_8;

  right_reconstruction->dg_reconstruction_f = (((f_0 + f_1) + f_2) + (eta * ((f_3 + f_4) + f_5)) + ((0.5 * ((3.0 * eta *
    eta) - 1.0)) * ((f_6 + f_7) + f_8)));
  right_reconstruction->dg_reconstruction_Ex = (((Ex_0 + Ex_1) + Ex_2) + (eta * ((Ex_3 + Ex_4) + Ex_5)) + ((0.5 * ((3.0
    * eta * eta) - 1.0)) * ((Ex_6 + Ex_7) + Ex_8)));
}

static inline void
es_vlasov_1x1v_p2_modal_dg_vx_right_reconstruction(const double xi, const double eta, const es_vlasov_1x1v_coordinates *C,
  const es_vlasov_1x1v_parameters *P, const es_vlasov_1x1v_p2_modal_dg_state *dg_state,
  es_vlasov_1x1v_p2_modal_dg_reconstruction *right_reconstruction)
{
  double x = C->x;
  double vx = C->vx;
  double q = P->q;
  double m = P->m;
  double f_0 = dg_state->dg_state_f_0;
  double f_1 = dg_state->dg_state_f_1;
  double f_2 = dg_state->dg_state_f_2;
  double f_3 = dg_state->dg_state_f_3;
  double f_4 = dg_state->dg_state_f_4;
  double f_5 = dg_state->dg_state_f_5;
  double f_6 = dg_state->dg_state_f_6;
  double f_7 = dg_state->dg_state_f_7;
  double f_8 = dg_state->dg_state_f_8;
  double Ex_0 = dg_state->dg_state_Ex_0;
  double Ex_1 = dg_state->dg_state_Ex_1;
  double Ex_2 = dg_state->dg_state_Ex_2;
  double Ex_3 = dg_state->dg_state_Ex_3;
  double Ex_4 = dg_state->dg_state_Ex_4;
  double Ex_5 = dg_state->dg_state_Ex_5;
  double Ex_6 = dg_state->dg_state_Ex_6;
  double Ex_7 = dg_state->dg_state_Ex_7;
  double Ex_8 = dg_state->dg_state_Ex_8;

  right_reconstruction->dg_reconstruction_f = (((f_0 + f_3) + f_6) + (xi * ((f_1 + f_4) + f_7)) + ((0.5 * ((3.0 * xi *
    xi) - 1.0)) * ((f_2 + f_5) + f_8)));
  right_reconstruction->dg_reconstruction_Ex = (((Ex_0 + Ex_3) + Ex_6) + (xi * ((Ex_1 + Ex_4) + Ex_7)) + ((0.5 * ((3.0 *
    xi * xi) - 1.0)) * ((Ex_2 + Ex_5) + Ex_8)));
}

static inline es_vlasov_1x1v_p2_modal_dg_reconstruction_2D
create_left_reconstruction()
{
  es_vlasov_1x1v_p2_modal_dg_reconstruction_2D left_reconstruction;

  left_reconstruction.x_dg_reconstruction = es_vlasov_1x1v_p2_modal_dg_x_left_reconstruction;
  left_reconstruction.vx_dg_reconstruction = es_vlasov_1x1v_p2_modal_dg_vx_left_reconstruction;

  return left_reconstruction;
}

static inline es_vlasov_1x1v_p2_modal_dg_reconstruction_2D
create_right_reconstruction()
{
  es_vlasov_1x1v_p2_modal_dg_reconstruction_2D right_reconstruction;

  right_reconstruction.x_dg_reconstruction = es_vlasov_1x1v_p2_modal_dg_x_right_reconstruction;
  right_reconstruction.vx_dg_reconstruction = es_vlasov_1x1v_p2_modal_dg_vx_right_reconstruction;

  return right_reconstruction;
}

typedef struct {
  double dg_volume_integral_f_0;
  double dg_volume_integral_f_1;
  double dg_volume_integral_f_2;
  double dg_volume_integral_f_3;
  double dg_volume_integral_f_4;
  double dg_volume_integral_f_5;
  double dg_volume_integral_f_6;
  double dg_volume_integral_f_7;
  double dg_volume_integral_f_8;
  double dg_volume_integral_Ex_0;
  double dg_volume_integral_Ex_1;
  double dg_volume_integral_Ex_2;
  double dg_volume_integral_Ex_3;
  double dg_volume_integral_Ex_4;
  double dg_volume_integral_Ex_5;
  double dg_volume_integral_Ex_6;
  double dg_volume_integral_Ex_7;
  double dg_volume_integral_Ex_8;
} es_vlasov_1x1v_p2_modal_dg_volume_integral;

typedef struct {
  void (*x_volume_integral)(const es_vlasov_1x1v_coordinates *C, const es_vlasov_1x1v_parameters *P,
    const es_vlasov_1x1v_p2_modal_dg_state *dg_state, es_vlasov_1x1v_p2_modal_dg_volume_integral *volume_integral);
  void (*vx_volume_integral)(const es_vlasov_1x1v_coordinates *C, const es_vlasov_1x1v_parameters *P,
    const es_vlasov_1x1v_p2_modal_dg_state *dg_state, es_vlasov_1x1v_p2_modal_dg_volume_integral *volume_integral);
} es_vlasov_1x1v_p2_modal_dg_volume_integrals_2D;

static inline void
es_vlasov_1x1v_p2_modal_dg_x_volume_integral(const es_vlasov_1x1v_coordinates *C, const es_vlasov_1x1v_parameters *P,
  const es_vlasov_1x1v_p2_modal_dg_state *dg_state, es_vlasov_1x1v_p2_modal_dg_volume_integral *volume_integral)
{
  double x = C->x;
  double vx = C->vx;
  double q = P->q;
  double m = P->m;
  double f_0 = dg_state->dg_state_f_0;
  double f_1 = dg_state->dg_state_f_1;
  double f_2 = dg_state->dg_state_f_2;
  double f_3 = dg_state->dg_state_f_3;
  double f_4 = dg_state->dg_state_f_4;
  double f_5 = dg_state->dg_state_f_5;
  double f_6 = dg_state->dg_state_f_6;
  double f_7 = dg_state->dg_state_f_7;
  double f_8 = dg_state->dg_state_f_8;
  double Ex_0 = dg_state->dg_state_Ex_0;
  double Ex_1 = dg_state->dg_state_Ex_1;
  double Ex_2 = dg_state->dg_state_Ex_2;
  double Ex_3 = dg_state->dg_state_Ex_3;
  double Ex_4 = dg_state->dg_state_Ex_4;
  double Ex_5 = dg_state->dg_state_Ex_5;
  double Ex_6 = dg_state->dg_state_Ex_6;
  double Ex_7 = dg_state->dg_state_Ex_7;
  double Ex_8 = dg_state->dg_state_Ex_8;
  double expr1 = (5.0 / 9.0);
  double expr2 = sqrt((3.0 / 5.0));
  double expr3 = (expr2 * f_1);
  double expr4 = (0.4 * f_2);
  double expr5 = ((f_0 - expr3) + expr4);
  double expr6 = -(expr2);
  double expr7 = (expr2 * f_4);
  double expr8 = (0.4 * f_5);
  double expr9 = ((f_3 - expr7) + expr8);
  double expr10 = (expr2 * f_7);
  double expr11 = (0.4 * f_8);
  double expr12 = ((f_6 - expr10) + expr11);
  double expr13 = (0.4 * expr12);
  double expr14 = (expr5 + (expr6 * expr9) + expr13);
  double expr15 = (vx * expr14);
  double expr16 = (8.0 / 9.0);
  double expr17 = (f_0 - (0.5 * f_2));
  double expr18 = (f_3 - (0.5 * f_5));
  double expr19 = (f_6 - (0.5 * f_8));
  double expr20 = (0.4 * expr19);
  double expr21 = (expr17 + (expr6 * expr18) + expr20);
  double expr22 = ((f_0 + expr3) + expr4);
  double expr23 = ((f_3 + expr7) + expr8);
  double expr24 = ((f_6 + expr10) + expr11);
  double expr25 = (0.4 * expr24);
  double expr26 = (expr22 + (expr6 * expr23) + expr25);
  double expr27 = (vx * expr26);
  double expr28 = (((expr1 * expr15) + (expr16 * (vx * expr21))) + (expr1 * expr27));
  double expr29 = (expr5 - (0.5 * expr12));
  double expr30 = (vx * expr29);
  double expr31 = (expr17 - (0.5 * expr19));
  double expr32 = (expr22 - (0.5 * expr24));
  double expr33 = (vx * expr32);
  double expr34 = (((expr1 * expr30) + (expr16 * (vx * expr31))) + (expr1 * expr33));
  double expr35 = (expr5 + (expr2 * expr9) + expr13);
  double expr36 = (vx * expr35);
  double expr37 = (expr17 + (expr2 * expr18) + expr20);
  double expr38 = (expr22 + (expr2 * expr23) + expr25);
  double expr39 = (vx * expr38);
  double expr40 = (((expr1 * expr36) + (expr16 * (vx * expr37))) + (expr1 * expr39));
  double expr41 = (expr1 * 0.0);
  double expr42 = ((expr41 + (expr16 * 0.0)) + expr41);
  double expr43 = (expr1 * expr42);
  double expr44 = ((expr43 + (expr16 * expr42)) + expr43);
  double expr45 = ((5.0 / 3.0) * expr2);
  double expr46 = (expr45 * (expr27 - expr15));
  double expr47 = (expr45 * (expr33 - expr30));
  double expr48 = (expr45 * (expr39 - expr36));
  double expr49 = (expr45 * (0.0 - 0.0));
  double expr50 = (expr1 * expr49);
  double expr51 = ((expr50 + (expr16 * expr49)) + expr50);
  double expr52 = (expr1 * expr2);
  double expr53 = (expr52 * (expr42 - expr42));
  double expr54 = (expr52 * (expr49 - expr49));
  double expr55 = (expr1 * (0.4 * expr42));
  double expr56 = ((expr55 + -((expr16 * (0.5 * expr42)))) + expr55);
  double expr57 = (expr1 * (0.4 * expr49));
  double expr58 = ((expr57 + -((expr16 * (0.5 * expr49)))) + expr57);
  double expr59 = (expr2 * Ex_1);
  double expr60 = (0.4 * Ex_2);
  double expr61 = ((Ex_0 - expr59) + expr60);
  double expr62 = (expr2 * Ex_4);
  double expr63 = (0.4 * Ex_5);
  double expr64 = ((Ex_3 - expr62) + expr63);
  double expr65 = (expr2 * Ex_7);
  double expr66 = (0.4 * Ex_8);
  double expr67 = ((Ex_6 - expr65) + expr66);
  double expr68 = (0.4 * expr67);
  double expr69 = (((q * (expr61 + (expr6 * expr64) + expr68)) * expr14) / m);
  double expr70 = (((q * (expr61 + (expr2 * expr64) + expr68)) * expr35) / m);
  double expr71 = (((expr1 * expr69) + (expr16 * (((q * (expr61 - (0.5 * expr67))) * expr29) / m))) + (expr1 * expr70));
  double expr72 = (Ex_0 - (0.5 * Ex_2));
  double expr73 = (Ex_3 - (0.5 * Ex_5));
  double expr74 = (Ex_6 - (0.5 * Ex_8));
  double expr75 = (0.4 * expr74);
  double expr76 = (((q * (expr72 + (expr6 * expr73) + expr75)) * expr21) / m);
  double expr77 = (((q * (expr72 + (expr2 * expr73) + expr75)) * expr37) / m);
  double expr78 = (((expr1 * expr76) + (expr16 * (((q * (expr72 - (0.5 * expr74))) * expr31) / m))) + (expr1 * expr77));
  double expr79 = ((Ex_0 + expr59) + expr60);
  double expr80 = ((Ex_3 + expr62) + expr63);
  double expr81 = ((Ex_6 + expr65) + expr66);
  double expr82 = (0.4 * expr81);
  double expr83 = (((q * (expr79 + (expr6 * expr80) + expr82)) * expr26) / m);
  double expr84 = (((q * (expr79 + (expr2 * expr80) + expr82)) * expr38) / m);
  double expr85 = (((expr1 * expr83) + (expr16 * (((q * (expr79 - (0.5 * expr81))) * expr32) / m))) + (expr1 * expr84));
  double expr86 = (expr45 * (expr70 - expr69));
  double expr87 = (expr45 * (expr77 - expr76));
  double expr88 = (expr45 * (expr84 - expr83));

  volume_integral->dg_volume_integral_f_0 = 0.0;
  volume_integral->dg_volume_integral_f_1 = (((expr1 * expr28) + (expr16 * expr34)) + (expr1 * expr40));
  volume_integral->dg_volume_integral_f_2 = (((expr1 * expr46) + (expr16 * expr47)) + (expr1 * expr48));
  volume_integral->dg_volume_integral_f_3 = 0.0;
  volume_integral->dg_volume_integral_f_4 = (expr52 * (expr40 - expr28));
  volume_integral->dg_volume_integral_f_5 = (expr52 * (expr48 - expr46));
  volume_integral->dg_volume_integral_f_6 = 0.0;
  volume_integral->dg_volume_integral_f_7 = (((expr1 * (0.4 * expr28)) + -((expr16 * (0.5 * expr34)))) + (expr1 * (0.4 *
    expr40)));
  volume_integral->dg_volume_integral_f_8 = (((expr1 * (0.4 * expr46)) + -((expr16 * (0.5 * expr47)))) + (expr1 * (0.4 *
    expr48)));

  volume_integral->dg_volume_integral_Ex_0 = 0.0;
  volume_integral->dg_volume_integral_Ex_1 = expr44;
  volume_integral->dg_volume_integral_Ex_2 = expr51;
  volume_integral->dg_volume_integral_Ex_3 = 0.0;
  volume_integral->dg_volume_integral_Ex_4 = expr53;
  volume_integral->dg_volume_integral_Ex_5 = expr54;
  volume_integral->dg_volume_integral_Ex_6 = 0.0;
  volume_integral->dg_volume_integral_Ex_7 = expr56;
  volume_integral->dg_volume_integral_Ex_8 = expr58;
}

static inline void
es_vlasov_1x1v_p2_modal_dg_vx_volume_integral(const es_vlasov_1x1v_coordinates *C, const es_vlasov_1x1v_parameters *P,
  const es_vlasov_1x1v_p2_modal_dg_state *dg_state, es_vlasov_1x1v_p2_modal_dg_volume_integral *volume_integral)
{
  double x = C->x;
  double vx = C->vx;
  double q = P->q;
  double m = P->m;
  double f_0 = dg_state->dg_state_f_0;
  double f_1 = dg_state->dg_state_f_1;
  double f_2 = dg_state->dg_state_f_2;
  double f_3 = dg_state->dg_state_f_3;
  double f_4 = dg_state->dg_state_f_4;
  double f_5 = dg_state->dg_state_f_5;
  double f_6 = dg_state->dg_state_f_6;
  double f_7 = dg_state->dg_state_f_7;
  double f_8 = dg_state->dg_state_f_8;
  double Ex_0 = dg_state->dg_state_Ex_0;
  double Ex_1 = dg_state->dg_state_Ex_1;
  double Ex_2 = dg_state->dg_state_Ex_2;
  double Ex_3 = dg_state->dg_state_Ex_3;
  double Ex_4 = dg_state->dg_state_Ex_4;
  double Ex_5 = dg_state->dg_state_Ex_5;
  double Ex_6 = dg_state->dg_state_Ex_6;
  double Ex_7 = dg_state->dg_state_Ex_7;
  double Ex_8 = dg_state->dg_state_Ex_8;
  double expr1 = (5.0 / 9.0);
  double expr2 = sqrt((3.0 / 5.0));
  double expr3 = (expr2 * f_1);
  double expr4 = (0.4 * f_2);
  double expr5 = ((f_0 - expr3) + expr4);
  double expr6 = -(expr2);
  double expr7 = (expr2 * f_4);
  double expr8 = (0.4 * f_5);
  double expr9 = ((f_3 - expr7) + expr8);
  double expr10 = (expr2 * f_7);
  double expr11 = (0.4 * f_8);
  double expr12 = ((f_6 - expr10) + expr11);
  double expr13 = (0.4 * expr12);
  double expr14 = (expr5 + (expr6 * expr9) + expr13);
  double expr15 = (vx * expr14);
  double expr16 = (8.0 / 9.0);
  double expr17 = (f_0 - (0.5 * f_2));
  double expr18 = (f_3 - (0.5 * f_5));
  double expr19 = (f_6 - (0.5 * f_8));
  double expr20 = (0.4 * expr19);
  double expr21 = (expr17 + (expr6 * expr18) + expr20);
  double expr22 = ((f_0 + expr3) + expr4);
  double expr23 = ((f_3 + expr7) + expr8);
  double expr24 = ((f_6 + expr10) + expr11);
  double expr25 = (0.4 * expr24);
  double expr26 = (expr22 + (expr6 * expr23) + expr25);
  double expr27 = (vx * expr26);
  double expr28 = (((expr1 * expr15) + (expr16 * (vx * expr21))) + (expr1 * expr27));
  double expr29 = (expr5 - (0.5 * expr12));
  double expr30 = (vx * expr29);
  double expr31 = (expr17 - (0.5 * expr19));
  double expr32 = (expr22 - (0.5 * expr24));
  double expr33 = (vx * expr32);
  double expr34 = (((expr1 * expr30) + (expr16 * (vx * expr31))) + (expr1 * expr33));
  double expr35 = (expr5 + (expr2 * expr9) + expr13);
  double expr36 = (vx * expr35);
  double expr37 = (expr17 + (expr2 * expr18) + expr20);
  double expr38 = (expr22 + (expr2 * expr23) + expr25);
  double expr39 = (vx * expr38);
  double expr40 = (((expr1 * expr36) + (expr16 * (vx * expr37))) + (expr1 * expr39));
  double expr41 = (expr1 * 0.0);
  double expr42 = ((expr41 + (expr16 * 0.0)) + expr41);
  double expr43 = (expr1 * expr42);
  double expr44 = ((expr43 + (expr16 * expr42)) + expr43);
  double expr45 = ((5.0 / 3.0) * expr2);
  double expr46 = (expr45 * (expr27 - expr15));
  double expr47 = (expr45 * (expr33 - expr30));
  double expr48 = (expr45 * (expr39 - expr36));
  double expr49 = (expr45 * (0.0 - 0.0));
  double expr50 = (expr1 * expr49);
  double expr51 = ((expr50 + (expr16 * expr49)) + expr50);
  double expr52 = (expr1 * expr2);
  double expr53 = (expr52 * (expr42 - expr42));
  double expr54 = (expr52 * (expr49 - expr49));
  double expr55 = (expr1 * (0.4 * expr42));
  double expr56 = ((expr55 + -((expr16 * (0.5 * expr42)))) + expr55);
  double expr57 = (expr1 * (0.4 * expr49));
  double expr58 = ((expr57 + -((expr16 * (0.5 * expr49)))) + expr57);
  double expr59 = (expr2 * Ex_1);
  double expr60 = (0.4 * Ex_2);
  double expr61 = ((Ex_0 - expr59) + expr60);
  double expr62 = (expr2 * Ex_4);
  double expr63 = (0.4 * Ex_5);
  double expr64 = ((Ex_3 - expr62) + expr63);
  double expr65 = (expr2 * Ex_7);
  double expr66 = (0.4 * Ex_8);
  double expr67 = ((Ex_6 - expr65) + expr66);
  double expr68 = (0.4 * expr67);
  double expr69 = (((q * (expr61 + (expr6 * expr64) + expr68)) * expr14) / m);
  double expr70 = (((q * (expr61 + (expr2 * expr64) + expr68)) * expr35) / m);
  double expr71 = (((expr1 * expr69) + (expr16 * (((q * (expr61 - (0.5 * expr67))) * expr29) / m))) + (expr1 * expr70));
  double expr72 = (Ex_0 - (0.5 * Ex_2));
  double expr73 = (Ex_3 - (0.5 * Ex_5));
  double expr74 = (Ex_6 - (0.5 * Ex_8));
  double expr75 = (0.4 * expr74);
  double expr76 = (((q * (expr72 + (expr6 * expr73) + expr75)) * expr21) / m);
  double expr77 = (((q * (expr72 + (expr2 * expr73) + expr75)) * expr37) / m);
  double expr78 = (((expr1 * expr76) + (expr16 * (((q * (expr72 - (0.5 * expr74))) * expr31) / m))) + (expr1 * expr77));
  double expr79 = ((Ex_0 + expr59) + expr60);
  double expr80 = ((Ex_3 + expr62) + expr63);
  double expr81 = ((Ex_6 + expr65) + expr66);
  double expr82 = (0.4 * expr81);
  double expr83 = (((q * (expr79 + (expr6 * expr80) + expr82)) * expr26) / m);
  double expr84 = (((q * (expr79 + (expr2 * expr80) + expr82)) * expr38) / m);
  double expr85 = (((expr1 * expr83) + (expr16 * (((q * (expr79 - (0.5 * expr81))) * expr32) / m))) + (expr1 * expr84));
  double expr86 = (expr45 * (expr70 - expr69));
  double expr87 = (expr45 * (expr77 - expr76));
  double expr88 = (expr45 * (expr84 - expr83));

  volume_integral->dg_volume_integral_f_0 = 0.0;
  volume_integral->dg_volume_integral_f_1 = 0.0;
  volume_integral->dg_volume_integral_f_2 = 0.0;
  volume_integral->dg_volume_integral_f_3 = (((expr1 * expr71) + (expr16 * expr78)) + (expr1 * expr85));
  volume_integral->dg_volume_integral_f_4 = (expr52 * (expr85 - expr71));
  volume_integral->dg_volume_integral_f_5 = (((expr1 * (0.4 * expr71)) + -((expr16 * (0.5 * expr78)))) + (expr1 * (0.4 *
    expr85)));
  volume_integral->dg_volume_integral_f_6 = (((expr1 * expr86) + (expr16 * expr87)) + (expr1 * expr88));
  volume_integral->dg_volume_integral_f_7 = (expr52 * (expr88 - expr86));
  volume_integral->dg_volume_integral_f_8 = (((expr1 * (0.4 * expr86)) + -((expr16 * (0.5 * expr87)))) + (expr1 * (0.4 *
    expr88)));

  volume_integral->dg_volume_integral_Ex_0 = 0.0;
  volume_integral->dg_volume_integral_Ex_1 = 0.0;
  volume_integral->dg_volume_integral_Ex_2 = 0.0;
  volume_integral->dg_volume_integral_Ex_3 = expr44;
  volume_integral->dg_volume_integral_Ex_4 = expr53;
  volume_integral->dg_volume_integral_Ex_5 = expr56;
  volume_integral->dg_volume_integral_Ex_6 = expr51;
  volume_integral->dg_volume_integral_Ex_7 = expr54;
  volume_integral->dg_volume_integral_Ex_8 = expr58;
}

static inline es_vlasov_1x1v_p2_modal_dg_volume_integrals_2D
create_volume_integrals()
{
  es_vlasov_1x1v_p2_modal_dg_volume_integrals_2D volume_integrals;

  volume_integrals.x_volume_integral = es_vlasov_1x1v_p2_modal_dg_x_volume_integral;
  volume_integrals.vx_volume_integral = es_vlasov_1x1v_p2_modal_dg_vx_volume_integral;

  return volume_integrals;
}

static inline void
es_vlasov_1x1v_p2_modal_dg_evaluate_reference(const double xi, const double eta, const es_vlasov_1x1v_p2_modal_dg_state *dg_state,
    es_vlasov_1x1v_state *U_eval)
{
  es_vlasov_1x1v_p2_modal_dg_basis x_basis;
  es_vlasov_1x1v_p2_modal_dg_x_basis(xi, &x_basis);
  es_vlasov_1x1v_p2_modal_dg_basis vx_basis;
  es_vlasov_1x1v_p2_modal_dg_vx_basis(eta, &vx_basis);

  U_eval->f = 
    (dg_state->dg_state_f_0 * x_basis.dg_basis_0 * vx_basis.dg_basis_0) + 
    (dg_state->dg_state_f_1 * x_basis.dg_basis_0 * vx_basis.dg_basis_1) + 
    (dg_state->dg_state_f_2 * x_basis.dg_basis_0 * vx_basis.dg_basis_2) + 
    (dg_state->dg_state_f_3 * x_basis.dg_basis_1 * vx_basis.dg_basis_0) + 
    (dg_state->dg_state_f_4 * x_basis.dg_basis_1 * vx_basis.dg_basis_1) + 
    (dg_state->dg_state_f_5 * x_basis.dg_basis_1 * vx_basis.dg_basis_2) + 
    (dg_state->dg_state_f_6 * x_basis.dg_basis_2 * vx_basis.dg_basis_0) + 
    (dg_state->dg_state_f_7 * x_basis.dg_basis_2 * vx_basis.dg_basis_1) + 
    (dg_state->dg_state_f_8 * x_basis.dg_basis_2 * vx_basis.dg_basis_2);

  U_eval->Ex = 
    (dg_state->dg_state_Ex_0 * x_basis.dg_basis_0 * vx_basis.dg_basis_0) + 
    (dg_state->dg_state_Ex_1 * x_basis.dg_basis_0 * vx_basis.dg_basis_1) + 
    (dg_state->dg_state_Ex_2 * x_basis.dg_basis_0 * vx_basis.dg_basis_2) + 
    (dg_state->dg_state_Ex_3 * x_basis.dg_basis_1 * vx_basis.dg_basis_0) + 
    (dg_state->dg_state_Ex_4 * x_basis.dg_basis_1 * vx_basis.dg_basis_1) + 
    (dg_state->dg_state_Ex_5 * x_basis.dg_basis_1 * vx_basis.dg_basis_2) + 
    (dg_state->dg_state_Ex_6 * x_basis.dg_basis_2 * vx_basis.dg_basis_0) + 
    (dg_state->dg_state_Ex_7 * x_basis.dg_basis_2 * vx_basis.dg_basis_1) + 
    (dg_state->dg_state_Ex_8 * x_basis.dg_basis_2 * vx_basis.dg_basis_2);
}

static inline void
es_vlasov_1x1v_p2_modal_dg_evaluate(const es_vlasov_1x1v_coordinates *C_L, const es_vlasov_1x1v_coordinates *C,
  const es_vlasov_1x1v_coordinates *C_R, const es_vlasov_1x1v_p2_modal_dg_state *dg_state,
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

  es_vlasov_1x1v_p2_modal_dg_evaluate_reference(xi, eta, dg_state, U_eval);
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
                    