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

  wave_family->wave1.wave_f = (0.5 * ((f_R - f_L) - (((vx_R * f_R) - (vx_L * f_L)) / fmax(fabs(vx_L), fabs(vx_R)))));
  wave_family->wave1.wave_Ex = (0.5 * ((Ex_R - Ex_L) - ((0.0 - 0.0) / fmax(fabs(vx_L), fabs(vx_R)))));

  wave_family->wave2.wave_f = (0.5 * ((f_R - f_L) + (((vx_R * f_R) - (vx_L * f_L)) / fmax(fabs(vx_L), fabs(vx_R)))));
  wave_family->wave2.wave_Ex = (0.5 * ((Ex_R - Ex_L) + ((0.0 - 0.0) / fmax(fabs(vx_L), fabs(vx_R)))));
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

  wave_family->wave1.wave_f = (0.5 * ((f_R - f_L) - (((((q * Ex_R) * f_R) / m) - (((q * Ex_L) * f_L) / m)) /
    fmax(fabs(((q * Ex_L) / m)), fabs(((q * Ex_R) / m))))));
  wave_family->wave1.wave_Ex = (0.5 * ((Ex_R - Ex_L) - ((0.0 - 0.0) / fmax(fabs(((q * Ex_L) / m)), fabs(((q * Ex_R) /
    m))))));

  wave_family->wave2.wave_f = (0.5 * ((f_R - f_L) + (((((q * Ex_R) * f_R) / m) - (((q * Ex_L) * f_L) / m)) /
    fmax(fabs(((q * Ex_L) / m)), fabs(((q * Ex_R) / m))))));
  wave_family->wave2.wave_Ex = (0.5 * ((Ex_R - Ex_L) + ((0.0 - 0.0) / fmax(fabs(((q * Ex_L) / m)), fabs(((q * Ex_R) /
    m))))));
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

  speed_family->speed1 = -(fmax(fabs(vx_L), fabs(vx_R)));
  speed_family->speed2 = fmax(fabs(vx_L), fabs(vx_R));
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

  speed_family->speed1 = -(fmax(fabs(((q * Ex_L) / m)), fabs(((q * Ex_R) / m))));
  speed_family->speed2 = fmax(fabs(((q * Ex_L) / m)), fabs(((q * Ex_R) / m)));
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
  double reconstruction_f;
  double reconstruction_Ex;
} es_vlasov_1x1v_minmod_reconstruction;

typedef struct {
  void (*x_reconstruction)(const es_vlasov_1x1v_coordinates *C_L, const es_vlasov_1x1v_coordinates *C, const es_vlasov_1x1v_coordinates *C_R,
    const es_vlasov_1x1v_state *U_L, const es_vlasov_1x1v_state *U, const es_vlasov_1x1v_state *U_R,
    const es_vlasov_1x1v_parameters *P, es_vlasov_1x1v_minmod_reconstruction *reconstruction);
  void (*vx_reconstruction)(const es_vlasov_1x1v_coordinates *C_L, const es_vlasov_1x1v_coordinates *C, const es_vlasov_1x1v_coordinates *C_R,
    const es_vlasov_1x1v_state *U_L, const es_vlasov_1x1v_state *U, const es_vlasov_1x1v_state *U_R,
    const es_vlasov_1x1v_parameters *P, es_vlasov_1x1v_minmod_reconstruction *reconstruction);
} es_vlasov_1x1v_minmod_reconstruction_2D;

static inline void
es_vlasov_1x1v_minmod_x_left_reconstruction(const es_vlasov_1x1v_coordinates *C_L, const es_vlasov_1x1v_coordinates *C,
  const es_vlasov_1x1v_coordinates *C_R, const es_vlasov_1x1v_state *U_L, const es_vlasov_1x1v_state *U, const es_vlasov_1x1v_state *U_R,
  const es_vlasov_1x1v_parameters *P, es_vlasov_1x1v_minmod_reconstruction *left_reconstruction)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;
  double vx_L = C_L->vx;
  double vx = C->vx; 
  double vx_R = C_R->vx;
  double f_L = U_L->f;
  double f = U->f;
  double f_R = U_R->f;
  double Ex_L = U_L->Ex;
  double Ex = U->Ex;
  double Ex_R = U_R->Ex;
  double q = P->q;
  double m = P->m;

  left_reconstruction->reconstruction_f = (f - (0.5 * (fmax(0.0, fmin((f - f_L), (f_R - f))) + fmin(0.0, fmax((f - f_L),
    (f_R - f))))));
  left_reconstruction->reconstruction_Ex = (Ex - (0.5 * (fmax(0.0, fmin((Ex - Ex_L), (Ex_R - Ex))) + fmin(0.0, fmax((Ex
    - Ex_L), (Ex_R - Ex))))));
}

