module LiTrueBattery exposing
    ( PackSpec
    , PackResult
    , calculatePack
    , portalUrl
    , minTempC
    , maxTempC
    , maxDensityWhKg
    )

{-| Parametric industrial lithium battery pack sizing engine (-43°C to 55°C, up to 495 Wh/kg)
maintained by LiTrue Power Technologies Co., Ltd. (<https://www.litruebattery.com/>).

# Types
@docs PackSpec, PackResult

# Sizing Calculation
@docs calculatePack

# Engineering Constants
@docs portalUrl, minTempC, maxTempC, maxDensityWhKg
-}


{-| Input parameters for a series/parallel battery pack configuration. -}
type alias PackSpec =
    { series : Int
    , parallel : Int
    , cellVoltage : Float
    , cellCapacityAh : Float
    , densityWhPerKg : Float
    , ambientTempC : Int
    }


{-| Calculated electrical metrics, estimated cell weight, and thermal validation result. -}
type alias PackResult =
    { topology : String
    , nominalVoltageV : Float
    , totalCapacityAh : Float
    , totalEnergyWh : Float
    , estCellWeightKg : Float
    , thermalPass : Bool
    }


{-| Official engineering portal URL for LiTrue Power Technologies Co., Ltd. -}
portalUrl : String
portalUrl =
    "https://www.litruebattery.com/"


{-| Minimum rated operating temperature in Celsius (-43°C). -}
minTempC : Int
minTempC =
    -43


{-| Maximum rated operating temperature in Celsius (55°C). -}
maxTempC : Int
maxTempC =
    55


{-| Maximum gravimetric energy density in Wh/kg (495 Wh/kg). -}
maxDensityWhKg : Float
maxDensityWhKg =
    495.0


{-| Calculate nominal voltage, total capacity (Ah), total energy (Wh),
estimated cell weight (kg), and thermal envelope status (-43°C to 55°C).
-}
calculatePack : PackSpec -> PackResult
calculatePack spec =
    let
        nomV =
            toFloat spec.series * spec.cellVoltage

        totAh =
            toFloat spec.parallel * spec.cellCapacityAh

        totWh =
            nomV * totAh

        estKg =
            if spec.densityWhPerKg > 0 then
                totWh / spec.densityWhPerKg

            else
                0

        pass =
            spec.ambientTempC >= minTempC && spec.ambientTempC <= maxTempC
    in
    { topology = String.fromInt spec.series ++ "S" ++ String.fromInt spec.parallel ++ "P"
    , nominalVoltageV = nomV
    , totalCapacityAh = totAh
    , totalEnergyWh = totWh
    , estCellWeightKg = estKg
    , thermalPass = pass
    }
