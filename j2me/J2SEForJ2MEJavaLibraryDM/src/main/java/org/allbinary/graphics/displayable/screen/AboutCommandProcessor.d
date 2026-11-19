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
module org_allbinary_graphics_displayable_screen_AboutCommandProcessor;

import jall;
static import javax_microedition_lcdui_Canvas;
static import javax_microedition_lcdui_Command;
static import javax_microedition_lcdui_CommandListener;

class AboutCommandProcessor : JObjectBase
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias Command = javax_microedition_lcdui_Command.Command;
    alias CommandListener = javax_microedition_lcdui_CommandListener.CommandListener;
    private static __gshared AboutCommandProcessor jcell_instance;
    private static ref AboutCommandProcessor instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new AboutCommandProcessor();
}
    

    static AboutCommandProcessor getInstance()
    {
        return AboutCommandProcessor.instance;
    }
    

    void process(CommandListener midletCommandListener, Command command, Canvas canvas)
    {
        midletCommandListener.commandAction(command, canvas);
    }
}