static inline void
es_vlasov_1x1v_minmod_vx_left_reconstruction(const es_vlasov_1x1v_coordinates *C_L, const es_vlasov_1x1v_coordinates *C,
  const es_vlasov_1x1v_coordinates *C_R, const es_vlasov_1x1v_state *U_L, const es_vlasov_1x1v_state *U, const es_vlasov_1x1v_state *U_R,
  const es_vlasov_1x1v_parameters *P, es_vlasov_1x1v_minmod_reconstruction *left_reconstruction)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;
  double vx_L = C_L->vx;
  double vx = C->vx; 
  double vx_R = C_R->vx;
  double f_L = U_L->f;
  double f = U->f;
  double f_R = U_R->f;
  double Ex_L = U_L->Ex;
  double Ex = U->Ex;
  double Ex_R = U_R->Ex;
  double q = P->q;
  double m = P->m;

  left_reconstruction->reconstruction_f = (f - (0.5 * (fmax(0.0, fmin((f - f_L), (f_R - f))) + fmin(0.0, fmax((f - f_L),
    (f_R - f))))));
  left_reconstruction->reconstruction_Ex = (Ex - (0.5 * (fmax(0.0, fmin((Ex - Ex_L), (Ex_R - Ex))) + fmin(0.0, fmax((Ex
    - Ex_L), (Ex_R - Ex))))));
}

static inline void
es_vlasov_1x1v_minmod_x_right_reconstruction(const es_vlasov_1x1v_coordinates *C_L, const es_vlasov_1x1v_coordinates *C,
  const es_vlasov_1x1v_coordinates *C_R, const es_vlasov_1x1v_state *U_L, const es_vlasov_1x1v_state *U, const es_vlasov_1x1v_state *U_R,
  const es_vlasov_1x1v_parameters *P, es_vlasov_1x1v_minmod_reconstruction *right_reconstruction)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;
  double vx_L = C_L->vx;
  double vx = C->vx; 
  double vx_R = C_R->vx;
  double f_L = U_L->f;
  double f = U->f;
  double f_R = U_R->f;
  double Ex_L = U_L->Ex;
  double Ex = U->Ex;
  double Ex_R = U_R->Ex;
  double q = P->q;
  double m = P->m;

  right_reconstruction->reconstruction_f = (f + (0.5 * (fmax(0.0, fmin((f - f_L), (f_R - f))) + fmin(0.0, fmax((f -
    f_L), (f_R - f))))));
  right_reconstruction->reconstruction_Ex = (Ex + (0.5 * (fmax(0.0, fmin((Ex - Ex_L), (Ex_R - Ex))) + fmin(0.0, fmax((Ex
    - Ex_L), (Ex_R - Ex))))));
}

static inline void
es_vlasov_1x1v_minmod_vx_right_reconstruction(const es_vlasov_1x1v_coordinates *C_L, const es_vlasov_1x1v_coordinates *C,
  const es_vlasov_1x1v_coordinates *C_R, const es_vlasov_1x1v_state *U_L, const es_vlasov_1x1v_state *U, const es_vlasov_1x1v_state *U_R,
  const es_vlasov_1x1v_parameters *P, es_vlasov_1x1v_minmod_reconstruction *right_reconstruction)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;
  double vx_L = C_L->vx;
  double vx = C->vx; 
  double vx_R = C_R->vx;
  double f_L = U_L->f;
  double f = U->f;
  double f_R = U_R->f;
  double Ex_L = U_L->Ex;
  double Ex = U->Ex;
  double Ex_R = U_R->Ex;
  double q = P->q;
  double m = P->m;

  right_reconstruction->reconstruction_f = (f + (0.5 * (fmax(0.0, fmin((f - f_L), (f_R - f))) + fmin(0.0, fmax((f -
    f_L), (f_R - f))))));
  right_reconstruction->reconstruction_Ex = (Ex + (0.5 * (fmax(0.0, fmin((Ex - Ex_L), (Ex_R - Ex))) + fmin(0.0, fmax((Ex
    - Ex_L), (Ex_R - Ex))))));
}

