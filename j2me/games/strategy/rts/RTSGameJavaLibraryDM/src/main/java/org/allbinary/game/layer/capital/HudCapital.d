/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify
module org_allbinary_game_layer_capital_HudCapital;

import jall;
static import org_allbinary_game_ag_layer_hud_basic_NumberStringHud;
static import org_allbinary_game_layer_capital_Capital;

class HudCapital : org_allbinary_game_layer_capital_Capital.Capital
{
    alias NumberStringHud = org_allbinary_game_ag_layer_hud_basic_NumberStringHud.NumberStringHud;
    alias Capital = org_allbinary_game_layer_capital_Capital.Capital;
    private NumberStringHud capitalGraphic;
    static if (__traits(hasMember, org_allbinary_game_layer_capital_Capital.Capital, "removeMoney") && __traits(getOverloads, org_allbinary_game_layer_capital_Capital.Capital, "removeMoney").length > 0) alias removeMoney = org_allbinary_game_layer_capital_Capital.Capital.removeMoney;
    static if (__traits(hasMember, org_allbinary_game_layer_capital_Capital.Capital, "getTotalMoney") && __traits(getOverloads, org_allbinary_game_layer_capital_Capital.Capital, "getTotalMoney").length > 0) alias getTotalMoney = org_allbinary_game_layer_capital_Capital.Capital.getTotalMoney;
    static if (__traits(hasMember, org_allbinary_game_layer_capital_Capital.Capital, "addMoney") && __traits(getOverloads, org_allbinary_game_layer_capital_Capital.Capital, "addMoney").length > 0) alias addMoney = org_allbinary_game_layer_capital_Capital.Capital.addMoney;
    

    this(NumberStringHud moneyGraphic)
    {
        this.capitalGraphic = moneyGraphic;
    }
    

    override void removeMoney(int points)
    {
        super.removeMoney(points);
        this.capitalGraphic.reduce(points);
    }
    

    override int getTotalMoney()
    {
        return this.capitalGraphic.get();
    }
    

    override void addMoney(int points)
    {
        super.addMoney(points);
        this.capitalGraphic.add(points);
    }
}

