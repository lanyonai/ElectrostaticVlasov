
#include <math.h>
#include <stdlib.h>
#include <stdbool.h>

typedef struct {
  double x;
  double y;
  double vx;
  double vy;
} es_vlasov_2x2v_coordinates;

typedef struct {
  double f;
  double Ex;
  double Ey;
} es_vlasov_2x2v_state;

static inline bool
es_vlasov_2x2v_state_valid(const es_vlasov_2x2v_state *U)
{
  double f = U->f;
  double Ex = U->Ex;
  double Ey = U->Ey;
  
  return true;
}

typedef struct {
  double q;
  double m;
} es_vlasov_2x2v_parameters;

static inline bool
es_vlasov_2x2v_parameters_valid(const es_vlasov_2x2v_parameters *P)
{
  double q = P->q;
  double m = P->m;

  return (m > 0.0);
}

typedef struct {
  double flux_f;
  double flux_Ex;
  double flux_Ey;
} es_vlasov_2x2v_flux;

typedef struct {
  void (*x_flux)(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_parameters *P,
    const es_vlasov_2x2v_state *U, es_vlasov_2x2v_flux *flux);
  void (*y_flux)(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_parameters *P,
    const es_vlasov_2x2v_state *U, es_vlasov_2x2v_flux *flux);
  void (*vx_flux)(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_parameters *P,
    const es_vlasov_2x2v_state *U, es_vlasov_2x2v_flux *flux);
  void (*vy_flux)(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_parameters *P,
    const es_vlasov_2x2v_state *U, es_vlasov_2x2v_flux *flux);
} es_vlasov_2x2v_fluxes_4D;

static inline void
es_vlasov_2x2v_x_flux(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_parameters *P,
  const es_vlasov_2x2v_state *U, es_vlasov_2x2v_flux *flux)
{
  double x = C->x;
  double y = C->y;
  double vx = C->vx;
  double vy = C->vy;
  double q = P->q;
  double m = P->m;
  double f = U->f;
  double Ex = U->Ex;
  double Ey = U->Ey;



  flux->flux_f = (vx * f);
  flux->flux_Ex = 0.0;
  flux->flux_Ey = 0.0;
}

static inline void
es_vlasov_2x2v_y_flux(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_parameters *P,
  const es_vlasov_2x2v_state *U, es_vlasov_2x2v_flux *flux)
{
  double x = C->x;
  double y = C->y;
  double vx = C->vx;
  double vy = C->vy;
  double q = P->q;
  double m = P->m;
  double f = U->f;
  double Ex = U->Ex;
  double Ey = U->Ey;



  flux->flux_f = (vy * f);
  flux->flux_Ex = 0.0;
  flux->flux_Ey = 0.0;
}

static inline void
es_vlasov_2x2v_vx_flux(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_parameters *P,
  const es_vlasov_2x2v_state *U, es_vlasov_2x2v_flux *flux)
{
  double x = C->x;
  double y = C->y;
  double vx = C->vx;
  double vy = C->vy;
  double q = P->q;
  double m = P->m;
  double f = U->f;
  double Ex = U->Ex;
  double Ey = U->Ey;



  flux->flux_f = (((q * Ex) * f) / m);
  flux->flux_Ex = 0.0;
  flux->flux_Ey = 0.0;
}

static inline void
es_vlasov_2x2v_vy_flux(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_parameters *P,
  const es_vlasov_2x2v_state *U, es_vlasov_2x2v_flux *flux)
{
  double x = C->x;
  double y = C->y;
  double vx = C->vx;
  double vy = C->vy;
  double q = P->q;
  double m = P->m;
  double f = U->f;
  double Ex = U->Ex;
  double Ey = U->Ey;



  flux->flux_f = (((q * Ey) * f) / m);
  flux->flux_Ex = 0.0;
  flux->flux_Ey = 0.0;
}

static inline es_vlasov_2x2v_fluxes_4D
create_fluxes()
{
  es_vlasov_2x2v_fluxes_4D fluxes;

  fluxes.x_flux = es_vlasov_2x2v_x_flux;
  fluxes.y_flux = es_vlasov_2x2v_y_flux;
  fluxes.vx_flux = es_vlasov_2x2v_vx_flux;
  fluxes.vy_flux = es_vlasov_2x2v_vy_flux;
  
  return fluxes;
}

typedef struct {
  double mu1;
  double mu2;
  double mu3;
} es_vlasov_2x2v_wavespeed;

typedef struct {
  void (*x_wavespeed)(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_parameters *P,
    const es_vlasov_2x2v_state *U, es_vlasov_2x2v_wavespeed *wavespeed);
  void (*y_wavespeed)(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_parameters *P,
    const es_vlasov_2x2v_state *U, es_vlasov_2x2v_wavespeed *wavespeed);
  void (*vx_wavespeed)(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_parameters *P,
    const es_vlasov_2x2v_state *U, es_vlasov_2x2v_wavespeed *wavespeed);
  void (*vy_wavespeed)(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_parameters *P,
    const es_vlasov_2x2v_state *U, es_vlasov_2x2v_wavespeed *wavespeed);
} es_vlasov_2x2v_wavespeed_estimate_4D;

static inline void
es_vlasov_2x2v_x_wavespeed(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_parameters *P,
  const es_vlasov_2x2v_state *U, es_vlasov_2x2v_wavespeed *wavespeed)
{
  double x = C->x;
  double y = C->y;
  double vx = C->vx;
  double vy = C->vy;
  double q = P->q;
  double m = P->m;
  double f = U->f;
  double Ex = U->Ex;
  double Ey = U->Ey;



  wavespeed->mu1 = vx;
  wavespeed->mu2 = 0.0;
  wavespeed->mu3 = 0.0;
}

static inline void
es_vlasov_2x2v_y_wavespeed(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_parameters *P,
  const es_vlasov_2x2v_state *U, es_vlasov_2x2v_wavespeed *wavespeed)
{
  double x = C->x;
  double y = C->y;
  double vx = C->vx;
  double vy = C->vy;
  double q = P->q;
  double m = P->m;
  double f = U->f;
  double Ex = U->Ex;
  double Ey = U->Ey;



  wavespeed->mu1 = vy;
  wavespeed->mu2 = 0.0;
  wavespeed->mu3 = 0.0;
}

static inline void
es_vlasov_2x2v_vx_wavespeed(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_parameters *P,
  const es_vlasov_2x2v_state *U, es_vlasov_2x2v_wavespeed *wavespeed)
{
  double x = C->x;
  double y = C->y;
  double vx = C->vx;
  double vy = C->vy;
  double q = P->q;
  double m = P->m;
  double f = U->f;
  double Ex = U->Ex;
  double Ey = U->Ey;



  wavespeed->mu1 = ((q * Ex) / m);
  wavespeed->mu2 = 0.0;
  wavespeed->mu3 = 0.0;
}

static inline void
es_vlasov_2x2v_vy_wavespeed(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_parameters *P,
  const es_vlasov_2x2v_state *U, es_vlasov_2x2v_wavespeed *wavespeed)
{
  double x = C->x;
  double y = C->y;
  double vx = C->vx;
  double vy = C->vy;
  double q = P->q;
  double m = P->m;
  double f = U->f;
  double Ex = U->Ex;
  double Ey = U->Ey;



  wavespeed->mu1 = ((q * Ey) / m);
  wavespeed->mu2 = 0.0;
  wavespeed->mu3 = 0.0;
}

static inline es_vlasov_2x2v_wavespeed_estimate_4D
create_wavespeeds()
{
  es_vlasov_2x2v_wavespeed_estimate_4D wavespeed_estimate;

  wavespeed_estimate.x_wavespeed = es_vlasov_2x2v_x_wavespeed;
  wavespeed_estimate.y_wavespeed = es_vlasov_2x2v_y_wavespeed;
  wavespeed_estimate.vx_wavespeed = es_vlasov_2x2v_vx_wavespeed;
  wavespeed_estimate.vy_wavespeed = es_vlasov_2x2v_vy_wavespeed;
  
  return wavespeed_estimate;
}

typedef struct {
  double f_x;
  double Ex_x;
  double Ey_x;
  double f_y;
  double Ex_y;
  double Ey_y;
  double f_vx;
  double Ex_vx;
  double Ey_vx;
  double f_vy;
  double Ex_vy;
  double Ey_vy;
} es_vlasov_2x2v_gradient;

typedef struct {
  double diffusive_flux_f;
  double diffusive_flux_Ex;
  double diffusive_flux_Ey;
} es_vlasov_2x2v_diffusive_flux;

typedef struct {
  void (*x_diffusive_flux)(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_parameters *P,
    const es_vlasov_2x2v_state *U, es_vlasov_2x2v_gradient *DU, es_vlasov_2x2v_diffusive_flux *flux);
  void (*y_diffusive_flux)(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_parameters *P,
    const es_vlasov_2x2v_state *U, es_vlasov_2x2v_gradient *DU, es_vlasov_2x2v_diffusive_flux *flux);
  void (*vx_diffusive_flux)(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_parameters *P,
    const es_vlasov_2x2v_state *U, es_vlasov_2x2v_gradient *DU, es_vlasov_2x2v_diffusive_flux *flux);
  void (*vy_diffusive_flux)(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_parameters *P,
    const es_vlasov_2x2v_state *U, es_vlasov_2x2v_gradient *DU, es_vlasov_2x2v_diffusive_flux *flux);
} es_vlasov_2x2v_diffusive_fluxes_4D;

static inline void
es_vlasov_2x2v_x_diffusive_flux(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_parameters *P,
  const es_vlasov_2x2v_state *U, es_vlasov_2x2v_gradient *DU, es_vlasov_2x2v_diffusive_flux *diffusive_flux)
{
  double x = C->x;
  double y = C->y;
  double vx = C->vx;
  double vy = C->vy;
  double q = P->q;
  double m = P->m;
  double f = U->f;
  double Ex = U->Ex;
  double Ey = U->Ey;
  double f_x = DU->f_x;
  double Ex_x = DU->Ex_x;
  double Ey_x = DU->Ey_x;
  double f_y = DU->f_y;
  double Ex_y = DU->Ex_y;
  double Ey_y = DU->Ey_y;
  double f_vx = DU->f_vx;
  double Ex_vx = DU->Ex_vx;
  double Ey_vx = DU->Ey_vx;
  double f_vy = DU->f_vy;
  double Ex_vy = DU->Ex_vy;
  double Ey_vy = DU->Ey_vy;



  diffusive_flux->diffusive_flux_f = 0.0;
  diffusive_flux->diffusive_flux_Ex = 0.0;
  diffusive_flux->diffusive_flux_Ey = 0.0;
}

static inline void
es_vlasov_2x2v_y_diffusive_flux(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_parameters *P,
  const es_vlasov_2x2v_state *U, es_vlasov_2x2v_gradient *DU, es_vlasov_2x2v_diffusive_flux *diffusive_flux)
{
  double x = C->x;
  double y = C->y;
  double vx = C->vx;
  double vy = C->vy;
  double q = P->q;
  double m = P->m;
  double f = U->f;
  double Ex = U->Ex;
  double Ey = U->Ey;
  double f_x = DU->f_x;
  double Ex_x = DU->Ex_x;
  double Ey_x = DU->Ey_x;
  double f_y = DU->f_y;
  double Ex_y = DU->Ex_y;
  double Ey_y = DU->Ey_y;
  double f_vx = DU->f_vx;
  double Ex_vx = DU->Ex_vx;
  double Ey_vx = DU->Ey_vx;
  double f_vy = DU->f_vy;
  double Ex_vy = DU->Ex_vy;
  double Ey_vy = DU->Ey_vy;



  diffusive_flux->diffusive_flux_f = 0.0;
  diffusive_flux->diffusive_flux_Ex = 0.0;
  diffusive_flux->diffusive_flux_Ey = 0.0;
}

static inline void
es_vlasov_2x2v_vx_diffusive_flux(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_parameters *P,
  const es_vlasov_2x2v_state *U, es_vlasov_2x2v_gradient *DU, es_vlasov_2x2v_diffusive_flux *diffusive_flux)
{
  double x = C->x;
  double y = C->y;
  double vx = C->vx;
  double vy = C->vy;
  double q = P->q;
  double m = P->m;
  double f = U->f;
  double Ex = U->Ex;
  double Ey = U->Ey;
  double f_x = DU->f_x;
  double Ex_x = DU->Ex_x;
  double Ey_x = DU->Ey_x;
  double f_y = DU->f_y;
  double Ex_y = DU->Ex_y;
  double Ey_y = DU->Ey_y;
  double f_vx = DU->f_vx;
  double Ex_vx = DU->Ex_vx;
  double Ey_vx = DU->Ey_vx;
  double f_vy = DU->f_vy;
  double Ex_vy = DU->Ex_vy;
  double Ey_vy = DU->Ey_vy;



  diffusive_flux->diffusive_flux_f = 0.0;
  diffusive_flux->diffusive_flux_Ex = 0.0;
  diffusive_flux->diffusive_flux_Ey = 0.0;
}

static inline void
es_vlasov_2x2v_vy_diffusive_flux(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_parameters *P,
  const es_vlasov_2x2v_state *U, es_vlasov_2x2v_gradient *DU, es_vlasov_2x2v_diffusive_flux *diffusive_flux)
{
  double x = C->x;
  double y = C->y;
  double vx = C->vx;
  double vy = C->vy;
  double q = P->q;
  double m = P->m;
  double f = U->f;
  double Ex = U->Ex;
  double Ey = U->Ey;
  double f_x = DU->f_x;
  double Ex_x = DU->Ex_x;
  double Ey_x = DU->Ey_x;
  double f_y = DU->f_y;
  double Ex_y = DU->Ex_y;
  double Ey_y = DU->Ey_y;
  double f_vx = DU->f_vx;
  double Ex_vx = DU->Ex_vx;
  double Ey_vx = DU->Ey_vx;
  double f_vy = DU->f_vy;
  double Ex_vy = DU->Ex_vy;
  double Ey_vy = DU->Ey_vy;



  diffusive_flux->diffusive_flux_f = 0.0;
  diffusive_flux->diffusive_flux_Ex = 0.0;
  diffusive_flux->diffusive_flux_Ey = 0.0;
}

static inline es_vlasov_2x2v_diffusive_fluxes_4D
create_diffusive_fluxes()
{
  es_vlasov_2x2v_diffusive_fluxes_4D diffusive_fluxes;

  diffusive_fluxes.x_diffusive_flux = es_vlasov_2x2v_x_diffusive_flux;
  diffusive_fluxes.y_diffusive_flux = es_vlasov_2x2v_y_diffusive_flux;
  diffusive_fluxes.vx_diffusive_flux = es_vlasov_2x2v_vx_diffusive_flux;
  diffusive_fluxes.vy_diffusive_flux = es_vlasov_2x2v_vy_diffusive_flux;
  
  return diffusive_fluxes;
}

