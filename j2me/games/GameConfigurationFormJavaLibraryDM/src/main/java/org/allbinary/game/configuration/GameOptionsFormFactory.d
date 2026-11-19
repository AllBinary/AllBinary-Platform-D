/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
module org_allbinary_game_configuration_GameOptionsFormFactory;

import jall;
static import javax_microedition_lcdui_CommandListener;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_displayable_screen_CommandForm;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_game_configuration_GameOptionsForm;

class GameOptionsFormFactory : JObjectBase
{
    alias CommandListener = javax_microedition_lcdui_CommandListener.CommandListener;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias CommandForm = org_allbinary_graphics_displayable_screen_CommandForm.CommandForm;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias GameOptionsForm = org_allbinary_game_configuration_GameOptionsForm.GameOptionsForm;
    LogUtil logUtil;
    private static __gshared GameOptionsFormFactory jcell_instance;
    private static ref GameOptionsFormFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GameOptionsFormFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GameOptionsFormFactory()
{
    this.logUtil = LogUtil.getInstance();
}
    

    this()
    {
        this.jfields_GameOptionsFormFactory();
    }
    

    static GameOptionsFormFactory getInstance()
    {
        return GameOptionsFormFactory.instance;
    }
    

    CommandForm init_(CommandListener commandListener, string title, BasicColor backgrounBasicColor, BasicColor foregroundBasicColor)
    {
        try {
            return new GameOptionsForm(commandListener, title, backgrounBasicColor, foregroundBasicColor);
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.INIT, e);
            return CommandForm.getNullCommandForm();
        }
        return null;
    }
}