static inline es_vlasov_1x1v_minmod_reconstruction_2D
create_left_reconstruction()
{
  es_vlasov_1x1v_minmod_reconstruction_2D left_reconstruction;

  left_reconstruction.x_reconstruction = es_vlasov_1x1v_minmod_x_left_reconstruction;
  left_reconstruction.vx_reconstruction = es_vlasov_1x1v_minmod_vx_left_reconstruction;

  return left_reconstruction;
}

static inline es_vlasov_1x1v_minmod_reconstruction_2D
create_right_reconstruction()
{
  es_vlasov_1x1v_minmod_reconstruction_2D right_reconstruction;

  right_reconstruction.x_reconstruction = es_vlasov_1x1v_minmod_x_right_reconstruction;
  right_reconstruction.vx_reconstruction = es_vlasov_1x1v_minmod_vx_right_reconstruction;

  return right_reconstruction;
}

static inline bool
es_vlasov_1x1v_minmod_x_left_reconstruction_consistent(const es_vlasov_1x1v_coordinates *C, const es_vlasov_1x1v_state *U,
const es_vlasov_1x1v_parameters *P)
{
  es_vlasov_1x1v_minmod_reconstruction left_reconstruction;
  es_vlasov_1x1v_minmod_x_left_reconstruction(C, C, C, U, U, U, P, &left_reconstruction);

  double f_left_reconstruction = left_reconstruction.reconstruction_f;
  double f = U->f;
  double Ex_left_reconstruction = left_reconstruction.reconstruction_Ex;
  double Ex = U->Ex;

  return ((fabs(f_left_reconstruction - f) < 1.0e-8) && (fabs(Ex_left_reconstruction - Ex) < 1.0e-8));
}

static inline bool
es_vlasov_1x1v_minmod_vx_left_reconstruction_consistent(const es_vlasov_1x1v_coordinates *C, const es_vlasov_1x1v_state *U,
const es_vlasov_1x1v_parameters *P)
{
  es_vlasov_1x1v_minmod_reconstruction left_reconstruction;
  es_vlasov_1x1v_minmod_vx_left_reconstruction(C, C, C, U, U, U, P, &left_reconstruction);

  double f_left_reconstruction = left_reconstruction.reconstruction_f;
  double f = U->f;
  double Ex_left_reconstruction = left_reconstruction.reconstruction_Ex;
  double Ex = U->Ex;

  return ((fabs(f_left_reconstruction - f) < 1.0e-8) && (fabs(Ex_left_reconstruction - Ex) < 1.0e-8));
}

static inline bool
es_vlasov_1x1v_minmod_x_right_reconstruction_consistent(const es_vlasov_1x1v_coordinates *C, const es_vlasov_1x1v_state *U,
const es_vlasov_1x1v_parameters *P)
{
  es_vlasov_1x1v_minmod_reconstruction right_reconstruction;
  es_vlasov_1x1v_minmod_x_right_reconstruction(C, C, C, U, U, U, P, &right_reconstruction);

  double f_right_reconstruction = right_reconstruction.reconstruction_f;
  double f = U->f;
  double Ex_right_reconstruction = right_reconstruction.reconstruction_Ex;
  double Ex = U->Ex;

  return ((fabs(f_right_reconstruction - f) < 1.0e-8) && (fabs(Ex_right_reconstruction - Ex) < 1.0e-8));
}

static inline bool
es_vlasov_1x1v_minmod_vx_right_reconstruction_consistent(const es_vlasov_1x1v_coordinates *C, const es_vlasov_1x1v_state *U,
const es_vlasov_1x1v_parameters *P)
{
  es_vlasov_1x1v_minmod_reconstruction right_reconstruction;
  es_vlasov_1x1v_minmod_vx_right_reconstruction(C, C, C, U, U, U, P, &right_reconstruction);

  double f_right_reconstruction = right_reconstruction.reconstruction_f;
  double f = U->f;
  double Ex_right_reconstruction = right_reconstruction.reconstruction_Ex;
  double Ex = U->Ex;

  return ((fabs(f_right_reconstruction - f) < 1.0e-8) && (fabs(Ex_right_reconstruction - Ex) < 1.0e-8));
}

int
main(int argc, char *argv[])
{
  // Insert simulation drivers here.
  
  return 0;
}
                