typedef struct {
  double source_f;
  double source_Ex;
  double source_Ey;
} es_vlasov_2x2v_source;

static inline void
es_vlasov_2x2v_source_term(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_parameters *P,
  const es_vlasov_2x2v_state *U, es_vlasov_2x2v_source *source)
{
  double x = C->x;
  double y = C->y;
  double vx = C->vx;
  double vy = C->vy;
  double q = P->q;
  double m = P->m;
  double f = U->f;
  double Ex = U->Ex;
  double Ey = U->Ey;


  source->source_f = 0.0;
  source->source_Ex = 0.0;
  source->source_Ey = 0.0;
}

typedef struct {
  double mu1;
  double mu2;
  double mu3;
} es_vlasov_2x2v_source_speed;

static inline void
es_vlasov_2x2v_source_speed_estimate(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_parameters *P,
  const es_vlasov_2x2v_state *U, es_vlasov_2x2v_source_speed *source_speed)
{
  double x = C->x;
  double y = C->y;
  double vx = C->vx;
  double vy = C->vy;
  double q = P->q;
  double m = P->m;
  double f = U->f;
  double Ex = U->Ex;
  double Ey = U->Ey;


  source_speed->mu1 = 0.0;
  source_speed->mu2 = 0.0;
  source_speed->mu3 = 0.0;
}

typedef struct {
  double wave_f;
  double wave_Ex;
  double wave_Ey;
} es_vlasov_2x2v_lax_friedrichs_wave;

typedef struct {
  es_vlasov_2x2v_lax_friedrichs_wave wave1;
  es_vlasov_2x2v_lax_friedrichs_wave wave2;
} es_vlasov_2x2v_lax_friedrichs_wave_family;

typedef struct {
  void (*x_wave_family)(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C_R,
    const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U_R,
    const es_vlasov_2x2v_parameters *P, es_vlasov_2x2v_lax_friedrichs_wave_family *wave_family);
  void (*y_wave_family)(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C_R,
    const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U_R,
    const es_vlasov_2x2v_parameters *P, es_vlasov_2x2v_lax_friedrichs_wave_family *wave_family);
  void (*vx_wave_family)(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C_R,
    const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U_R,
    const es_vlasov_2x2v_parameters *P, es_vlasov_2x2v_lax_friedrichs_wave_family *wave_family);
  void (*vy_wave_family)(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C_R,
    const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U_R,
    const es_vlasov_2x2v_parameters *P, es_vlasov_2x2v_lax_friedrichs_wave_family *wave_family);
} es_vlasov_2x2v_lax_friedrichs_waves_4D;

static inline void
es_vlasov_2x2v_lax_friedrichs_x_wave_family(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C_R,
  const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U_R,
  const es_vlasov_2x2v_parameters *P, es_vlasov_2x2v_lax_friedrichs_wave_family *wave_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double vx_L = C_L->vx;
  double vx_R = C_R->vx;
  double vy_L = C_L->vy;
  double vy_R = C_R->vy;
  double f_L = U_L->f;
  double f_R = U_R->f;
  double Ex_L = U_L->Ex;
  double Ex_R = U_R->Ex;
  double Ey_L = U_L->Ey;
  double Ey_R = U_R->Ey;
  double q = P->q;
  double m = P->m;

  double expr1 = (f_R - f_L);
  double expr2 = fmax(fabs(vx_L), fabs(vx_R));
  double expr3 = (((vx_R * f_R) - (vx_L * f_L)) / expr2);
  double expr4 = (Ex_R - Ex_L);
  double expr5 = (0.0 - 0.0);
  double expr6 = (expr5 / expr2);
  double expr7 = (Ey_R - Ey_L);
  double expr8 = fmax(fabs(vy_L), fabs(vy_R));
  double expr9 = (((vy_R * f_R) - (vy_L * f_L)) / expr8);
  double expr10 = (expr5 / expr8);
  double expr11 = (q * Ex_R);
  double expr12 = (q * Ex_L);
  double expr13 = fmax(fabs((expr12 / m)), fabs((expr11 / m)));
  double expr14 = ((((expr11 * f_R) / m) - ((expr12 * f_L) / m)) / expr13);
  double expr15 = (expr5 / expr13);
  double expr16 = (q * Ey_R);
  double expr17 = (q * Ey_L);
  double expr18 = fmax(fabs((expr17 / m)), fabs((expr16 / m)));
  double expr19 = ((((expr16 * f_R) / m) - ((expr17 * f_L) / m)) / expr18);
  double expr20 = (expr5 / expr18);

  wave_family->wave1.wave_f = (0.5 * (expr1 - expr3));
  wave_family->wave1.wave_Ex = (0.5 * (expr4 - expr6));
  wave_family->wave1.wave_Ey = (0.5 * (expr7 - expr6));

  wave_family->wave2.wave_f = (0.5 * (expr1 + expr3));
  wave_family->wave2.wave_Ex = (0.5 * (expr4 + expr6));
  wave_family->wave2.wave_Ey = (0.5 * (expr7 + expr6));
}

static inline void
es_vlasov_2x2v_lax_friedrichs_y_wave_family(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C_R,
  const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U_R,
  const es_vlasov_2x2v_parameters *P, es_vlasov_2x2v_lax_friedrichs_wave_family *wave_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double vx_L = C_L->vx;
  double vx_R = C_R->vx;
  double vy_L = C_L->vy;
  double vy_R = C_R->vy;
  double f_L = U_L->f;
  double f_R = U_R->f;
  double Ex_L = U_L->Ex;
  double Ex_R = U_R->Ex;
  double Ey_L = U_L->Ey;
  double Ey_R = U_R->Ey;
  double q = P->q;
  double m = P->m;

  double expr1 = (f_R - f_L);
  double expr2 = fmax(fabs(vx_L), fabs(vx_R));
  double expr3 = (((vx_R * f_R) - (vx_L * f_L)) / expr2);
  double expr4 = (Ex_R - Ex_L);
  double expr5 = (0.0 - 0.0);
  double expr6 = (expr5 / expr2);
  double expr7 = (Ey_R - Ey_L);
  double expr8 = fmax(fabs(vy_L), fabs(vy_R));
  double expr9 = (((vy_R * f_R) - (vy_L * f_L)) / expr8);
  double expr10 = (expr5 / expr8);
  double expr11 = (q * Ex_R);
  double expr12 = (q * Ex_L);
  double expr13 = fmax(fabs((expr12 / m)), fabs((expr11 / m)));
  double expr14 = ((((expr11 * f_R) / m) - ((expr12 * f_L) / m)) / expr13);
  double expr15 = (expr5 / expr13);
  double expr16 = (q * Ey_R);
  double expr17 = (q * Ey_L);
  double expr18 = fmax(fabs((expr17 / m)), fabs((expr16 / m)));
  double expr19 = ((((expr16 * f_R) / m) - ((expr17 * f_L) / m)) / expr18);
  double expr20 = (expr5 / expr18);

  wave_family->wave1.wave_f = (0.5 * (expr1 - expr9));
  wave_family->wave1.wave_Ex = (0.5 * (expr4 - expr10));
  wave_family->wave1.wave_Ey = (0.5 * (expr7 - expr10));

  wave_family->wave2.wave_f = (0.5 * (expr1 + expr9));
  wave_family->wave2.wave_Ex = (0.5 * (expr4 + expr10));
  wave_family->wave2.wave_Ey = (0.5 * (expr7 + expr10));
}

static inline void
es_vlasov_2x2v_lax_friedrichs_vx_wave_family(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C_R,
  const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U_R,
  const es_vlasov_2x2v_parameters *P, es_vlasov_2x2v_lax_friedrichs_wave_family *wave_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double vx_L = C_L->vx;
  double vx_R = C_R->vx;
  double vy_L = C_L->vy;
  double vy_R = C_R->vy;
  double f_L = U_L->f;
  double f_R = U_R->f;
  double Ex_L = U_L->Ex;
  double Ex_R = U_R->Ex;
  double Ey_L = U_L->Ey;
  double Ey_R = U_R->Ey;
  double q = P->q;
  double m = P->m;

  double expr1 = (f_R - f_L);
  double expr2 = fmax(fabs(vx_L), fabs(vx_R));
  double expr3 = (((vx_R * f_R) - (vx_L * f_L)) / expr2);
  double expr4 = (Ex_R - Ex_L);
  double expr5 = (0.0 - 0.0);
  double expr6 = (expr5 / expr2);
  double expr7 = (Ey_R - Ey_L);
  double expr8 = fmax(fabs(vy_L), fabs(vy_R));
  double expr9 = (((vy_R * f_R) - (vy_L * f_L)) / expr8);
  double expr10 = (expr5 / expr8);
  double expr11 = (q * Ex_R);
  double expr12 = (q * Ex_L);
  double expr13 = fmax(fabs((expr12 / m)), fabs((expr11 / m)));
  double expr14 = ((((expr11 * f_R) / m) - ((expr12 * f_L) / m)) / expr13);
  double expr15 = (expr5 / expr13);
  double expr16 = (q * Ey_R);
  double expr17 = (q * Ey_L);
  double expr18 = fmax(fabs((expr17 / m)), fabs((expr16 / m)));
  double expr19 = ((((expr16 * f_R) / m) - ((expr17 * f_L) / m)) / expr18);
  double expr20 = (expr5 / expr18);

  wave_family->wave1.wave_f = (0.5 * (expr1 - expr14));
  wave_family->wave1.wave_Ex = (0.5 * (expr4 - expr15));
  wave_family->wave1.wave_Ey = (0.5 * (expr7 - expr15));

  wave_family->wave2.wave_f = (0.5 * (expr1 + expr14));
  wave_family->wave2.wave_Ex = (0.5 * (expr4 + expr15));
  wave_family->wave2.wave_Ey = (0.5 * (expr7 + expr15));
}

static inline void
es_vlasov_2x2v_lax_friedrichs_vy_wave_family(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C_R,
  const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U_R,
  const es_vlasov_2x2v_parameters *P, es_vlasov_2x2v_lax_friedrichs_wave_family *wave_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double vx_L = C_L->vx;
  double vx_R = C_R->vx;
  double vy_L = C_L->vy;
  double vy_R = C_R->vy;
  double f_L = U_L->f;
  double f_R = U_R->f;
  double Ex_L = U_L->Ex;
  double Ex_R = U_R->Ex;
  double Ey_L = U_L->Ey;
  double Ey_R = U_R->Ey;
  double q = P->q;
  double m = P->m;

  double expr1 = (f_R - f_L);
  double expr2 = fmax(fabs(vx_L), fabs(vx_R));
  double expr3 = (((vx_R * f_R) - (vx_L * f_L)) / expr2);
  double expr4 = (Ex_R - Ex_L);
  double expr5 = (0.0 - 0.0);
  double expr6 = (expr5 / expr2);
  double expr7 = (Ey_R - Ey_L);
  double expr8 = fmax(fabs(vy_L), fabs(vy_R));
  double expr9 = (((vy_R * f_R) - (vy_L * f_L)) / expr8);
  double expr10 = (expr5 / expr8);
  double expr11 = (q * Ex_R);
  double expr12 = (q * Ex_L);
  double expr13 = fmax(fabs((expr12 / m)), fabs((expr11 / m)));
  double expr14 = ((((expr11 * f_R) / m) - ((expr12 * f_L) / m)) / expr13);
  double expr15 = (expr5 / expr13);
  double expr16 = (q * Ey_R);
  double expr17 = (q * Ey_L);
  double expr18 = fmax(fabs((expr17 / m)), fabs((expr16 / m)));
  double expr19 = ((((expr16 * f_R) / m) - ((expr17 * f_L) / m)) / expr18);
  double expr20 = (expr5 / expr18);

  wave_family->wave1.wave_f = (0.5 * (expr1 - expr19));
  wave_family->wave1.wave_Ex = (0.5 * (expr4 - expr20));
  wave_family->wave1.wave_Ey = (0.5 * (expr7 - expr20));

  wave_family->wave2.wave_f = (0.5 * (expr1 + expr19));
  wave_family->wave2.wave_Ex = (0.5 * (expr4 + expr20));
  wave_family->wave2.wave_Ey = (0.5 * (expr7 + expr20));
}

static inline es_vlasov_2x2v_lax_friedrichs_waves_4D
create_waves()
{
  es_vlasov_2x2v_lax_friedrichs_waves_4D waves;

  waves.x_wave_family = es_vlasov_2x2v_lax_friedrichs_x_wave_family;
  waves.y_wave_family = es_vlasov_2x2v_lax_friedrichs_y_wave_family;
  waves.vx_wave_family = es_vlasov_2x2v_lax_friedrichs_vx_wave_family;
  waves.vy_wave_family = es_vlasov_2x2v_lax_friedrichs_vy_wave_family;
  
  return waves;
}

static inline bool
es_vlasov_2x2v_lax_friedrichs_x_waves_consistent(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_state *U,
  const es_vlasov_2x2v_parameters *P)
{
  es_vlasov_2x2v_lax_friedrichs_wave_family wave_family;
  es_vlasov_2x2v_lax_friedrichs_x_wave_family(C, C, U, U, P, &wave_family);

  double f_wave1 = wave_family.wave1.wave_f;
  double f_wave2 = wave_family.wave2.wave_f;
  double Ex_wave1 = wave_family.wave1.wave_Ex;
  double Ex_wave2 = wave_family.wave2.wave_Ex;
  double Ey_wave1 = wave_family.wave1.wave_Ey;
  double Ey_wave2 = wave_family.wave2.wave_Ey;

  return ((fabs(f_wave1) < 1.0e-8) && (fabs(f_wave2) < 1.0e-8) &&
    (fabs(Ex_wave1) < 1.0e-8) && (fabs(Ex_wave2) < 1.0e-8) &&
    (fabs(Ey_wave1) < 1.0e-8) && (fabs(Ey_wave2) < 1.0e-8));
}

static inline bool
es_vlasov_2x2v_lax_friedrichs_y_waves_consistent(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_state *U,
  const es_vlasov_2x2v_parameters *P)
{
  es_vlasov_2x2v_lax_friedrichs_wave_family wave_family;
  es_vlasov_2x2v_lax_friedrichs_y_wave_family(C, C, U, U, P, &wave_family);

  double f_wave1 = wave_family.wave1.wave_f;
  double f_wave2 = wave_family.wave2.wave_f;
  double Ex_wave1 = wave_family.wave1.wave_Ex;
  double Ex_wave2 = wave_family.wave2.wave_Ex;
  double Ey_wave1 = wave_family.wave1.wave_Ey;
  double Ey_wave2 = wave_family.wave2.wave_Ey;

  return ((fabs(f_wave1) < 1.0e-8) && (fabs(f_wave2) < 1.0e-8) &&
    (fabs(Ex_wave1) < 1.0e-8) && (fabs(Ex_wave2) < 1.0e-8) &&
    (fabs(Ey_wave1) < 1.0e-8) && (fabs(Ey_wave2) < 1.0e-8));
}

