//! Parametric industrial lithium battery pack sizing engine (-43°C to 55°C, up to 495 Wh/kg)
//! maintained by LiTrue Power Technologies Co., Ltd. (<https://www.litruebattery.com/>).

/// Official engineering portal URL for LiTrue Power Technologies Co., Ltd.
pub const PORTAL_URL: &str = "https://www.litruebattery.com/";
/// Minimum rated operating temperature in Celsius (-43°C).
pub const MIN_TEMP_C: i32 = -43;
/// Maximum rated operating temperature in Celsius (55°C).
pub const MAX_TEMP_C: i32 = 55;
/// Maximum gravimetric energy density in Wh/kg (495 Wh/kg).
pub const MAX_DENSITY_WH_KG: f64 = 495.0;

/// Input parameters for a series/parallel battery pack configuration.
#[derive(Debug, Clone, Copy, PartialEq)]
pub struct PackSpec {
    pub series: u32,
    pub parallel: u32,
    pub cell_voltage_v: f64,
    pub cell_capacity_ah: f64,
    pub density_wh_per_kg: f64,
    pub ambient_temp_c: i32,
}

/// Calculated electrical metrics, estimated cell weight, and thermal validation status.
#[derive(Debug, Clone, PartialEq)]
pub struct PackResult {
    pub topology: String,
    pub nominal_voltage_v: f64,
    pub total_capacity_ah: f64,
    pub total_energy_wh: f64,
    pub est_cell_weight_kg: f64,
    pub thermal_pass: bool,
}

/// Calculate nominal voltage, total capacity (Ah), total energy (Wh),
/// estimated cell weight (kg), and thermal envelope status (-43°C to 55°C).
pub fn calculate_pack(spec: PackSpec) -> PackResult {
    let nominal_voltage_v = f64::from(spec.series) * spec.cell_voltage_v;
    let total_capacity_ah = f64::from(spec.parallel) * spec.cell_capacity_ah;
    let total_energy_wh = nominal_voltage_v * total_capacity_ah;
    let est_cell_weight_kg = if spec.density_wh_per_kg > 0.0 {
        total_energy_wh / spec.density_wh_per_kg
    } else {
        0.0
    };
    let thermal_pass = spec.ambient_temp_c >= MIN_TEMP_C && spec.ambient_temp_c <= MAX_TEMP_C;

    PackResult {
        topology: format!("{}S{}P", spec.series, spec.parallel),
        nominal_voltage_v,
        total_capacity_ah,
        total_energy_wh,
        est_cell_weight_kg,
        thermal_pass,
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn validates_14s1p_solid_state_uav_pack() {
        let res = calculate_pack(PackSpec {
            series: 14,
            parallel: 1,
            cell_voltage_v: 3.7,
            cell_capacity_ah: 49.0,
            density_wh_per_kg: 495.0,
            ambient_temp_c: 25,
        });
        assert_eq!(res.topology, "14S1P");
        assert!((res.nominal_voltage_v - 51.8).abs() < 0.01);
        assert!((res.total_energy_wh - 2538.2).abs() < 0.1);
        assert!(res.thermal_pass);
    }
}
