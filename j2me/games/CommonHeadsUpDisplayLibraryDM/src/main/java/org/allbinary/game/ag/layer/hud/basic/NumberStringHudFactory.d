/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
module org_allbinary_game_ag_layer_hud_basic_NumberStringHudFactory;

import jall;
static import org_allbinary_game_graphics_hud_BasicHudFactory;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_game_ag_layer_hud_basic_NumberStringHud;

class NumberStringHudFactory : JObjectBase
{
    alias BasicHudFactory = org_allbinary_game_graphics_hud_BasicHudFactory.BasicHudFactory;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias NumberStringHud = org_allbinary_game_ag_layer_hud_basic_NumberStringHud.NumberStringHud;
    NumberStringHud NULL_NUMBER_STRING_HUD;
    private static __gshared JObject jcell_instance;
    private static ref JObject instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = NullUtil.getInstance();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_NumberStringHudFactory()
{
    this.NULL_NUMBER_STRING_HUD = this.createHud();
}

this()
{
    this.jfields_NumberStringHudFactory();
}
    

    static NumberStringHudFactory getInstance()
    {
        if (NumberStringHudFactory.instance is NullUtil.getInstance()) {
            NumberStringHudFactory.instance = new NumberStringHudFactory();
        }
        return jcast!(NumberStringHudFactory)(NumberStringHudFactory.instance);
    }
    

    NumberStringHud createHud()
    {
        try {
            return new NumberStringHud(StringUtil.getInstance().EMPTY_STRING, 9, BasicHudFactory.getInstance().ABSOLUTE, 1, 0, BasicColorFactory.getInstance().NULL_COLOR);
        } catch (JException e) {
            LogUtil logUtil = LogUtil.getInstance();
            CommonStrings commonStrings = CommonStrings.getInstance();
            logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
            throw jthrowable(new JRuntimeException());
        }
        return null;
    }
}