static inline bool
es_vlasov_2x2v_lax_friedrichs_vx_waves_consistent(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_state *U,
  const es_vlasov_2x2v_parameters *P)
{
  es_vlasov_2x2v_lax_friedrichs_wave_family wave_family;
  es_vlasov_2x2v_lax_friedrichs_vx_wave_family(C, C, U, U, P, &wave_family);

  double f_wave1 = wave_family.wave1.wave_f;
  double f_wave2 = wave_family.wave2.wave_f;
  double Ex_wave1 = wave_family.wave1.wave_Ex;
  double Ex_wave2 = wave_family.wave2.wave_Ex;
  double Ey_wave1 = wave_family.wave1.wave_Ey;
  double Ey_wave2 = wave_family.wave2.wave_Ey;

  return ((fabs(f_wave1) < 1.0e-8) && (fabs(f_wave2) < 1.0e-8) &&
    (fabs(Ex_wave1) < 1.0e-8) && (fabs(Ex_wave2) < 1.0e-8) &&
    (fabs(Ey_wave1) < 1.0e-8) && (fabs(Ey_wave2) < 1.0e-8));
}

static inline bool
es_vlasov_2x2v_lax_friedrichs_vy_waves_consistent(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_state *U,
  const es_vlasov_2x2v_parameters *P)
{
  es_vlasov_2x2v_lax_friedrichs_wave_family wave_family;
  es_vlasov_2x2v_lax_friedrichs_vy_wave_family(C, C, U, U, P, &wave_family);

  double f_wave1 = wave_family.wave1.wave_f;
  double f_wave2 = wave_family.wave2.wave_f;
  double Ex_wave1 = wave_family.wave1.wave_Ex;
  double Ex_wave2 = wave_family.wave2.wave_Ex;
  double Ey_wave1 = wave_family.wave1.wave_Ey;
  double Ey_wave2 = wave_family.wave2.wave_Ey;

  return ((fabs(f_wave1) < 1.0e-8) && (fabs(f_wave2) < 1.0e-8) &&
    (fabs(Ex_wave1) < 1.0e-8) && (fabs(Ex_wave2) < 1.0e-8) &&
    (fabs(Ey_wave1) < 1.0e-8) && (fabs(Ey_wave2) < 1.0e-8));
}

static inline bool
es_vlasov_2x2v_lax_friedrichs_x_waves_valid(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C_R,
  const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U_R, const es_vlasov_2x2v_parameters *P)
{
  double f_L = U_L->f;
  double f_R = U_R->f;
  double Ex_L = U_L->Ex;
  double Ex_R = U_R->Ex;
  double Ey_L = U_L->Ey;
  double Ey_R = U_R->Ey;

  double f_jump = f_R - f_L;
  double Ex_jump = Ex_R - Ex_L;
  double Ey_jump = Ey_R - Ey_L;

  es_vlasov_2x2v_lax_friedrichs_wave_family wave_family;
  es_vlasov_2x2v_lax_friedrichs_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  double f_wave_sum = wave_family.wave1.wave_f + wave_family.wave2.wave_f;
  double Ex_wave_sum = wave_family.wave1.wave_Ex + wave_family.wave2.wave_Ex;
  double Ey_wave_sum = wave_family.wave1.wave_Ey + wave_family.wave2.wave_Ey;

  return (fabs(f_jump - f_wave_sum) < 1.0e-8) && (fabs(Ex_jump - Ex_wave_sum) < 1.0e-8) && (fabs(Ey_jump - Ey_wave_sum)
    < 1.0e-8);
}

static inline bool
es_vlasov_2x2v_lax_friedrichs_y_waves_valid(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C_R,
  const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U_R, const es_vlasov_2x2v_parameters *P)
{
  double f_L = U_L->f;
  double f_R = U_R->f;
  double Ex_L = U_L->Ex;
  double Ex_R = U_R->Ex;
  double Ey_L = U_L->Ey;
  double Ey_R = U_R->Ey;

  double f_jump = f_R - f_L;
  double Ex_jump = Ex_R - Ex_L;
  double Ey_jump = Ey_R - Ey_L;

  es_vlasov_2x2v_lax_friedrichs_wave_family wave_family;
  es_vlasov_2x2v_lax_friedrichs_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  double f_wave_sum = wave_family.wave1.wave_f + wave_family.wave2.wave_f;
  double Ex_wave_sum = wave_family.wave1.wave_Ex + wave_family.wave2.wave_Ex;
  double Ey_wave_sum = wave_family.wave1.wave_Ey + wave_family.wave2.wave_Ey;

  return (fabs(f_jump - f_wave_sum) < 1.0e-8) && (fabs(Ex_jump - Ex_wave_sum) < 1.0e-8) && (fabs(Ey_jump - Ey_wave_sum)
    < 1.0e-8);
}

static inline bool
es_vlasov_2x2v_lax_friedrichs_vx_waves_valid(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C_R,
  const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U_R, const es_vlasov_2x2v_parameters *P)
{
  double f_L = U_L->f;
  double f_R = U_R->f;
  double Ex_L = U_L->Ex;
  double Ex_R = U_R->Ex;
  double Ey_L = U_L->Ey;
  double Ey_R = U_R->Ey;

  double f_jump = f_R - f_L;
  double Ex_jump = Ex_R - Ex_L;
  double Ey_jump = Ey_R - Ey_L;

  es_vlasov_2x2v_lax_friedrichs_wave_family wave_family;
  es_vlasov_2x2v_lax_friedrichs_vx_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  double f_wave_sum = wave_family.wave1.wave_f + wave_family.wave2.wave_f;
  double Ex_wave_sum = wave_family.wave1.wave_Ex + wave_family.wave2.wave_Ex;
  double Ey_wave_sum = wave_family.wave1.wave_Ey + wave_family.wave2.wave_Ey;

  return (fabs(f_jump - f_wave_sum) < 1.0e-8) && (fabs(Ex_jump - Ex_wave_sum) < 1.0e-8) && (fabs(Ey_jump - Ey_wave_sum)
    < 1.0e-8);
}

static inline bool
es_vlasov_2x2v_lax_friedrichs_vy_waves_valid(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C_R,
  const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U_R, const es_vlasov_2x2v_parameters *P)
{
  double f_L = U_L->f;
  double f_R = U_R->f;
  double Ex_L = U_L->Ex;
  double Ex_R = U_R->Ex;
  double Ey_L = U_L->Ey;
  double Ey_R = U_R->Ey;

  double f_jump = f_R - f_L;
  double Ex_jump = Ex_R - Ex_L;
  double Ey_jump = Ey_R - Ey_L;

  es_vlasov_2x2v_lax_friedrichs_wave_family wave_family;
  es_vlasov_2x2v_lax_friedrichs_vy_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  double f_wave_sum = wave_family.wave1.wave_f + wave_family.wave2.wave_f;
  double Ex_wave_sum = wave_family.wave1.wave_Ex + wave_family.wave2.wave_Ex;
  double Ey_wave_sum = wave_family.wave1.wave_Ey + wave_family.wave2.wave_Ey;

  return (fabs(f_jump - f_wave_sum) < 1.0e-8) && (fabs(Ex_jump - Ex_wave_sum) < 1.0e-8) && (fabs(Ey_jump - Ey_wave_sum)
    < 1.0e-8);
}

typedef struct {
  double speed1;
  double speed2;
} es_vlasov_2x2v_lax_friedrichs_speed_family;

typedef struct {
  void (*x_speed_family)(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C_R,
    const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U_R,
    const es_vlasov_2x2v_parameters *P, es_vlasov_2x2v_lax_friedrichs_speed_family *speed_family);
  void (*y_speed_family)(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C_R,
    const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U_R,
    const es_vlasov_2x2v_parameters *P, es_vlasov_2x2v_lax_friedrichs_speed_family *speed_family);
  void (*vx_speed_family)(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C_R,
    const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U_R,
    const es_vlasov_2x2v_parameters *P, es_vlasov_2x2v_lax_friedrichs_speed_family *speed_family);
  void (*vy_speed_family)(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C_R,
    const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U_R,
    const es_vlasov_2x2v_parameters *P, es_vlasov_2x2v_lax_friedrichs_speed_family *speed_family);
} es_vlasov_2x2v_lax_friedrichs_speeds_4D;

static inline void
es_vlasov_2x2v_lax_friedrichs_x_speed_family(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C_R,
  const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U_R,
  const es_vlasov_2x2v_parameters *P, es_vlasov_2x2v_lax_friedrichs_speed_family *speed_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double vx_L = C_L->vx;
  double vx_R = C_R->vx;
  double vy_L = C_L->vy;
  double vy_R = C_R->vy;
  double f_L = U_L->f;
  double f_R = U_R->f;
  double Ex_L = U_L->Ex;
  double Ex_R = U_R->Ex;
  double Ey_L = U_L->Ey;
  double Ey_R = U_R->Ey;
  double q = P->q;
  double m = P->m;

  double expr1 = fmax(fabs(vx_L), fabs(vx_R));
  double expr2 = fmax(fabs(vy_L), fabs(vy_R));
  double expr3 = fmax(fabs(((q * Ex_L) / m)), fabs(((q * Ex_R) / m)));
  double expr4 = fmax(fabs(((q * Ey_L) / m)), fabs(((q * Ey_R) / m)));

  speed_family->speed1 = -(expr1);
  speed_family->speed2 = expr1;
}

static inline void
es_vlasov_2x2v_lax_friedrichs_y_speed_family(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C_R,
  const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U_R,
  const es_vlasov_2x2v_parameters *P, es_vlasov_2x2v_lax_friedrichs_speed_family *speed_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double vx_L = C_L->vx;
  double vx_R = C_R->vx;
  double vy_L = C_L->vy;
  double vy_R = C_R->vy;
  double f_L = U_L->f;
  double f_R = U_R->f;
  double Ex_L = U_L->Ex;
  double Ex_R = U_R->Ex;
  double Ey_L = U_L->Ey;
  double Ey_R = U_R->Ey;
  double q = P->q;
  double m = P->m;

  double expr1 = fmax(fabs(vx_L), fabs(vx_R));
  double expr2 = fmax(fabs(vy_L), fabs(vy_R));
  double expr3 = fmax(fabs(((q * Ex_L) / m)), fabs(((q * Ex_R) / m)));
  double expr4 = fmax(fabs(((q * Ey_L) / m)), fabs(((q * Ey_R) / m)));

  speed_family->speed1 = -(expr2);
  speed_family->speed2 = expr2;
}

static inline void
es_vlasov_2x2v_lax_friedrichs_vx_speed_family(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C_R,
  const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U_R,
  const es_vlasov_2x2v_parameters *P, es_vlasov_2x2v_lax_friedrichs_speed_family *speed_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double vx_L = C_L->vx;
  double vx_R = C_R->vx;
  double vy_L = C_L->vy;
  double vy_R = C_R->vy;
  double f_L = U_L->f;
  double f_R = U_R->f;
  double Ex_L = U_L->Ex;
  double Ex_R = U_R->Ex;
  double Ey_L = U_L->Ey;
  double Ey_R = U_R->Ey;
  double q = P->q;
  double m = P->m;

  double expr1 = fmax(fabs(vx_L), fabs(vx_R));
  double expr2 = fmax(fabs(vy_L), fabs(vy_R));
  double expr3 = fmax(fabs(((q * Ex_L) / m)), fabs(((q * Ex_R) / m)));
  double expr4 = fmax(fabs(((q * Ey_L) / m)), fabs(((q * Ey_R) / m)));

  speed_family->speed1 = -(expr3);
  speed_family->speed2 = expr3;
}

static inline void
es_vlasov_2x2v_lax_friedrichs_vy_speed_family(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C_R,
  const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U_R,
  const es_vlasov_2x2v_parameters *P, es_vlasov_2x2v_lax_friedrichs_speed_family *speed_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double vx_L = C_L->vx;
  double vx_R = C_R->vx;
  double vy_L = C_L->vy;
  double vy_R = C_R->vy;
  double f_L = U_L->f;
  double f_R = U_R->f;
  double Ex_L = U_L->Ex;
  double Ex_R = U_R->Ex;
  double Ey_L = U_L->Ey;
  double Ey_R = U_R->Ey;
  double q = P->q;
  double m = P->m;

  double expr1 = fmax(fabs(vx_L), fabs(vx_R));
  double expr2 = fmax(fabs(vy_L), fabs(vy_R));
  double expr3 = fmax(fabs(((q * Ex_L) / m)), fabs(((q * Ex_R) / m)));
  double expr4 = fmax(fabs(((q * Ey_L) / m)), fabs(((q * Ey_R) / m)));

  speed_family->speed1 = -(expr4);
  speed_family->speed2 = expr4;
}

static inline es_vlasov_2x2v_lax_friedrichs_speeds_4D
create_speeds()
{
  es_vlasov_2x2v_lax_friedrichs_speeds_4D speeds;

  speeds.x_speed_family = es_vlasov_2x2v_lax_friedrichs_x_speed_family;
  speeds.y_speed_family = es_vlasov_2x2v_lax_friedrichs_y_speed_family;
  speeds.vx_speed_family = es_vlasov_2x2v_lax_friedrichs_vx_speed_family;
  speeds.vy_speed_family = es_vlasov_2x2v_lax_friedrichs_vy_speed_family;

  return speeds;
}

typedef struct {
  double fluctuation_f;
  double fluctuation_Ex;
  double fluctuation_Ey;
} es_vlasov_2x2v_lax_friedrichs_fluctuation;

typedef struct {
  void (*x_fluctuation)(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C_R,
    const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U_R,
    const es_vlasov_2x2v_parameters *P, es_vlasov_2x2v_lax_friedrichs_fluctuation *fluctuation);
  void (*y_fluctuation)(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C_R,
    const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U_R,
    const es_vlasov_2x2v_parameters *P, es_vlasov_2x2v_lax_friedrichs_fluctuation *fluctuation);
  void (*vx_fluctuation)(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C_R,
    const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U_R,
    const es_vlasov_2x2v_parameters *P, es_vlasov_2x2v_lax_friedrichs_fluctuation *fluctuation);
  void (*vy_fluctuation)(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C_R,
    const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U_R,
    const es_vlasov_2x2v_parameters *P, es_vlasov_2x2v_lax_friedrichs_fluctuation *fluctuation);
} es_vlasov_2x2v_lax_friedrichs_fluctuations_4D;

