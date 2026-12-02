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
module org_allbinary_graphics_displayable_screen_CommandForm;

import jall;
static import javax_microedition_lcdui_Command;
static import javax_microedition_lcdui_CommandListener;
static import javax_microedition_lcdui_Form;
static import javax_microedition_lcdui_NullCommandListener;
static import org_allbinary_canvas_Processor;
static import org_allbinary_game_displayable_canvas_MenuListener;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_displayable_command_MyCommandInterface;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_StdUtil;
static import org_allbinary_util_ABStack;
static import org_allbinary_graphics_displayable_screen_ScreenRepaintProcessorFactory;

class CommandForm : javax_microedition_lcdui_Form.Form, org_allbinary_graphics_displayable_command_MyCommandInterface.MyCommandInterface, org_allbinary_game_displayable_canvas_MenuListener.MenuListener
{
    alias Command = javax_microedition_lcdui_Command.Command;
    alias CommandListener = javax_microedition_lcdui_CommandListener.CommandListener;
    alias Form = javax_microedition_lcdui_Form.Form;
    alias NullCommandListener = javax_microedition_lcdui_NullCommandListener.NullCommandListener;
    alias Processor = org_allbinary_canvas_Processor.Processor;
    alias MenuListener = org_allbinary_game_displayable_canvas_MenuListener.MenuListener;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias MyCommandInterface = org_allbinary_graphics_displayable_command_MyCommandInterface.MyCommandInterface;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias StdUtil = org_allbinary_logic_StdUtil.StdUtil;
    alias ABStack = org_allbinary_util_ABStack.ABStack;
    alias ScreenRepaintProcessorFactory = org_allbinary_graphics_displayable_screen_ScreenRepaintProcessorFactory.ScreenRepaintProcessorFactory;
    LogUtil logUtil;
    CommonStrings commonStrings;
    private Processor repaintProcessor;
    private ABStack commandStack;
    private static __gshared JObject jcell_NULL_COMMAND_FORM;
    private static ref JObject NULL_COMMAND_FORM() { jclinit(); return jcell_NULL_COMMAND_FORM; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_COMMAND_FORM = NullUtil.getInstance().NULL_OBJECT;
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CommandForm()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.repaintProcessor = ScreenRepaintProcessorFactory.getInstance().create(this);
}
    static if (__traits(hasMember, javax_microedition_lcdui_Form.Form, "addCommand") && __traits(getOverloads, javax_microedition_lcdui_Form.Form, "addCommand").length > 0) alias addCommand = javax_microedition_lcdui_Form.Form.addCommand;
    

    static CommandForm getNullCommandForm()
    {
        if (CommandForm.NULL_COMMAND_FORM is NullUtil.getInstance().NULL_OBJECT) {
            CommandForm.NULL_COMMAND_FORM = new CommandForm(NullCommandListener.NULL_COMMAND_LISTENER, StringUtil.getInstance().EMPTY_STRING, BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().WHITE);
        }
        return jcast!(CommandForm)(CommandForm.NULL_COMMAND_FORM);
    }
    

    this(CommandListener commandListener, string formTitle, BasicColor backgrounBasicColor, BasicColor foregroundBasicColor)
    {
        super(formTitle);
        this.jfields_CommandForm();
        this.commandStack = StdUtil.getInstance().createStack();
        try {
            this.repaintProcessor.process();
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
    }
    

    void initCommands(CommandListener cmdListener)
    {
    }
    

    void open()
    {
        this.logUtil.putF(this.commonStrings.START, this, "open");
    }
    

    void close()
    {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CLOSE);
    }
    

    void update()
    {
        this.repaintProcessor.process();
    }
    

    int getSourceId()
    {
        return 0;
    }
    

    override void addCommand(Command command)
    {
        this.commandStack.push(command);
        super.addCommand(command);
    }
    

    void removeAllCommands()
    {
        int size = this.commandStack.size();
        for (int index = 0; index < size; index++) {
            super.removeCommand(jcast!(Command)(this.commandStack.pop()));
        }
    }
}

