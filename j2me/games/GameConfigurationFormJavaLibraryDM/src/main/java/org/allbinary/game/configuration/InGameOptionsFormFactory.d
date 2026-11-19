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
module org_allbinary_game_configuration_InGameOptionsFormFactory;

import jall;
static import javax_microedition_lcdui_CommandListener;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_displayable_screen_CommandForm;
static import org_allbinary_init_Init;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_game_configuration_InGameOptionsForm;

class InGameOptionsFormFactory : JObjectBase
{
    alias CommandListener = javax_microedition_lcdui_CommandListener.CommandListener;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias CommandForm = org_allbinary_graphics_displayable_screen_CommandForm.CommandForm;
    alias Init = org_allbinary_init_Init.Init;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias InGameOptionsForm = org_allbinary_game_configuration_InGameOptionsForm.InGameOptionsForm;
    LogUtil logUtil;
    private CommandForm SINGLETON;
    private static __gshared JObject jcell_instance;
    private static ref JObject instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = NullUtil.getInstance().NULL_OBJECT;
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_InGameOptionsFormFactory()
{
    this.logUtil = LogUtil.getInstance();
    this.SINGLETON = CommandForm.getNullCommandForm();
}

this()
{
    this.jfields_InGameOptionsFormFactory();
}
    

    static InGameOptionsFormFactory getInstance()
    {
        if (InGameOptionsFormFactory.instance is NullUtil.getInstance().NULL_OBJECT) {
            InGameOptionsFormFactory.instance = new InGameOptionsFormFactory();
        }
        return jcast!(InGameOptionsFormFactory)(InGameOptionsFormFactory.instance);
    }
    

    void init_(CommandListener commandListener, Init initInterface, string title, BasicColor backgrounBasicColor, BasicColor foregroundBasicColor)
    {
        try {
            if (this.SINGLETON is CommandForm.getNullCommandForm()) {
                initInterface.init_();
                this.SINGLETON = new InGameOptionsForm(commandListener, title, backgrounBasicColor, foregroundBasicColor);
            }
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.INIT, e);
        }
    }
    

    CommandForm get()
    {
        return this.SINGLETON;
    }
}