static inline void
es_vlasov_2x2v_lax_friedrichs_x_left_fluctuation(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C_R,
  const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U_R,
  const es_vlasov_2x2v_parameters *P, es_vlasov_2x2v_lax_friedrichs_fluctuation *left_fluctuation)
{
  es_vlasov_2x2v_lax_friedrichs_wave_family wave_family;
  es_vlasov_2x2v_lax_friedrichs_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  es_vlasov_2x2v_lax_friedrichs_speed_family speed_family;
  es_vlasov_2x2v_lax_friedrichs_x_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

  left_fluctuation->fluctuation_f = 
    (wave_family.wave1.wave_f * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_f * fmin(speed_family.speed2, 0.0));

  left_fluctuation->fluctuation_Ex = 
    (wave_family.wave1.wave_Ex * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Ex * fmin(speed_family.speed2, 0.0));

  left_fluctuation->fluctuation_Ey = 
    (wave_family.wave1.wave_Ey * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Ey * fmin(speed_family.speed2, 0.0));
}

static inline void
es_vlasov_2x2v_lax_friedrichs_y_left_fluctuation(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C_R,
  const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U_R,
  const es_vlasov_2x2v_parameters *P, es_vlasov_2x2v_lax_friedrichs_fluctuation *left_fluctuation)
{
  es_vlasov_2x2v_lax_friedrichs_wave_family wave_family;
  es_vlasov_2x2v_lax_friedrichs_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  es_vlasov_2x2v_lax_friedrichs_speed_family speed_family;
  es_vlasov_2x2v_lax_friedrichs_y_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

  left_fluctuation->fluctuation_f = 
    (wave_family.wave1.wave_f * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_f * fmin(speed_family.speed2, 0.0));

  left_fluctuation->fluctuation_Ex = 
    (wave_family.wave1.wave_Ex * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Ex * fmin(speed_family.speed2, 0.0));

  left_fluctuation->fluctuation_Ey = 
    (wave_family.wave1.wave_Ey * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Ey * fmin(speed_family.speed2, 0.0));
}

static inline void
es_vlasov_2x2v_lax_friedrichs_vx_left_fluctuation(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C_R,
  const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U_R,
  const es_vlasov_2x2v_parameters *P, es_vlasov_2x2v_lax_friedrichs_fluctuation *left_fluctuation)
{
  es_vlasov_2x2v_lax_friedrichs_wave_family wave_family;
  es_vlasov_2x2v_lax_friedrichs_vx_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  es_vlasov_2x2v_lax_friedrichs_speed_family speed_family;
  es_vlasov_2x2v_lax_friedrichs_vx_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

  left_fluctuation->fluctuation_f = 
    (wave_family.wave1.wave_f * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_f * fmin(speed_family.speed2, 0.0));

  left_fluctuation->fluctuation_Ex = 
    (wave_family.wave1.wave_Ex * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Ex * fmin(speed_family.speed2, 0.0));

  left_fluctuation->fluctuation_Ey = 
    (wave_family.wave1.wave_Ey * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Ey * fmin(speed_family.speed2, 0.0));
}

static inline void
es_vlasov_2x2v_lax_friedrichs_vy_left_fluctuation(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C_R,
  const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U_R,
  const es_vlasov_2x2v_parameters *P, es_vlasov_2x2v_lax_friedrichs_fluctuation *left_fluctuation)
{
  es_vlasov_2x2v_lax_friedrichs_wave_family wave_family;
  es_vlasov_2x2v_lax_friedrichs_vy_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  es_vlasov_2x2v_lax_friedrichs_speed_family speed_family;
  es_vlasov_2x2v_lax_friedrichs_vy_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

  left_fluctuation->fluctuation_f = 
    (wave_family.wave1.wave_f * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_f * fmin(speed_family.speed2, 0.0));

  left_fluctuation->fluctuation_Ex = 
    (wave_family.wave1.wave_Ex * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Ex * fmin(speed_family.speed2, 0.0));

  left_fluctuation->fluctuation_Ey = 
    (wave_family.wave1.wave_Ey * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Ey * fmin(speed_family.speed2, 0.0));
}

static inline void
es_vlasov_2x2v_lax_friedrichs_x_right_fluctuation(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C_R,
  const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U_R,
  const es_vlasov_2x2v_parameters *P, es_vlasov_2x2v_lax_friedrichs_fluctuation *right_fluctuation)
{
  es_vlasov_2x2v_lax_friedrichs_wave_family wave_family;
  es_vlasov_2x2v_lax_friedrichs_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  es_vlasov_2x2v_lax_friedrichs_speed_family speed_family;
  es_vlasov_2x2v_lax_friedrichs_x_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

  right_fluctuation->fluctuation_f = 
    (wave_family.wave1.wave_f * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_f * fmax(speed_family.speed2, 0.0));

  right_fluctuation->fluctuation_Ex = 
    (wave_family.wave1.wave_Ex * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Ex * fmax(speed_family.speed2, 0.0));

  right_fluctuation->fluctuation_Ey = 
    (wave_family.wave1.wave_Ey * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Ey * fmax(speed_family.speed2, 0.0));
}

static inline void
es_vlasov_2x2v_lax_friedrichs_y_right_fluctuation(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C_R,
  const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U_R,
  const es_vlasov_2x2v_parameters *P, es_vlasov_2x2v_lax_friedrichs_fluctuation *right_fluctuation)
{
  es_vlasov_2x2v_lax_friedrichs_wave_family wave_family;
  es_vlasov_2x2v_lax_friedrichs_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  es_vlasov_2x2v_lax_friedrichs_speed_family speed_family;
  es_vlasov_2x2v_lax_friedrichs_y_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

  right_fluctuation->fluctuation_f = 
    (wave_family.wave1.wave_f * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_f * fmax(speed_family.speed2, 0.0));

  right_fluctuation->fluctuation_Ex = 
    (wave_family.wave1.wave_Ex * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Ex * fmax(speed_family.speed2, 0.0));

  right_fluctuation->fluctuation_Ey = 
    (wave_family.wave1.wave_Ey * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Ey * fmax(speed_family.speed2, 0.0));
}

static inline void
es_vlasov_2x2v_lax_friedrichs_vx_right_fluctuation(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C_R,
  const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U_R,
  const es_vlasov_2x2v_parameters *P, es_vlasov_2x2v_lax_friedrichs_fluctuation *right_fluctuation)
{
  es_vlasov_2x2v_lax_friedrichs_wave_family wave_family;
  es_vlasov_2x2v_lax_friedrichs_vx_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  es_vlasov_2x2v_lax_friedrichs_speed_family speed_family;
  es_vlasov_2x2v_lax_friedrichs_vx_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

  right_fluctuation->fluctuation_f = 
    (wave_family.wave1.wave_f * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_f * fmax(speed_family.speed2, 0.0));

  right_fluctuation->fluctuation_Ex = 
    (wave_family.wave1.wave_Ex * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Ex * fmax(speed_family.speed2, 0.0));

  right_fluctuation->fluctuation_Ey = 
    (wave_family.wave1.wave_Ey * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Ey * fmax(speed_family.speed2, 0.0));
}

static inline void
es_vlasov_2x2v_lax_friedrichs_vy_right_fluctuation(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C_R,
  const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U_R,
  const es_vlasov_2x2v_parameters *P, es_vlasov_2x2v_lax_friedrichs_fluctuation *right_fluctuation)
{
  es_vlasov_2x2v_lax_friedrichs_wave_family wave_family;
  es_vlasov_2x2v_lax_friedrichs_vy_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  es_vlasov_2x2v_lax_friedrichs_speed_family speed_family;
  es_vlasov_2x2v_lax_friedrichs_vy_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

  right_fluctuation->fluctuation_f = 
    (wave_family.wave1.wave_f * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_f * fmax(speed_family.speed2, 0.0));

  right_fluctuation->fluctuation_Ex = 
    (wave_family.wave1.wave_Ex * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Ex * fmax(speed_family.speed2, 0.0));

  right_fluctuation->fluctuation_Ey = 
    (wave_family.wave1.wave_Ey * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Ey * fmax(speed_family.speed2, 0.0));
}

static inline es_vlasov_2x2v_lax_friedrichs_fluctuations_4D
create_left_fluctuations()
{
  es_vlasov_2x2v_lax_friedrichs_fluctuations_4D left_fluctuations;

  left_fluctuations.x_fluctuation = es_vlasov_2x2v_lax_friedrichs_x_left_fluctuation;
  left_fluctuations.y_fluctuation = es_vlasov_2x2v_lax_friedrichs_y_left_fluctuation;
  left_fluctuations.vx_fluctuation = es_vlasov_2x2v_lax_friedrichs_vx_left_fluctuation;
  left_fluctuations.vy_fluctuation = es_vlasov_2x2v_lax_friedrichs_vy_left_fluctuation;

  return left_fluctuations;
}

static inline es_vlasov_2x2v_lax_friedrichs_fluctuations_4D
create_right_fluctuations()
{
  es_vlasov_2x2v_lax_friedrichs_fluctuations_4D right_fluctuations;

  right_fluctuations.x_fluctuation = es_vlasov_2x2v_lax_friedrichs_x_right_fluctuation;
  right_fluctuations.y_fluctuation = es_vlasov_2x2v_lax_friedrichs_y_right_fluctuation;
  right_fluctuations.vx_fluctuation = es_vlasov_2x2v_lax_friedrichs_vx_right_fluctuation;
  right_fluctuations.vy_fluctuation = es_vlasov_2x2v_lax_friedrichs_vy_right_fluctuation;

  return right_fluctuations;
}

static inline bool
es_vlasov_2x2v_lax_friedrichs_x_left_fluctuations_consistent(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_state *U,
  const es_vlasov_2x2v_parameters *P)
{
  es_vlasov_2x2v_lax_friedrichs_fluctuation left_fluctuation;
  es_vlasov_2x2v_lax_friedrichs_x_left_fluctuation(C, C, U, U, P, &left_fluctuation);

  double f_left_fluctuation = left_fluctuation.fluctuation_f;
  double Ex_left_fluctuation = left_fluctuation.fluctuation_Ex;
  double Ey_left_fluctuation = left_fluctuation.fluctuation_Ey;

  return ((fabs(f_left_fluctuation) < 1.0e-8) && (fabs(Ex_left_fluctuation) < 1.0e-8) && (fabs(Ey_left_fluctuation) <
    1.0e-8));
}

static inline bool
es_vlasov_2x2v_lax_friedrichs_y_left_fluctuations_consistent(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_state *U,
  const es_vlasov_2x2v_parameters *P)
{
  es_vlasov_2x2v_lax_friedrichs_fluctuation left_fluctuation;
  es_vlasov_2x2v_lax_friedrichs_y_left_fluctuation(C, C, U, U, P, &left_fluctuation);

  double f_left_fluctuation = left_fluctuation.fluctuation_f;
  double Ex_left_fluctuation = left_fluctuation.fluctuation_Ex;
  double Ey_left_fluctuation = left_fluctuation.fluctuation_Ey;

  return ((fabs(f_left_fluctuation) < 1.0e-8) && (fabs(Ex_left_fluctuation) < 1.0e-8) && (fabs(Ey_left_fluctuation) <
    1.0e-8));
}

static inline bool
es_vlasov_2x2v_lax_friedrichs_vx_left_fluctuations_consistent(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_state *U,
  const es_vlasov_2x2v_parameters *P)
{
  es_vlasov_2x2v_lax_friedrichs_fluctuation left_fluctuation;
  es_vlasov_2x2v_lax_friedrichs_vx_left_fluctuation(C, C, U, U, P, &left_fluctuation);

  double f_left_fluctuation = left_fluctuation.fluctuation_f;
  double Ex_left_fluctuation = left_fluctuation.fluctuation_Ex;
  double Ey_left_fluctuation = left_fluctuation.fluctuation_Ey;

  return ((fabs(f_left_fluctuation) < 1.0e-8) && (fabs(Ex_left_fluctuation) < 1.0e-8) && (fabs(Ey_left_fluctuation) <
    1.0e-8));
}

static inline bool
es_vlasov_2x2v_lax_friedrichs_vy_left_fluctuations_consistent(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_state *U,
  const es_vlasov_2x2v_parameters *P)
{
  es_vlasov_2x2v_lax_friedrichs_fluctuation left_fluctuation;
  es_vlasov_2x2v_lax_friedrichs_vy_left_fluctuation(C, C, U, U, P, &left_fluctuation);

  double f_left_fluctuation = left_fluctuation.fluctuation_f;
  double Ex_left_fluctuation = left_fluctuation.fluctuation_Ex;
  double Ey_left_fluctuation = left_fluctuation.fluctuation_Ey;

  return ((fabs(f_left_fluctuation) < 1.0e-8) && (fabs(Ex_left_fluctuation) < 1.0e-8) && (fabs(Ey_left_fluctuation) <
    1.0e-8));
}

static inline bool
es_vlasov_2x2v_lax_friedrichs_x_right_fluctuations_consistent(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_state *U,
  const es_vlasov_2x2v_parameters *P)
{
  es_vlasov_2x2v_lax_friedrichs_fluctuation right_fluctuation;
  es_vlasov_2x2v_lax_friedrichs_x_right_fluctuation(C, C, U, U, P, &right_fluctuation);

  double f_right_fluctuation = right_fluctuation.fluctuation_f;
  double Ex_right_fluctuation = right_fluctuation.fluctuation_Ex;
  double Ey_right_fluctuation = right_fluctuation.fluctuation_Ey;

  return ((fabs(f_right_fluctuation) < 1.0e-8) && (fabs(Ex_right_fluctuation) < 1.0e-8) && (fabs(Ey_right_fluctuation) <
    1.0e-8));
}

static inline bool
es_vlasov_2x2v_lax_friedrichs_y_right_fluctuations_consistent(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_state *U,
  const es_vlasov_2x2v_parameters *P)
{
  es_vlasov_2x2v_lax_friedrichs_fluctuation right_fluctuation;
  es_vlasov_2x2v_lax_friedrichs_y_right_fluctuation(C, C, U, U, P, &right_fluctuation);

  double f_right_fluctuation = right_fluctuation.fluctuation_f;
  double Ex_right_fluctuation = right_fluctuation.fluctuation_Ex;
  double Ey_right_fluctuation = right_fluctuation.fluctuation_Ey;

  return ((fabs(f_right_fluctuation) < 1.0e-8) && (fabs(Ex_right_fluctuation) < 1.0e-8) && (fabs(Ey_right_fluctuation) <
    1.0e-8));
}

static inline bool
es_vlasov_2x2v_lax_friedrichs_vx_right_fluctuations_consistent(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_state *U,
  const es_vlasov_2x2v_parameters *P)
{
  es_vlasov_2x2v_lax_friedrichs_fluctuation right_fluctuation;
  es_vlasov_2x2v_lax_friedrichs_vx_right_fluctuation(C, C, U, U, P, &right_fluctuation);

  double f_right_fluctuation = right_fluctuation.fluctuation_f;
  double Ex_right_fluctuation = right_fluctuation.fluctuation_Ex;
  double Ey_right_fluctuation = right_fluctuation.fluctuation_Ey;

  return ((fabs(f_right_fluctuation) < 1.0e-8) && (fabs(Ex_right_fluctuation) < 1.0e-8) && (fabs(Ey_right_fluctuation) <
    1.0e-8));
}

