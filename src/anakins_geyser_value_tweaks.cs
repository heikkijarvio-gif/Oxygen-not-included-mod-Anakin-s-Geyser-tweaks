using System.Collections.Generic;
using HarmonyLib;
using KMod;

namespace AnakinsGeyserTweaks
{
    public sealed class Mod : UserMod2 { }

    [HarmonyPatch(typeof(GeyserGenericConfig), "GenerateConfigs")]
    internal static class GeyserValues
    {
        private static void Postfix(List<GeyserGenericConfig.GeyserPrefabParams> __result)
        {
            foreach (var config in __result)
            {
                var geyser = config.geyserType;
                switch (geyser.id)
                {
                    case "oil_drip": Output(geyser, 363.15f, 1436.79f, 2624.24f); break;
                    case "hot_po2": Output(geyser, 1173.15f, 200f, 400f); break;
                    case "slimy_po2": Output(geyser, 333.15f, 200f, 400f); break;
                    case "chlorine_gas": Output(geyser, 5000f, 73.7696f, 147.5391f); break;
                    case "chlorine_gas_cool": Output(geyser, 240.15f, 400f, 800f); break;
                    case "hot_co2": Output(geyser, 773.15f, 410.4282f, 820.8563f); break;
                    case "liquid_co2": Output(geyser, 218f, 838.8791f, 1677.7582f); break;
                    default: continue;
                }

                geyser.minIterationLength = 60f;
                geyser.maxIterationLength = 1140f;
                geyser.minIterationPercent = 0.1f;
                geyser.maxIterationPercent = 0.9f;
                geyser.minYearLength = 15000f;
                geyser.maxYearLength = 135000f;
                geyser.minYearPercent = 0.4f;
                geyser.maxYearPercent = 0.8f;

                if (geyser.id == "oil_drip")
                {
                    geyser.minIterationLength = geyser.maxIterationLength = 600f;
                    geyser.minIterationPercent = geyser.maxIterationPercent = 1f;
                    geyser.minYearLength = 300f;
                    geyser.maxYearLength = 360f;
                    geyser.minYearPercent = 0.7f;
                }
                else if (geyser.id == "slimy_po2")
                {
                    geyser.minIterationLength = geyser.minYearLength = 2700f;
                    geyser.maxIterationLength = geyser.maxYearLength = 3300f;
                    geyser.minIterationPercent = 0.005f;
                    geyser.maxIterationPercent = 0.01f;
                }
            }
        }

        private static void Output(GeyserConfigurator.GeyserType geyser, float temperature, float min, float max)
        {
            geyser.temperature = temperature;
            geyser.minRatePerCycle = min;
            geyser.maxRatePerCycle = max;
        }
    }
}
