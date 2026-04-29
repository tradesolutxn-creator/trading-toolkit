//+------------------------------------------------------------------+
//|                                              RiskManager.mqh     |
//|                                  Copyright 2026, Trade Solutxn   |
//|                                       https://tradesolutxn.com   |
//+------------------------------------------------------------------+
#property copyright "Copyright 2026, Trade Solutxn"
#property link      "https://tradesolutxn.com"
#property strict

/*
   Professional Lot Size Calculation based on Risk Percentage.
   Demonstrates use of account equity and market volatility.
*/

class CRiskManager {
public:
    double CalculateLotSize(double SL_points, double riskPercent) {
        double balance = AccountInfoDouble(ACCOUNT_EQUITY);
        double tickValue = SymbolInfoDouble(_Symbol, SYMBOL_TRADE_TICK_VALUE);
        double tickSize = SymbolInfoDouble(_Symbol, SYMBOL_TRADE_TICK_SIZE);
        
        if(SL_points <= 0 || riskPercent <= 0) return 0;

        double riskAmount = balance * (riskPercent / 100.0);
        double lotStep = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_STEP);
        
        double rawLots = riskAmount / (SL_points * tickValue / tickSize);
        double finalLots = MathFloor(rawLots / lotStep) * lotStep;
        
        return finalLots;
    }
};