static inline bool
es_vlasov_2x2v_lax_friedrichs_vy_right_fluctuations_consistent(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_state *U,
  const es_vlasov_2x2v_parameters *P)
{
  es_vlasov_2x2v_lax_friedrichs_fluctuation right_fluctuation;
  es_vlasov_2x2v_lax_friedrichs_vy_right_fluctuation(C, C, U, U, P, &right_fluctuation);

  double f_right_fluctuation = right_fluctuation.fluctuation_f;
  double Ex_right_fluctuation = right_fluctuation.fluctuation_Ex;
  double Ey_right_fluctuation = right_fluctuation.fluctuation_Ey;

  return ((fabs(f_right_fluctuation) < 1.0e-8) && (fabs(Ex_right_fluctuation) < 1.0e-8) && (fabs(Ey_right_fluctuation) <
    1.0e-8));
}

static inline bool
es_vlasov_2x2v_lax_friedrichs_x_fluctuations_valid(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C_R,
  const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U_R, const es_vlasov_2x2v_parameters *P)
{
  es_vlasov_2x2v_flux left_flux;
  es_vlasov_2x2v_x_flux(C_L, P, U_L, &left_flux);

  es_vlasov_2x2v_flux right_flux;
  es_vlasov_2x2v_x_flux(C_R, P, U_R, &right_flux);

  double f_flux_jump = right_flux.flux_f - left_flux.flux_f;
  double Ex_flux_jump = right_flux.flux_Ex - left_flux.flux_Ex;
  double Ey_flux_jump = right_flux.flux_Ey - left_flux.flux_Ey;

  es_vlasov_2x2v_lax_friedrichs_fluctuation left_fluctuation;
  es_vlasov_2x2v_lax_friedrichs_x_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  es_vlasov_2x2v_lax_friedrichs_fluctuation right_fluctuation;
  es_vlasov_2x2v_lax_friedrichs_x_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

  double f_fluctuation_sum = left_fluctuation.fluctuation_f + right_fluctuation.fluctuation_f;
  double Ex_fluctuation_sum = left_fluctuation.fluctuation_Ex + right_fluctuation.fluctuation_Ex;
  double Ey_fluctuation_sum = left_fluctuation.fluctuation_Ey + right_fluctuation.fluctuation_Ey;

  return (fabs(f_flux_jump - f_fluctuation_sum) < 1.0e-8) && (fabs(Ex_flux_jump - Ex_fluctuation_sum) < 1.0e-8) &&
    (fabs(Ey_flux_jump - Ey_fluctuation_sum) < 1.0e-8);
}

static inline bool
es_vlasov_2x2v_lax_friedrichs_y_fluctuations_valid(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C_R,
  const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U_R, const es_vlasov_2x2v_parameters *P)
{
  es_vlasov_2x2v_flux left_flux;
  es_vlasov_2x2v_y_flux(C_L, P, U_L, &left_flux);

  es_vlasov_2x2v_flux right_flux;
  es_vlasov_2x2v_y_flux(C_R, P, U_R, &right_flux);

  double f_flux_jump = right_flux.flux_f - left_flux.flux_f;
  double Ex_flux_jump = right_flux.flux_Ex - left_flux.flux_Ex;
  double Ey_flux_jump = right_flux.flux_Ey - left_flux.flux_Ey;

  es_vlasov_2x2v_lax_friedrichs_fluctuation left_fluctuation;
  es_vlasov_2x2v_lax_friedrichs_y_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  es_vlasov_2x2v_lax_friedrichs_fluctuation right_fluctuation;
  es_vlasov_2x2v_lax_friedrichs_y_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

  double f_fluctuation_sum = left_fluctuation.fluctuation_f + right_fluctuation.fluctuation_f;
  double Ex_fluctuation_sum = left_fluctuation.fluctuation_Ex + right_fluctuation.fluctuation_Ex;
  double Ey_fluctuation_sum = left_fluctuation.fluctuation_Ey + right_fluctuation.fluctuation_Ey;

  return (fabs(f_flux_jump - f_fluctuation_sum) < 1.0e-8) && (fabs(Ex_flux_jump - Ex_fluctuation_sum) < 1.0e-8) &&
    (fabs(Ey_flux_jump - Ey_fluctuation_sum) < 1.0e-8);
}

static inline bool
es_vlasov_2x2v_lax_friedrichs_vx_fluctuations_valid(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C_R,
  const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U_R, const es_vlasov_2x2v_parameters *P)
{
  es_vlasov_2x2v_flux left_flux;
  es_vlasov_2x2v_vx_flux(C_L, P, U_L, &left_flux);

  es_vlasov_2x2v_flux right_flux;
  es_vlasov_2x2v_vx_flux(C_R, P, U_R, &right_flux);

  double f_flux_jump = right_flux.flux_f - left_flux.flux_f;
  double Ex_flux_jump = right_flux.flux_Ex - left_flux.flux_Ex;
  double Ey_flux_jump = right_flux.flux_Ey - left_flux.flux_Ey;

  es_vlasov_2x2v_lax_friedrichs_fluctuation left_fluctuation;
  es_vlasov_2x2v_lax_friedrichs_vx_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  es_vlasov_2x2v_lax_friedrichs_fluctuation right_fluctuation;
  es_vlasov_2x2v_lax_friedrichs_vx_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

  double f_fluctuation_sum = left_fluctuation.fluctuation_f + right_fluctuation.fluctuation_f;
  double Ex_fluctuation_sum = left_fluctuation.fluctuation_Ex + right_fluctuation.fluctuation_Ex;
  double Ey_fluctuation_sum = left_fluctuation.fluctuation_Ey + right_fluctuation.fluctuation_Ey;

  return (fabs(f_flux_jump - f_fluctuation_sum) < 1.0e-8) && (fabs(Ex_flux_jump - Ex_fluctuation_sum) < 1.0e-8) &&
    (fabs(Ey_flux_jump - Ey_fluctuation_sum) < 1.0e-8);
}

static inline bool
es_vlasov_2x2v_lax_friedrichs_vy_fluctuations_valid(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C_R,
  const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U_R, const es_vlasov_2x2v_parameters *P)
{
  es_vlasov_2x2v_flux left_flux;
  es_vlasov_2x2v_vy_flux(C_L, P, U_L, &left_flux);

  es_vlasov_2x2v_flux right_flux;
  es_vlasov_2x2v_vy_flux(C_R, P, U_R, &right_flux);

  double f_flux_jump = right_flux.flux_f - left_flux.flux_f;
  double Ex_flux_jump = right_flux.flux_Ex - left_flux.flux_Ex;
  double Ey_flux_jump = right_flux.flux_Ey - left_flux.flux_Ey;

  es_vlasov_2x2v_lax_friedrichs_fluctuation left_fluctuation;
  es_vlasov_2x2v_lax_friedrichs_vy_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  es_vlasov_2x2v_lax_friedrichs_fluctuation right_fluctuation;
  es_vlasov_2x2v_lax_friedrichs_vy_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

  double f_fluctuation_sum = left_fluctuation.fluctuation_f + right_fluctuation.fluctuation_f;
  double Ex_fluctuation_sum = left_fluctuation.fluctuation_Ex + right_fluctuation.fluctuation_Ex;
  double Ey_fluctuation_sum = left_fluctuation.fluctuation_Ey + right_fluctuation.fluctuation_Ey;

  return (fabs(f_flux_jump - f_fluctuation_sum) < 1.0e-8) && (fabs(Ex_flux_jump - Ex_fluctuation_sum) < 1.0e-8) &&
    (fabs(Ey_flux_jump - Ey_fluctuation_sum) < 1.0e-8);
}

typedef struct {
  double reconstruction_f;
  double reconstruction_Ex;
  double reconstruction_Ey;
} es_vlasov_2x2v_minmod_reconstruction;

typedef struct {
  void (*x_reconstruction)(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_coordinates *C_R,
    const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U, const es_vlasov_2x2v_state *U_R,
    const es_vlasov_2x2v_parameters *P, es_vlasov_2x2v_minmod_reconstruction *reconstruction);
  void (*y_reconstruction)(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_coordinates *C_R,
    const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U, const es_vlasov_2x2v_state *U_R,
    const es_vlasov_2x2v_parameters *P, es_vlasov_2x2v_minmod_reconstruction *reconstruction);
  void (*vx_reconstruction)(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_coordinates *C_R,
    const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U, const es_vlasov_2x2v_state *U_R,
    const es_vlasov_2x2v_parameters *P, es_vlasov_2x2v_minmod_reconstruction *reconstruction);
  void (*vy_reconstruction)(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_coordinates *C_R,
    const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U, const es_vlasov_2x2v_state *U_R,
    const es_vlasov_2x2v_parameters *P, es_vlasov_2x2v_minmod_reconstruction *reconstruction);
} es_vlasov_2x2v_minmod_reconstruction_4D;

static inline void
es_vlasov_2x2v_minmod_x_left_reconstruction(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C,
  const es_vlasov_2x2v_coordinates *C_R, const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U, const es_vlasov_2x2v_state *U_R,
  const es_vlasov_2x2v_parameters *P, es_vlasov_2x2v_minmod_reconstruction *left_reconstruction)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y = C->y; 
  double y_R = C_R->y;
  double vx_L = C_L->vx;
  double vx = C->vx; 
  double vx_R = C_R->vx;
  double vy_L = C_L->vy;
  double vy = C->vy; 
  double vy_R = C_R->vy;
  double f_L = U_L->f;
  double f = U->f;
  double f_R = U_R->f;
  double Ex_L = U_L->Ex;
  double Ex = U->Ex;
  double Ex_R = U_R->Ex;
  double Ey_L = U_L->Ey;
  double Ey = U->Ey;
  double Ey_R = U_R->Ey;
  double q = P->q;
  double m = P->m;

  left_reconstruction->reconstruction_f = (f - (0.5 * (fmax(0.0, fmin((f - f_L), (f_R - f))) + fmin(0.0, fmax((f - f_L),
    (f_R - f))))));
  left_reconstruction->reconstruction_Ex = (Ex - (0.5 * (fmax(0.0, fmin((Ex - Ex_L), (Ex_R - Ex))) + fmin(0.0, fmax((Ex
    - Ex_L), (Ex_R - Ex))))));
  left_reconstruction->reconstruction_Ey = (Ey - (0.5 * (fmax(0.0, fmin((Ey - Ey_L), (Ey_R - Ey))) + fmin(0.0, fmax((Ey
    - Ey_L), (Ey_R - Ey))))));
}

static inline void
es_vlasov_2x2v_minmod_y_left_reconstruction(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C,
  const es_vlasov_2x2v_coordinates *C_R, const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U, const es_vlasov_2x2v_state *U_R,
  const es_vlasov_2x2v_parameters *P, es_vlasov_2x2v_minmod_reconstruction *left_reconstruction)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y = C->y; 
  double y_R = C_R->y;
  double vx_L = C_L->vx;
  double vx = C->vx; 
  double vx_R = C_R->vx;
  double vy_L = C_L->vy;
  double vy = C->vy; 
  double vy_R = C_R->vy;
  double f_L = U_L->f;
  double f = U->f;
  double f_R = U_R->f;
  double Ex_L = U_L->Ex;
  double Ex = U->Ex;
  double Ex_R = U_R->Ex;
  double Ey_L = U_L->Ey;
  double Ey = U->Ey;
  double Ey_R = U_R->Ey;
  double q = P->q;
  double m = P->m;

  left_reconstruction->reconstruction_f = (f - (0.5 * (fmax(0.0, fmin((f - f_L), (f_R - f))) + fmin(0.0, fmax((f - f_L),
    (f_R - f))))));
  left_reconstruction->reconstruction_Ex = (Ex - (0.5 * (fmax(0.0, fmin((Ex - Ex_L), (Ex_R - Ex))) + fmin(0.0, fmax((Ex
    - Ex_L), (Ex_R - Ex))))));
  left_reconstruction->reconstruction_Ey = (Ey - (0.5 * (fmax(0.0, fmin((Ey - Ey_L), (Ey_R - Ey))) + fmin(0.0, fmax((Ey
    - Ey_L), (Ey_R - Ey))))));
}

static inline void
es_vlasov_2x2v_minmod_vx_left_reconstruction(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C,
  const es_vlasov_2x2v_coordinates *C_R, const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U, const es_vlasov_2x2v_state *U_R,
  const es_vlasov_2x2v_parameters *P, es_vlasov_2x2v_minmod_reconstruction *left_reconstruction)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y = C->y; 
  double y_R = C_R->y;
  double vx_L = C_L->vx;
  double vx = C->vx; 
  double vx_R = C_R->vx;
  double vy_L = C_L->vy;
  double vy = C->vy; 
  double vy_R = C_R->vy;
  double f_L = U_L->f;
  double f = U->f;
  double f_R = U_R->f;
  double Ex_L = U_L->Ex;
  double Ex = U->Ex;
  double Ex_R = U_R->Ex;
  double Ey_L = U_L->Ey;
  double Ey = U->Ey;
  double Ey_R = U_R->Ey;
  double q = P->q;
  double m = P->m;

  left_reconstruction->reconstruction_f = (f - (0.5 * (fmax(0.0, fmin((f - f_L), (f_R - f))) + fmin(0.0, fmax((f - f_L),
    (f_R - f))))));
  left_reconstruction->reconstruction_Ex = (Ex - (0.5 * (fmax(0.0, fmin((Ex - Ex_L), (Ex_R - Ex))) + fmin(0.0, fmax((Ex
    - Ex_L), (Ex_R - Ex))))));
  left_reconstruction->reconstruction_Ey = (Ey - (0.5 * (fmax(0.0, fmin((Ey - Ey_L), (Ey_R - Ey))) + fmin(0.0, fmax((Ey
    - Ey_L), (Ey_R - Ey))))));
}

static inline void
es_vlasov_2x2v_minmod_vy_left_reconstruction(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C,
  const es_vlasov_2x2v_coordinates *C_R, const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U, const es_vlasov_2x2v_state *U_R,
  const es_vlasov_2x2v_parameters *P, es_vlasov_2x2v_minmod_reconstruction *left_reconstruction)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y = C->y; 
  double y_R = C_R->y;
  double vx_L = C_L->vx;
  double vx = C->vx; 
  double vx_R = C_R->vx;
  double vy_L = C_L->vy;
  double vy = C->vy; 
  double vy_R = C_R->vy;
  double f_L = U_L->f;
  double f = U->f;
  double f_R = U_R->f;
  double Ex_L = U_L->Ex;
  double Ex = U->Ex;
  double Ex_R = U_R->Ex;
  double Ey_L = U_L->Ey;
  double Ey = U->Ey;
  double Ey_R = U_R->Ey;
  double q = P->q;
  double m = P->m;

  left_reconstruction->reconstruction_f = (f - (0.5 * (fmax(0.0, fmin((f - f_L), (f_R - f))) + fmin(0.0, fmax((f - f_L),
    (f_R - f))))));
  left_reconstruction->reconstruction_Ex = (Ex - (0.5 * (fmax(0.0, fmin((Ex - Ex_L), (Ex_R - Ex))) + fmin(0.0, fmax((Ex
    - Ex_L), (Ex_R - Ex))))));
  left_reconstruction->reconstruction_Ey = (Ey - (0.5 * (fmax(0.0, fmin((Ey - Ey_L), (Ey_R - Ey))) + fmin(0.0, fmax((Ey
    - Ey_L), (Ey_R - Ey))))));
}

