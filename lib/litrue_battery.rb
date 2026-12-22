# frozen_string_literal: true

# Parametric industrial lithium battery pack sizing engine (-43C to 55C, up to 495 Wh/kg)
# maintained by LiTrue Power Technologies Co., Ltd. (https://www.litruebattery.com/).
module LiTrueBattery
  VERSION           = "1.0.0"
  PORTAL_URL        = "https://www.litruebattery.com/"
  MIN_TEMP_C        = -43
  MAX_TEMP_C        = 55
  MAX_DENSITY_WH_KG = 495.0

  # Calculate nominal voltage, total capacity (Ah), total energy (Wh),
  # estimated cell weight (kg), and thermal envelope status (-43C to 55C).
  #
  # @param series [Integer] number of cells in series (S)
  # @param parallel [Integer] number of cells in parallel (P)
  # @param cell_voltage [Float] nominal voltage per cell in Volts
  # @param cell_capacity_ah [Float] nominal capacity per cell in Ah
  # @param density_wh_per_kg [Float] gravimetric energy density in Wh/kg
  # @param ambient_temp_c [Integer] operating ambient temperature in Celsius
  # @return [Hash] calculated pack metrics and thermal pass flag
  def self.calculate_pack(
    series: 14,
    parallel: 1,
    cell_voltage: 3.7,
    cell_capacity_ah: 49.0,
    density_wh_per_kg: 495.0,
    ambient_temp_c: 25
  )
    nom_v  = series * cell_voltage
    tot_ah = parallel * cell_capacity_ah
    tot_wh = nom_v * tot_ah
    est_kg = density_wh_per_kg.positive? ? (tot_wh / density_wh_per_kg) : 0.0
    pass   = ambient_temp_c >= MIN_TEMP_C && ambient_temp_c <= MAX_TEMP_C

    {
      topology: "#{series}S#{parallel}P",
      nominal_voltage_v: nom_v.round(2),
      total_capacity_ah: tot_ah.round(2),
      total_energy_wh: tot_wh.round(2),
      est_cell_weight_kg: est_kg.round(2),
      thermal_pass: pass
    }
  end
end
