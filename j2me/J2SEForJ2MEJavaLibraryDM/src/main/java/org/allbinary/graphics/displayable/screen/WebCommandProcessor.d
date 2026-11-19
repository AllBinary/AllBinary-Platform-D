/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2022 AllBinary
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
module org_allbinary_graphics_displayable_screen_WebCommandProcessor;

import jall;
static import java_awt_Desktop;
static import java_net_URI;
static import javax_microedition_lcdui_Canvas;
static import javax_microedition_lcdui_Command;
static import javax_microedition_lcdui_CommandListener;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_graphics_displayable_screen_AboutCommandProcessor;

class WebCommandProcessor : JObjectBase
{
    alias Desktop = java_awt_Desktop.Desktop;
    alias URI = java_net_URI.URI;
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias Command = javax_microedition_lcdui_Command.Command;
    alias CommandListener = javax_microedition_lcdui_CommandListener.CommandListener;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias AboutCommandProcessor = org_allbinary_graphics_displayable_screen_AboutCommandProcessor.AboutCommandProcessor;
    LogUtil logUtil;
    private AboutCommandProcessor aboutCommandProcessor;
    BasicArrayList list;
    private static __gshared WebCommandProcessor jcell_instance;
    private static ref WebCommandProcessor instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new WebCommandProcessor();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_WebCommandProcessor()
{
    this.logUtil = LogUtil.getInstance();
    this.aboutCommandProcessor = AboutCommandProcessor.getInstance();
    this.list = new BasicArrayListD();
}

this()
{
    this.jfields_WebCommandProcessor();
}
    

    static WebCommandProcessor getInstance()
    {
        return WebCommandProcessor.instance;
    }
    

    void process(CommandListener midletCommandListener, Command command, Canvas canvas)
    {
        try {
            if (Desktop.isDesktopSupported() && Desktop.getDesktop().isSupported(Desktop.Action.BROWSE)) {
                Desktop.getDesktop().browse(new URI(jstringOf(this.list.removeAt(0))));
            }
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.PROCESS, e);
        }
    }
}