static inline void
es_vlasov_2x2v_minmod_x_right_reconstruction(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C,
  const es_vlasov_2x2v_coordinates *C_R, const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U, const es_vlasov_2x2v_state *U_R,
  const es_vlasov_2x2v_parameters *P, es_vlasov_2x2v_minmod_reconstruction *right_reconstruction)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y = C->y; 
  double y_R = C_R->y;
  double vx_L = C_L->vx;
  double vx = C->vx; 
  double vx_R = C_R->vx;
  double vy_L = C_L->vy;
  double vy = C->vy; 
  double vy_R = C_R->vy;
  double f_L = U_L->f;
  double f = U->f;
  double f_R = U_R->f;
  double Ex_L = U_L->Ex;
  double Ex = U->Ex;
  double Ex_R = U_R->Ex;
  double Ey_L = U_L->Ey;
  double Ey = U->Ey;
  double Ey_R = U_R->Ey;
  double q = P->q;
  double m = P->m;

  right_reconstruction->reconstruction_f = (f + (0.5 * (fmax(0.0, fmin((f - f_L), (f_R - f))) + fmin(0.0, fmax((f -
    f_L), (f_R - f))))));
  right_reconstruction->reconstruction_Ex = (Ex + (0.5 * (fmax(0.0, fmin((Ex - Ex_L), (Ex_R - Ex))) + fmin(0.0, fmax((Ex
    - Ex_L), (Ex_R - Ex))))));
  right_reconstruction->reconstruction_Ey = (Ey + (0.5 * (fmax(0.0, fmin((Ey - Ey_L), (Ey_R - Ey))) + fmin(0.0, fmax((Ey
    - Ey_L), (Ey_R - Ey))))));
}

static inline void
es_vlasov_2x2v_minmod_y_right_reconstruction(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C,
  const es_vlasov_2x2v_coordinates *C_R, const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U, const es_vlasov_2x2v_state *U_R,
  const es_vlasov_2x2v_parameters *P, es_vlasov_2x2v_minmod_reconstruction *right_reconstruction)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y = C->y; 
  double y_R = C_R->y;
  double vx_L = C_L->vx;
  double vx = C->vx; 
  double vx_R = C_R->vx;
  double vy_L = C_L->vy;
  double vy = C->vy; 
  double vy_R = C_R->vy;
  double f_L = U_L->f;
  double f = U->f;
  double f_R = U_R->f;
  double Ex_L = U_L->Ex;
  double Ex = U->Ex;
  double Ex_R = U_R->Ex;
  double Ey_L = U_L->Ey;
  double Ey = U->Ey;
  double Ey_R = U_R->Ey;
  double q = P->q;
  double m = P->m;

  right_reconstruction->reconstruction_f = (f + (0.5 * (fmax(0.0, fmin((f - f_L), (f_R - f))) + fmin(0.0, fmax((f -
    f_L), (f_R - f))))));
  right_reconstruction->reconstruction_Ex = (Ex + (0.5 * (fmax(0.0, fmin((Ex - Ex_L), (Ex_R - Ex))) + fmin(0.0, fmax((Ex
    - Ex_L), (Ex_R - Ex))))));
  right_reconstruction->reconstruction_Ey = (Ey + (0.5 * (fmax(0.0, fmin((Ey - Ey_L), (Ey_R - Ey))) + fmin(0.0, fmax((Ey
    - Ey_L), (Ey_R - Ey))))));
}

static inline void
es_vlasov_2x2v_minmod_vx_right_reconstruction(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C,
  const es_vlasov_2x2v_coordinates *C_R, const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U, const es_vlasov_2x2v_state *U_R,
  const es_vlasov_2x2v_parameters *P, es_vlasov_2x2v_minmod_reconstruction *right_reconstruction)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y = C->y; 
  double y_R = C_R->y;
  double vx_L = C_L->vx;
  double vx = C->vx; 
  double vx_R = C_R->vx;
  double vy_L = C_L->vy;
  double vy = C->vy; 
  double vy_R = C_R->vy;
  double f_L = U_L->f;
  double f = U->f;
  double f_R = U_R->f;
  double Ex_L = U_L->Ex;
  double Ex = U->Ex;
  double Ex_R = U_R->Ex;
  double Ey_L = U_L->Ey;
  double Ey = U->Ey;
  double Ey_R = U_R->Ey;
  double q = P->q;
  double m = P->m;

  right_reconstruction->reconstruction_f = (f + (0.5 * (fmax(0.0, fmin((f - f_L), (f_R - f))) + fmin(0.0, fmax((f -
    f_L), (f_R - f))))));
  right_reconstruction->reconstruction_Ex = (Ex + (0.5 * (fmax(0.0, fmin((Ex - Ex_L), (Ex_R - Ex))) + fmin(0.0, fmax((Ex
    - Ex_L), (Ex_R - Ex))))));
  right_reconstruction->reconstruction_Ey = (Ey + (0.5 * (fmax(0.0, fmin((Ey - Ey_L), (Ey_R - Ey))) + fmin(0.0, fmax((Ey
    - Ey_L), (Ey_R - Ey))))));
}

static inline void
es_vlasov_2x2v_minmod_vy_right_reconstruction(const es_vlasov_2x2v_coordinates *C_L, const es_vlasov_2x2v_coordinates *C,
  const es_vlasov_2x2v_coordinates *C_R, const es_vlasov_2x2v_state *U_L, const es_vlasov_2x2v_state *U, const es_vlasov_2x2v_state *U_R,
  const es_vlasov_2x2v_parameters *P, es_vlasov_2x2v_minmod_reconstruction *right_reconstruction)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y = C->y; 
  double y_R = C_R->y;
  double vx_L = C_L->vx;
  double vx = C->vx; 
  double vx_R = C_R->vx;
  double vy_L = C_L->vy;
  double vy = C->vy; 
  double vy_R = C_R->vy;
  double f_L = U_L->f;
  double f = U->f;
  double f_R = U_R->f;
  double Ex_L = U_L->Ex;
  double Ex = U->Ex;
  double Ex_R = U_R->Ex;
  double Ey_L = U_L->Ey;
  double Ey = U->Ey;
  double Ey_R = U_R->Ey;
  double q = P->q;
  double m = P->m;

  right_reconstruction->reconstruction_f = (f + (0.5 * (fmax(0.0, fmin((f - f_L), (f_R - f))) + fmin(0.0, fmax((f -
    f_L), (f_R - f))))));
  right_reconstruction->reconstruction_Ex = (Ex + (0.5 * (fmax(0.0, fmin((Ex - Ex_L), (Ex_R - Ex))) + fmin(0.0, fmax((Ex
    - Ex_L), (Ex_R - Ex))))));
  right_reconstruction->reconstruction_Ey = (Ey + (0.5 * (fmax(0.0, fmin((Ey - Ey_L), (Ey_R - Ey))) + fmin(0.0, fmax((Ey
    - Ey_L), (Ey_R - Ey))))));
}

static inline es_vlasov_2x2v_minmod_reconstruction_4D
create_left_reconstruction()
{
  es_vlasov_2x2v_minmod_reconstruction_4D left_reconstruction;

  left_reconstruction.x_reconstruction = es_vlasov_2x2v_minmod_x_left_reconstruction;
  left_reconstruction.y_reconstruction = es_vlasov_2x2v_minmod_y_left_reconstruction;
  left_reconstruction.vx_reconstruction = es_vlasov_2x2v_minmod_vx_left_reconstruction;
  left_reconstruction.vy_reconstruction = es_vlasov_2x2v_minmod_vy_left_reconstruction;

  return left_reconstruction;
}

static inline es_vlasov_2x2v_minmod_reconstruction_4D
create_right_reconstruction()
{
  es_vlasov_2x2v_minmod_reconstruction_4D right_reconstruction;

  right_reconstruction.x_reconstruction = es_vlasov_2x2v_minmod_x_right_reconstruction;
  right_reconstruction.y_reconstruction = es_vlasov_2x2v_minmod_y_right_reconstruction;
  right_reconstruction.vx_reconstruction = es_vlasov_2x2v_minmod_vx_right_reconstruction;
  right_reconstruction.vy_reconstruction = es_vlasov_2x2v_minmod_vy_right_reconstruction;

  return right_reconstruction;
}

static inline bool
es_vlasov_2x2v_minmod_x_left_reconstruction_consistent(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_state *U,
const es_vlasov_2x2v_parameters *P)
{
  es_vlasov_2x2v_minmod_reconstruction left_reconstruction;
  es_vlasov_2x2v_minmod_x_left_reconstruction(C, C, C, U, U, U, P, &left_reconstruction);

  double f_left_reconstruction = left_reconstruction.reconstruction_f;
  double f = U->f;
  double Ex_left_reconstruction = left_reconstruction.reconstruction_Ex;
  double Ex = U->Ex;
  double Ey_left_reconstruction = left_reconstruction.reconstruction_Ey;
  double Ey = U->Ey;

  return ((fabs(f_left_reconstruction - f) < 1.0e-8) && (fabs(Ex_left_reconstruction - Ex) < 1.0e-8) &&
    (fabs(Ey_left_reconstruction - Ey) < 1.0e-8));
}

static inline bool
es_vlasov_2x2v_minmod_y_left_reconstruction_consistent(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_state *U,
const es_vlasov_2x2v_parameters *P)
{
  es_vlasov_2x2v_minmod_reconstruction left_reconstruction;
  es_vlasov_2x2v_minmod_y_left_reconstruction(C, C, C, U, U, U, P, &left_reconstruction);

  double f_left_reconstruction = left_reconstruction.reconstruction_f;
  double f = U->f;
  double Ex_left_reconstruction = left_reconstruction.reconstruction_Ex;
  double Ex = U->Ex;
  double Ey_left_reconstruction = left_reconstruction.reconstruction_Ey;
  double Ey = U->Ey;

  return ((fabs(f_left_reconstruction - f) < 1.0e-8) && (fabs(Ex_left_reconstruction - Ex) < 1.0e-8) &&
    (fabs(Ey_left_reconstruction - Ey) < 1.0e-8));
}

static inline bool
es_vlasov_2x2v_minmod_vx_left_reconstruction_consistent(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_state *U,
const es_vlasov_2x2v_parameters *P)
{
  es_vlasov_2x2v_minmod_reconstruction left_reconstruction;
  es_vlasov_2x2v_minmod_vx_left_reconstruction(C, C, C, U, U, U, P, &left_reconstruction);

  double f_left_reconstruction = left_reconstruction.reconstruction_f;
  double f = U->f;
  double Ex_left_reconstruction = left_reconstruction.reconstruction_Ex;
  double Ex = U->Ex;
  double Ey_left_reconstruction = left_reconstruction.reconstruction_Ey;
  double Ey = U->Ey;

  return ((fabs(f_left_reconstruction - f) < 1.0e-8) && (fabs(Ex_left_reconstruction - Ex) < 1.0e-8) &&
    (fabs(Ey_left_reconstruction - Ey) < 1.0e-8));
}

static inline bool
es_vlasov_2x2v_minmod_vy_left_reconstruction_consistent(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_state *U,
const es_vlasov_2x2v_parameters *P)
{
  es_vlasov_2x2v_minmod_reconstruction left_reconstruction;
  es_vlasov_2x2v_minmod_vy_left_reconstruction(C, C, C, U, U, U, P, &left_reconstruction);

  double f_left_reconstruction = left_reconstruction.reconstruction_f;
  double f = U->f;
  double Ex_left_reconstruction = left_reconstruction.reconstruction_Ex;
  double Ex = U->Ex;
  double Ey_left_reconstruction = left_reconstruction.reconstruction_Ey;
  double Ey = U->Ey;

  return ((fabs(f_left_reconstruction - f) < 1.0e-8) && (fabs(Ex_left_reconstruction - Ex) < 1.0e-8) &&
    (fabs(Ey_left_reconstruction - Ey) < 1.0e-8));
}

static inline bool
es_vlasov_2x2v_minmod_x_right_reconstruction_consistent(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_state *U,
const es_vlasov_2x2v_parameters *P)
{
  es_vlasov_2x2v_minmod_reconstruction right_reconstruction;
  es_vlasov_2x2v_minmod_x_right_reconstruction(C, C, C, U, U, U, P, &right_reconstruction);

  double f_right_reconstruction = right_reconstruction.reconstruction_f;
  double f = U->f;
  double Ex_right_reconstruction = right_reconstruction.reconstruction_Ex;
  double Ex = U->Ex;
  double Ey_right_reconstruction = right_reconstruction.reconstruction_Ey;
  double Ey = U->Ey;

  return ((fabs(f_right_reconstruction - f) < 1.0e-8) && (fabs(Ex_right_reconstruction - Ex) < 1.0e-8) &&
    (fabs(Ey_right_reconstruction - Ey) < 1.0e-8));
}

static inline bool
es_vlasov_2x2v_minmod_y_right_reconstruction_consistent(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_state *U,
const es_vlasov_2x2v_parameters *P)
{
  es_vlasov_2x2v_minmod_reconstruction right_reconstruction;
  es_vlasov_2x2v_minmod_y_right_reconstruction(C, C, C, U, U, U, P, &right_reconstruction);

  double f_right_reconstruction = right_reconstruction.reconstruction_f;
  double f = U->f;
  double Ex_right_reconstruction = right_reconstruction.reconstruction_Ex;
  double Ex = U->Ex;
  double Ey_right_reconstruction = right_reconstruction.reconstruction_Ey;
  double Ey = U->Ey;

  return ((fabs(f_right_reconstruction - f) < 1.0e-8) && (fabs(Ex_right_reconstruction - Ex) < 1.0e-8) &&
    (fabs(Ey_right_reconstruction - Ey) < 1.0e-8));
}

