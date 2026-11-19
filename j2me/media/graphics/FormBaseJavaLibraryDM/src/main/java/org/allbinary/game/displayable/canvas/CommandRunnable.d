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
module org_allbinary_game_displayable_canvas_CommandRunnable;

import jall;
static import javax_microedition_lcdui_Command;
static import javax_microedition_lcdui_CommandListener;
static import org_allbinary_graphics_displayable_MyCanvas;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_game_displayable_canvas_CommandFormInputProcessor;

class CommandRunnable : JObjectBase, Runnable
{
    alias Command = javax_microedition_lcdui_Command.Command;
    alias CommandListener = javax_microedition_lcdui_CommandListener.CommandListener;
    alias MyCanvas = org_allbinary_graphics_displayable_MyCanvas.MyCanvas;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias CommandFormInputProcessor = org_allbinary_game_displayable_canvas_CommandFormInputProcessor.CommandFormInputProcessor;
    LogUtil logUtil;
    CommonStrings commonStrings;
    private CommandFormInputProcessor commandFormInputProcessor;
    private Command command;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CommandRunnable()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
}
    

    this(CommandFormInputProcessor commandFormInputProcessor, Command command)
    {
        this.jfields_CommandRunnable();
        this.commandFormInputProcessor = commandFormInputProcessor;
        this.command = command;
    }
    

    void run()
    {
        try {
            this.logUtil.putF(this.commonStrings.START_RUNNABLE, this, this.commonStrings.RUN);
            MyCanvas canvas = this.commandFormInputProcessor.getCanvas();
            CommandListener commandListener = canvas.getCustomCommandListener();
            commandListener.commandAction(this.command, canvas);
            this.logUtil.putF(this.commonStrings.END_RUNNABLE, this, this.commonStrings.RUN);
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e);
        }
    }
}