static inline bool
es_vlasov_2x2v_minmod_vx_right_reconstruction_consistent(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_state *U,
const es_vlasov_2x2v_parameters *P)
{
  es_vlasov_2x2v_minmod_reconstruction right_reconstruction;
  es_vlasov_2x2v_minmod_vx_right_reconstruction(C, C, C, U, U, U, P, &right_reconstruction);

  double f_right_reconstruction = right_reconstruction.reconstruction_f;
  double f = U->f;
  double Ex_right_reconstruction = right_reconstruction.reconstruction_Ex;
  double Ex = U->Ex;
  double Ey_right_reconstruction = right_reconstruction.reconstruction_Ey;
  double Ey = U->Ey;

  return ((fabs(f_right_reconstruction - f) < 1.0e-8) && (fabs(Ex_right_reconstruction - Ex) < 1.0e-8) &&
    (fabs(Ey_right_reconstruction - Ey) < 1.0e-8));
}

static inline bool
es_vlasov_2x2v_minmod_vy_right_reconstruction_consistent(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_state *U,
const es_vlasov_2x2v_parameters *P)
{
  es_vlasov_2x2v_minmod_reconstruction right_reconstruction;
  es_vlasov_2x2v_minmod_vy_right_reconstruction(C, C, C, U, U, U, P, &right_reconstruction);

  double f_right_reconstruction = right_reconstruction.reconstruction_f;
  double f = U->f;
  double Ex_right_reconstruction = right_reconstruction.reconstruction_Ex;
  double Ex = U->Ex;
  double Ey_right_reconstruction = right_reconstruction.reconstruction_Ey;
  double Ey = U->Ey;

  return ((fabs(f_right_reconstruction - f) < 1.0e-8) && (fabs(Ex_right_reconstruction - Ex) < 1.0e-8) &&
    (fabs(Ey_right_reconstruction - Ey) < 1.0e-8));
}

typedef struct {
  double stage_f;
  double stage_Ex;
  double stage_Ey;
} es_vlasov_2x2v_ssp_rk3_stage;

typedef struct {
  es_vlasov_2x2v_ssp_rk3_stage stage1;
  es_vlasov_2x2v_ssp_rk3_stage stage2;
  es_vlasov_2x2v_ssp_rk3_stage stage3;
} es_vlasov_2x2v_ssp_rk3_stage_family;

typedef struct {
  void (*x_stage_family)(const es_vlasov_2x2v_coordinates *C0, const es_vlasov_2x2v_coordinates *C1,
    const es_vlasov_2x2v_coordinates *C2, const es_vlasov_2x2v_state *U0, const es_vlasov_2x2v_state *U1,
    const es_vlasov_2x2v_state *U2, const es_vlasov_2x2v_state *U0_RHS, const es_vlasov_2x2v_state *U1_RHS,
    const es_vlasov_2x2v_state *U2_RHS, const es_vlasov_2x2v_parameters *P, const double dt,
    es_vlasov_2x2v_ssp_rk3_stage_family *stage_family);
  void (*y_stage_family)(const es_vlasov_2x2v_coordinates *C0, const es_vlasov_2x2v_coordinates *C1,
    const es_vlasov_2x2v_coordinates *C2, const es_vlasov_2x2v_state *U0, const es_vlasov_2x2v_state *U1,
    const es_vlasov_2x2v_state *U2, const es_vlasov_2x2v_state *U0_RHS, const es_vlasov_2x2v_state *U1_RHS,
    const es_vlasov_2x2v_state *U2_RHS, const es_vlasov_2x2v_parameters *P, const double dt,
    es_vlasov_2x2v_ssp_rk3_stage_family *stage_family);
  void (*vx_stage_family)(const es_vlasov_2x2v_coordinates *C0, const es_vlasov_2x2v_coordinates *C1,
    const es_vlasov_2x2v_coordinates *C2, const es_vlasov_2x2v_state *U0, const es_vlasov_2x2v_state *U1,
    const es_vlasov_2x2v_state *U2, const es_vlasov_2x2v_state *U0_RHS, const es_vlasov_2x2v_state *U1_RHS,
    const es_vlasov_2x2v_state *U2_RHS, const es_vlasov_2x2v_parameters *P, const double dt,
    es_vlasov_2x2v_ssp_rk3_stage_family *stage_family);
  void (*vy_stage_family)(const es_vlasov_2x2v_coordinates *C0, const es_vlasov_2x2v_coordinates *C1,
    const es_vlasov_2x2v_coordinates *C2, const es_vlasov_2x2v_state *U0, const es_vlasov_2x2v_state *U1,
    const es_vlasov_2x2v_state *U2, const es_vlasov_2x2v_state *U0_RHS, const es_vlasov_2x2v_state *U1_RHS,
    const es_vlasov_2x2v_state *U2_RHS, const es_vlasov_2x2v_parameters *P, const double dt,
    es_vlasov_2x2v_ssp_rk3_stage_family *stage_family);
  void (*source_stage_family)(const es_vlasov_2x2v_coordinates *C0, const es_vlasov_2x2v_coordinates *C1,
    const es_vlasov_2x2v_coordinates *C2, const es_vlasov_2x2v_state *U0, const es_vlasov_2x2v_state *U1,
    const es_vlasov_2x2v_state *U2, const es_vlasov_2x2v_state *U0_RHS, const es_vlasov_2x2v_state *U1_RHS,
    const es_vlasov_2x2v_state *U2_RHS, const es_vlasov_2x2v_parameters *P, const double dt,
    es_vlasov_2x2v_ssp_rk3_stage_family *stage_family);
} es_vlasov_2x2v_ssp_rk3_stages_4D;

static inline void
es_vlasov_2x2v_ssp_rk3_x_stage_family(const es_vlasov_2x2v_coordinates *C0, const es_vlasov_2x2v_coordinates *C1,
  const es_vlasov_2x2v_coordinates *C2, const es_vlasov_2x2v_state *U0, const es_vlasov_2x2v_state *U1,
  const es_vlasov_2x2v_state *U2, const es_vlasov_2x2v_state *U0_RHS, const es_vlasov_2x2v_state *U1_RHS,
  const es_vlasov_2x2v_state *U2_RHS, const es_vlasov_2x2v_parameters *P, const double dt,
  es_vlasov_2x2v_ssp_rk3_stage_family *stage_family)
{
  double x0 = C0->x;
  double x1 = C1->x;
  double x2 = C2->x;
  double y0 = C0->y;
  double y1 = C1->y;
  double y2 = C2->y;
  double vx0 = C0->vx;
  double vx1 = C1->vx;
  double vx2 = C2->vx;
  double vy0 = C0->vy;
  double vy1 = C1->vy;
  double vy2 = C2->vy;
  double f0 = U0->f;
  double f1 = U1->f;
  double f2 = U2->f;
  double Ex0 = U0->Ex;
  double Ex1 = U1->Ex;
  double Ex2 = U2->Ex;
  double Ey0 = U0->Ey;
  double Ey1 = U1->Ey;
  double Ey2 = U2->Ey;
  double f0_rhs = U0_RHS->f;
  double f1_rhs = U1_RHS->f;
  double f2_rhs = U2_RHS->f;
  double Ex0_rhs = U0_RHS->Ex;
  double Ex1_rhs = U1_RHS->Ex;
  double Ex2_rhs = U2_RHS->Ex;
  double Ey0_rhs = U0_RHS->Ey;
  double Ey1_rhs = U1_RHS->Ey;
  double Ey2_rhs = U2_RHS->Ey;
  double q = P->q;
  double m = P->m;

  stage_family->stage1.stage_f = (f0 + (dt * f0_rhs));
  stage_family->stage1.stage_Ex = (Ex0 + (dt * Ex0_rhs));
  stage_family->stage1.stage_Ey = (Ey0 + (dt * Ey0_rhs));

  stage_family->stage2.stage_f = ((0.75 * f0) + (0.25 * (f1 + (dt * f1_rhs))));
  stage_family->stage2.stage_Ex = ((0.75 * Ex0) + (0.25 * (Ex1 + (dt * Ex1_rhs))));
  stage_family->stage2.stage_Ey = ((0.75 * Ey0) + (0.25 * (Ey1 + (dt * Ey1_rhs))));

  stage_family->stage3.stage_f = (((1.0 / 3.0) * f0) + ((2.0 / 3.0) * (f2 + (dt * f2_rhs))));
  stage_family->stage3.stage_Ex = (((1.0 / 3.0) * Ex0) + ((2.0 / 3.0) * (Ex2 + (dt * Ex2_rhs))));
  stage_family->stage3.stage_Ey = (((1.0 / 3.0) * Ey0) + ((2.0 / 3.0) * (Ey2 + (dt * Ey2_rhs))));
}

static inline void
es_vlasov_2x2v_ssp_rk3_y_stage_family(const es_vlasov_2x2v_coordinates *C0, const es_vlasov_2x2v_coordinates *C1,
  const es_vlasov_2x2v_coordinates *C2, const es_vlasov_2x2v_state *U0, const es_vlasov_2x2v_state *U1,
  const es_vlasov_2x2v_state *U2, const es_vlasov_2x2v_state *U0_RHS, const es_vlasov_2x2v_state *U1_RHS,
  const es_vlasov_2x2v_state *U2_RHS, const es_vlasov_2x2v_parameters *P, const double dt,
  es_vlasov_2x2v_ssp_rk3_stage_family *stage_family)
{
  double x0 = C0->x;
  double x1 = C1->x;
  double x2 = C2->x;
  double y0 = C0->y;
  double y1 = C1->y;
  double y2 = C2->y;
  double vx0 = C0->vx;
  double vx1 = C1->vx;
  double vx2 = C2->vx;
  double vy0 = C0->vy;
  double vy1 = C1->vy;
  double vy2 = C2->vy;
  double f0 = U0->f;
  double f1 = U1->f;
  double f2 = U2->f;
  double Ex0 = U0->Ex;
  double Ex1 = U1->Ex;
  double Ex2 = U2->Ex;
  double Ey0 = U0->Ey;
  double Ey1 = U1->Ey;
  double Ey2 = U2->Ey;
  double f0_rhs = U0_RHS->f;
  double f1_rhs = U1_RHS->f;
  double f2_rhs = U2_RHS->f;
  double Ex0_rhs = U0_RHS->Ex;
  double Ex1_rhs = U1_RHS->Ex;
  double Ex2_rhs = U2_RHS->Ex;
  double Ey0_rhs = U0_RHS->Ey;
  double Ey1_rhs = U1_RHS->Ey;
  double Ey2_rhs = U2_RHS->Ey;
  double q = P->q;
  double m = P->m;

  stage_family->stage1.stage_f = (f0 + (dt * f0_rhs));
  stage_family->stage1.stage_Ex = (Ex0 + (dt * Ex0_rhs));
  stage_family->stage1.stage_Ey = (Ey0 + (dt * Ey0_rhs));

  stage_family->stage2.stage_f = ((0.75 * f0) + (0.25 * (f1 + (dt * f1_rhs))));
  stage_family->stage2.stage_Ex = ((0.75 * Ex0) + (0.25 * (Ex1 + (dt * Ex1_rhs))));
  stage_family->stage2.stage_Ey = ((0.75 * Ey0) + (0.25 * (Ey1 + (dt * Ey1_rhs))));

  stage_family->stage3.stage_f = (((1.0 / 3.0) * f0) + ((2.0 / 3.0) * (f2 + (dt * f2_rhs))));
  stage_family->stage3.stage_Ex = (((1.0 / 3.0) * Ex0) + ((2.0 / 3.0) * (Ex2 + (dt * Ex2_rhs))));
  stage_family->stage3.stage_Ey = (((1.0 / 3.0) * Ey0) + ((2.0 / 3.0) * (Ey2 + (dt * Ey2_rhs))));
}

static inline void
es_vlasov_2x2v_ssp_rk3_vx_stage_family(const es_vlasov_2x2v_coordinates *C0, const es_vlasov_2x2v_coordinates *C1,
  const es_vlasov_2x2v_coordinates *C2, const es_vlasov_2x2v_state *U0, const es_vlasov_2x2v_state *U1,
  const es_vlasov_2x2v_state *U2, const es_vlasov_2x2v_state *U0_RHS, const es_vlasov_2x2v_state *U1_RHS,
  const es_vlasov_2x2v_state *U2_RHS, const es_vlasov_2x2v_parameters *P, const double dt,
  es_vlasov_2x2v_ssp_rk3_stage_family *stage_family)
{
  double x0 = C0->x;
  double x1 = C1->x;
  double x2 = C2->x;
  double y0 = C0->y;
  double y1 = C1->y;
  double y2 = C2->y;
  double vx0 = C0->vx;
  double vx1 = C1->vx;
  double vx2 = C2->vx;
  double vy0 = C0->vy;
  double vy1 = C1->vy;
  double vy2 = C2->vy;
  double f0 = U0->f;
  double f1 = U1->f;
  double f2 = U2->f;
  double Ex0 = U0->Ex;
  double Ex1 = U1->Ex;
  double Ex2 = U2->Ex;
  double Ey0 = U0->Ey;
  double Ey1 = U1->Ey;
  double Ey2 = U2->Ey;
  double f0_rhs = U0_RHS->f;
  double f1_rhs = U1_RHS->f;
  double f2_rhs = U2_RHS->f;
  double Ex0_rhs = U0_RHS->Ex;
  double Ex1_rhs = U1_RHS->Ex;
  double Ex2_rhs = U2_RHS->Ex;
  double Ey0_rhs = U0_RHS->Ey;
  double Ey1_rhs = U1_RHS->Ey;
  double Ey2_rhs = U2_RHS->Ey;
  double q = P->q;
  double m = P->m;

  stage_family->stage1.stage_f = (f0 + (dt * f0_rhs));
  stage_family->stage1.stage_Ex = (Ex0 + (dt * Ex0_rhs));
  stage_family->stage1.stage_Ey = (Ey0 + (dt * Ey0_rhs));

  stage_family->stage2.stage_f = ((0.75 * f0) + (0.25 * (f1 + (dt * f1_rhs))));
  stage_family->stage2.stage_Ex = ((0.75 * Ex0) + (0.25 * (Ex1 + (dt * Ex1_rhs))));
  stage_family->stage2.stage_Ey = ((0.75 * Ey0) + (0.25 * (Ey1 + (dt * Ey1_rhs))));

  stage_family->stage3.stage_f = (((1.0 / 3.0) * f0) + ((2.0 / 3.0) * (f2 + (dt * f2_rhs))));
  stage_family->stage3.stage_Ex = (((1.0 / 3.0) * Ex0) + ((2.0 / 3.0) * (Ex2 + (dt * Ex2_rhs))));
  stage_family->stage3.stage_Ey = (((1.0 / 3.0) * Ey0) + ((2.0 / 3.0) * (Ey2 + (dt * Ey2_rhs))));
}

static inline void
es_vlasov_2x2v_ssp_rk3_vy_stage_family(const es_vlasov_2x2v_coordinates *C0, const es_vlasov_2x2v_coordinates *C1,
  const es_vlasov_2x2v_coordinates *C2, const es_vlasov_2x2v_state *U0, const es_vlasov_2x2v_state *U1,
  const es_vlasov_2x2v_state *U2, const es_vlasov_2x2v_state *U0_RHS, const es_vlasov_2x2v_state *U1_RHS,
  const es_vlasov_2x2v_state *U2_RHS, const es_vlasov_2x2v_parameters *P, const double dt,
  es_vlasov_2x2v_ssp_rk3_stage_family *stage_family)
{
  double x0 = C0->x;
  double x1 = C1->x;
  double x2 = C2->x;
  double y0 = C0->y;
  double y1 = C1->y;
  double y2 = C2->y;
  double vx0 = C0->vx;
  double vx1 = C1->vx;
  double vx2 = C2->vx;
  double vy0 = C0->vy;
  double vy1 = C1->vy;
  double vy2 = C2->vy;
  double f0 = U0->f;
  double f1 = U1->f;
  double f2 = U2->f;
  double Ex0 = U0->Ex;
  double Ex1 = U1->Ex;
  double Ex2 = U2->Ex;
  double Ey0 = U0->Ey;
  double Ey1 = U1->Ey;
  double Ey2 = U2->Ey;
  double f0_rhs = U0_RHS->f;
  double f1_rhs = U1_RHS->f;
  double f2_rhs = U2_RHS->f;
  double Ex0_rhs = U0_RHS->Ex;
  double Ex1_rhs = U1_RHS->Ex;
  double Ex2_rhs = U2_RHS->Ex;
  double Ey0_rhs = U0_RHS->Ey;
  double Ey1_rhs = U1_RHS->Ey;
  double Ey2_rhs = U2_RHS->Ey;
  double q = P->q;
  double m = P->m;

  stage_family->stage1.stage_f = (f0 + (dt * f0_rhs));
  stage_family->stage1.stage_Ex = (Ex0 + (dt * Ex0_rhs));
  stage_family->stage1.stage_Ey = (Ey0 + (dt * Ey0_rhs));

  stage_family->stage2.stage_f = ((0.75 * f0) + (0.25 * (f1 + (dt * f1_rhs))));
  stage_family->stage2.stage_Ex = ((0.75 * Ex0) + (0.25 * (Ex1 + (dt * Ex1_rhs))));
  stage_family->stage2.stage_Ey = ((0.75 * Ey0) + (0.25 * (Ey1 + (dt * Ey1_rhs))));

  stage_family->stage3.stage_f = (((1.0 / 3.0) * f0) + ((2.0 / 3.0) * (f2 + (dt * f2_rhs))));
  stage_family->stage3.stage_Ex = (((1.0 / 3.0) * Ex0) + ((2.0 / 3.0) * (Ex2 + (dt * Ex2_rhs))));
  stage_family->stage3.stage_Ey = (((1.0 / 3.0) * Ey0) + ((2.0 / 3.0) * (Ey2 + (dt * Ey2_rhs))));
}

static inline void
es_vlasov_2x2v_ssp_rk3_source_stage_family(const es_vlasov_2x2v_coordinates *C0, const es_vlasov_2x2v_coordinates *C1,
  const es_vlasov_2x2v_coordinates *C2, const es_vlasov_2x2v_state *U0, const es_vlasov_2x2v_state *U1,
  const es_vlasov_2x2v_state *U2, const es_vlasov_2x2v_state *U0_RHS, const es_vlasov_2x2v_state *U1_RHS,
  const es_vlasov_2x2v_state *U2_RHS, const es_vlasov_2x2v_parameters *P, const double dt,
  es_vlasov_2x2v_ssp_rk3_stage_family *stage_family)
{
  double x0 = C0->x;
  double x1 = C1->x;
  double x2 = C2->x;
  double y0 = C0->y;
  double y1 = C1->y;
  double y2 = C2->y;
  double vx0 = C0->vx;
  double vx1 = C1->vx;
  double vx2 = C2->vx;
  double vy0 = C0->vy;
  double vy1 = C1->vy;
  double vy2 = C2->vy;
  double f0 = U0->f;
  double f1 = U1->f;
  double f2 = U2->f;
  double Ex0 = U0->Ex;
  double Ex1 = U1->Ex;
  double Ex2 = U2->Ex;
  double Ey0 = U0->Ey;
  double Ey1 = U1->Ey;
  double Ey2 = U2->Ey;
  double f0_rhs = U0_RHS->f;
  double f1_rhs = U1_RHS->f;
  double f2_rhs = U2_RHS->f;
  double Ex0_rhs = U0_RHS->Ex;
  double Ex1_rhs = U1_RHS->Ex;
  double Ex2_rhs = U2_RHS->Ex;
  double Ey0_rhs = U0_RHS->Ey;
  double Ey1_rhs = U1_RHS->Ey;
  double Ey2_rhs = U2_RHS->Ey;
  double q = P->q;
  double m = P->m;

  stage_family->stage1.stage_f = (f0 + (dt * f0_rhs));
  stage_family->stage1.stage_Ex = (Ex0 + (dt * Ex0_rhs));
  stage_family->stage1.stage_Ey = (Ey0 + (dt * Ey0_rhs));

  stage_family->stage2.stage_f = ((0.75 * f0) + (0.25 * (f1 + (dt * f1_rhs))));
  stage_family->stage2.stage_Ex = ((0.75 * Ex0) + (0.25 * (Ex1 + (dt * Ex1_rhs))));
  stage_family->stage2.stage_Ey = ((0.75 * Ey0) + (0.25 * (Ey1 + (dt * Ey1_rhs))));

  stage_family->stage3.stage_f = (((1.0 / 3.0) * f0) + ((2.0 / 3.0) * (f2 + (dt * f2_rhs))));
  stage_family->stage3.stage_Ex = (((1.0 / 3.0) * Ex0) + ((2.0 / 3.0) * (Ex2 + (dt * Ex2_rhs))));
  stage_family->stage3.stage_Ey = (((1.0 / 3.0) * Ey0) + ((2.0 / 3.0) * (Ey2 + (dt * Ey2_rhs))));
}

static inline es_vlasov_2x2v_ssp_rk3_stages_4D
create_stages()
{
  es_vlasov_2x2v_ssp_rk3_stages_4D stages;

  stages.x_stage_family = es_vlasov_2x2v_ssp_rk3_x_stage_family;
  stages.y_stage_family = es_vlasov_2x2v_ssp_rk3_y_stage_family;
  stages.vx_stage_family = es_vlasov_2x2v_ssp_rk3_vx_stage_family;
  stages.vy_stage_family = es_vlasov_2x2v_ssp_rk3_vy_stage_family;
  stages.source_stage_family = es_vlasov_2x2v_ssp_rk3_source_stage_family;
  
  return stages;
}

static inline bool
es_vlasov_2x2v_ssp_rk3_x_stages_consistent(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_state *U,
  const es_vlasov_2x2v_state *U_RHS, const es_vlasov_2x2v_parameters *P)
{
  es_vlasov_2x2v_ssp_rk3_stage_family stage_family;
  es_vlasov_2x2v_ssp_rk3_x_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

  double f_stage1 = stage_family.stage1.stage_f;
  double f_stage2 = stage_family.stage2.stage_f;
  double f_stage3 = stage_family.stage3.stage_f;
  double Ex_stage1 = stage_family.stage1.stage_Ex;
  double Ex_stage2 = stage_family.stage2.stage_Ex;
  double Ex_stage3 = stage_family.stage3.stage_Ex;
  double Ey_stage1 = stage_family.stage1.stage_Ey;
  double Ey_stage2 = stage_family.stage2.stage_Ey;
  double Ey_stage3 = stage_family.stage3.stage_Ey;

  double f = U->f;
  double Ex = U->Ex;
  double Ey = U->Ey;

  return ((fabs(f_stage1 - f) < 1.0e-8) && (fabs(f_stage2 - f) < 1.0e-8) && (fabs(f_stage3 - f) < 1.0e-8) &&
    (fabs(Ex_stage1 - Ex) < 1.0e-8) && (fabs(Ex_stage2 - Ex) < 1.0e-8) && (fabs(Ex_stage3 - Ex) < 1.0e-8) &&
    (fabs(Ey_stage1 - Ey) < 1.0e-8) && (fabs(Ey_stage2 - Ey) < 1.0e-8) && (fabs(Ey_stage3 - Ey) < 1.0e-8));
}

static inline bool
es_vlasov_2x2v_ssp_rk3_y_stages_consistent(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_state *U,
  const es_vlasov_2x2v_state *U_RHS, const es_vlasov_2x2v_parameters *P)
{
  es_vlasov_2x2v_ssp_rk3_stage_family stage_family;
  es_vlasov_2x2v_ssp_rk3_y_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

  double f_stage1 = stage_family.stage1.stage_f;
  double f_stage2 = stage_family.stage2.stage_f;
  double f_stage3 = stage_family.stage3.stage_f;
  double Ex_stage1 = stage_family.stage1.stage_Ex;
  double Ex_stage2 = stage_family.stage2.stage_Ex;
  double Ex_stage3 = stage_family.stage3.stage_Ex;
  double Ey_stage1 = stage_family.stage1.stage_Ey;
  double Ey_stage2 = stage_family.stage2.stage_Ey;
  double Ey_stage3 = stage_family.stage3.stage_Ey;

  double f = U->f;
  double Ex = U->Ex;
  double Ey = U->Ey;

  return ((fabs(f_stage1 - f) < 1.0e-8) && (fabs(f_stage2 - f) < 1.0e-8) && (fabs(f_stage3 - f) < 1.0e-8) &&
    (fabs(Ex_stage1 - Ex) < 1.0e-8) && (fabs(Ex_stage2 - Ex) < 1.0e-8) && (fabs(Ex_stage3 - Ex) < 1.0e-8) &&
    (fabs(Ey_stage1 - Ey) < 1.0e-8) && (fabs(Ey_stage2 - Ey) < 1.0e-8) && (fabs(Ey_stage3 - Ey) < 1.0e-8));
}

static inline bool
es_vlasov_2x2v_ssp_rk3_vx_stages_consistent(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_state *U,
  const es_vlasov_2x2v_state *U_RHS, const es_vlasov_2x2v_parameters *P)
{
  es_vlasov_2x2v_ssp_rk3_stage_family stage_family;
  es_vlasov_2x2v_ssp_rk3_vx_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

  double f_stage1 = stage_family.stage1.stage_f;
  double f_stage2 = stage_family.stage2.stage_f;
  double f_stage3 = stage_family.stage3.stage_f;
  double Ex_stage1 = stage_family.stage1.stage_Ex;
  double Ex_stage2 = stage_family.stage2.stage_Ex;
  double Ex_stage3 = stage_family.stage3.stage_Ex;
  double Ey_stage1 = stage_family.stage1.stage_Ey;
  double Ey_stage2 = stage_family.stage2.stage_Ey;
  double Ey_stage3 = stage_family.stage3.stage_Ey;

  double f = U->f;
  double Ex = U->Ex;
  double Ey = U->Ey;

  return ((fabs(f_stage1 - f) < 1.0e-8) && (fabs(f_stage2 - f) < 1.0e-8) && (fabs(f_stage3 - f) < 1.0e-8) &&
    (fabs(Ex_stage1 - Ex) < 1.0e-8) && (fabs(Ex_stage2 - Ex) < 1.0e-8) && (fabs(Ex_stage3 - Ex) < 1.0e-8) &&
    (fabs(Ey_stage1 - Ey) < 1.0e-8) && (fabs(Ey_stage2 - Ey) < 1.0e-8) && (fabs(Ey_stage3 - Ey) < 1.0e-8));
}

static inline bool
es_vlasov_2x2v_ssp_rk3_vy_stages_consistent(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_state *U,
  const es_vlasov_2x2v_state *U_RHS, const es_vlasov_2x2v_parameters *P)
{
  es_vlasov_2x2v_ssp_rk3_stage_family stage_family;
  es_vlasov_2x2v_ssp_rk3_vy_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

  double f_stage1 = stage_family.stage1.stage_f;
  double f_stage2 = stage_family.stage2.stage_f;
  double f_stage3 = stage_family.stage3.stage_f;
  double Ex_stage1 = stage_family.stage1.stage_Ex;
  double Ex_stage2 = stage_family.stage2.stage_Ex;
  double Ex_stage3 = stage_family.stage3.stage_Ex;
  double Ey_stage1 = stage_family.stage1.stage_Ey;
  double Ey_stage2 = stage_family.stage2.stage_Ey;
  double Ey_stage3 = stage_family.stage3.stage_Ey;

  double f = U->f;
  double Ex = U->Ex;
  double Ey = U->Ey;

  return ((fabs(f_stage1 - f) < 1.0e-8) && (fabs(f_stage2 - f) < 1.0e-8) && (fabs(f_stage3 - f) < 1.0e-8) &&
    (fabs(Ex_stage1 - Ex) < 1.0e-8) && (fabs(Ex_stage2 - Ex) < 1.0e-8) && (fabs(Ex_stage3 - Ex) < 1.0e-8) &&
    (fabs(Ey_stage1 - Ey) < 1.0e-8) && (fabs(Ey_stage2 - Ey) < 1.0e-8) && (fabs(Ey_stage3 - Ey) < 1.0e-8));
}

static inline bool
es_vlasov_2x2v_ssp_rk3_source_stages_consistent(const es_vlasov_2x2v_coordinates *C, const es_vlasov_2x2v_state *U,
  const es_vlasov_2x2v_state *U_RHS, const es_vlasov_2x2v_parameters *P)
{
  es_vlasov_2x2v_ssp_rk3_stage_family stage_family;
  es_vlasov_2x2v_ssp_rk3_source_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

  double f_stage1 = stage_family.stage1.stage_f;
  double f_stage2 = stage_family.stage2.stage_f;
  double f_stage3 = stage_family.stage3.stage_f;
  double Ex_stage1 = stage_family.stage1.stage_Ex;
  double Ex_stage2 = stage_family.stage2.stage_Ex;
  double Ex_stage3 = stage_family.stage3.stage_Ex;
  double Ey_stage1 = stage_family.stage1.stage_Ey;
  double Ey_stage2 = stage_family.stage2.stage_Ey;
  double Ey_stage3 = stage_family.stage3.stage_Ey;

  double f = U->f;
  double Ex = U->Ex;
  double Ey = U->Ey;

  return ((fabs(f_stage1 - f) < 1.0e-8) && (fabs(f_stage2 - f) < 1.0e-8) && (fabs(f_stage3 - f) < 1.0e-8) &&
    (fabs(Ex_stage1 - Ex) < 1.0e-8) && (fabs(Ex_stage2 - Ex) < 1.0e-8) && (fabs(Ex_stage3 - Ex) < 1.0e-8) &&
    (fabs(Ey_stage1 - Ey) < 1.0e-8) && (fabs(Ey_stage2 - Ey) < 1.0e-8) && (fabs(Ey_stage3 - Ey) < 1.0e-8));
}

int
main(int argc, char *argv[])
{
  // Insert simulation drivers here.
  
  return 0;
}
                    