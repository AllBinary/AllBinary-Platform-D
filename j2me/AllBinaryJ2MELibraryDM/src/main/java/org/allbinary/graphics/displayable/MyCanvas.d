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
module org_allbinary_graphics_displayable_MyCanvas;

import jall;
static import javax_microedition_lcdui_Canvas;
static import javax_microedition_lcdui_Command;
static import javax_microedition_lcdui_CommandListener;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_NullCommandListener;
static import org_allbinary_graphics_displayable_command_MyCommandInterface;
static import org_allbinary_graphics_displayable_command_MyCommandsFactory;
static import org_allbinary_input_TouchJ2ME;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_media_audio_Sound;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_logic_StdUtil;
static import org_allbinary_util_ABStack;
static import org_allbinary_graphics_displayable_DisplayableInterface;
static import org_allbinary_graphics_displayable_CanvasStrings;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;

class MyCanvas : javax_microedition_lcdui_Canvas.Canvas, org_allbinary_graphics_displayable_DisplayableInterface.DisplayableInterface, org_allbinary_graphics_displayable_command_MyCommandInterface.MyCommandInterface
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias Command = javax_microedition_lcdui_Command.Command;
    alias CommandListener = javax_microedition_lcdui_CommandListener.CommandListener;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias NullCommandListener = javax_microedition_lcdui_NullCommandListener.NullCommandListener;
    alias MyCommandInterface = org_allbinary_graphics_displayable_command_MyCommandInterface.MyCommandInterface;
    alias MyCommandsFactory = org_allbinary_graphics_displayable_command_MyCommandsFactory.MyCommandsFactory;
    alias TouchJ2ME = org_allbinary_input_TouchJ2ME.TouchJ2ME;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias Sound = org_allbinary_media_audio_Sound.Sound;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias StdUtil = org_allbinary_logic_StdUtil.StdUtil;
    alias ABStack = org_allbinary_util_ABStack.ABStack;
    alias DisplayableInterface = org_allbinary_graphics_displayable_DisplayableInterface.DisplayableInterface;
    alias CanvasStrings = org_allbinary_graphics_displayable_CanvasStrings.CanvasStrings;
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    LogUtil logUtil;
    CommonStrings commonStrings;
    CanvasStrings canvasStrings;
    StringUtil stringUtil;
    DisplayInfoSingleton displayInfo;
    private string name;
    private BasicArrayList childNameList;
    private ABStack commandStack;
    private CommandListener commandListener;
    private bool paused;
    private TouchJ2ME touchME;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_MyCanvas()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.canvasStrings = CanvasStrings.getInstance();
    this.stringUtil = StringUtil.getInstance();
    this.displayInfo = DisplayInfoSingleton.getInstance();
    this.commandListener = NullCommandListener.NULL_COMMAND_LISTENER;
    this.touchME = new TouchJ2ME();
}
    static if (__traits(hasMember, javax_microedition_lcdui_Canvas.Canvas, "getWidth") && __traits(getOverloads, javax_microedition_lcdui_Canvas.Canvas, "getWidth").length > 0) alias getWidth = javax_microedition_lcdui_Canvas.Canvas.getWidth;
    static if (__traits(hasMember, javax_microedition_lcdui_Canvas.Canvas, "getHeight") && __traits(getOverloads, javax_microedition_lcdui_Canvas.Canvas, "getHeight").length > 0) alias getHeight = javax_microedition_lcdui_Canvas.Canvas.getHeight;
    static if (__traits(hasMember, javax_microedition_lcdui_Canvas.Canvas, "setFullScreenMode") && __traits(getOverloads, javax_microedition_lcdui_Canvas.Canvas, "setFullScreenMode").length > 0) alias setFullScreenMode = javax_microedition_lcdui_Canvas.Canvas.setFullScreenMode;
    static if (__traits(hasMember, javax_microedition_lcdui_Canvas.Canvas, "sizeChanged") && __traits(getOverloads, javax_microedition_lcdui_Canvas.Canvas, "sizeChanged").length > 0) alias sizeChanged = javax_microedition_lcdui_Canvas.Canvas.sizeChanged;
    static if (__traits(hasMember, javax_microedition_lcdui_Canvas.Canvas, "addCommand") && __traits(getOverloads, javax_microedition_lcdui_Canvas.Canvas, "addCommand").length > 0) alias addCommand = javax_microedition_lcdui_Canvas.Canvas.addCommand;
    static if (__traits(hasMember, javax_microedition_lcdui_Canvas.Canvas, "removeCommand") && __traits(getOverloads, javax_microedition_lcdui_Canvas.Canvas, "removeCommand").length > 0) alias removeCommand = javax_microedition_lcdui_Canvas.Canvas.removeCommand;
    static if (__traits(hasMember, javax_microedition_lcdui_Canvas.Canvas, "setCommandListener") && __traits(getOverloads, javax_microedition_lcdui_Canvas.Canvas, "setCommandListener").length > 0) alias setCommandListener = javax_microedition_lcdui_Canvas.Canvas.setCommandListener;
    static if (__traits(hasMember, javax_microedition_lcdui_Canvas.Canvas, "paint") && __traits(getOverloads, javax_microedition_lcdui_Canvas.Canvas, "paint").length > 0) alias paint = javax_microedition_lcdui_Canvas.Canvas.paint;
    static if (__traits(hasMember, javax_microedition_lcdui_Canvas.Canvas, "pointerDragged") && __traits(getOverloads, javax_microedition_lcdui_Canvas.Canvas, "pointerDragged").length > 0) alias pointerDragged = javax_microedition_lcdui_Canvas.Canvas.pointerDragged;
    static if (__traits(hasMember, javax_microedition_lcdui_Canvas.Canvas, "pointerPressed") && __traits(getOverloads, javax_microedition_lcdui_Canvas.Canvas, "pointerPressed").length > 0) alias pointerPressed = javax_microedition_lcdui_Canvas.Canvas.pointerPressed;
    static if (__traits(hasMember, javax_microedition_lcdui_Canvas.Canvas, "pointerReleased") && __traits(getOverloads, javax_microedition_lcdui_Canvas.Canvas, "pointerReleased").length > 0) alias pointerReleased = javax_microedition_lcdui_Canvas.Canvas.pointerReleased;
    

    this(string name, BasicArrayList childNameList)
    {
        this.jfields_MyCanvas();
        this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR);
        this.displayInfo.update(this, this.canvasStrings.CONSTRUCTOR);
        this.name = name;
        this.childNameList = childNameList;
        this.commandStack = StdUtil.getInstance().createStack();
    }
    

    override int getWidth()
    {
        return super.getWidth();
    }
    

    override int getHeight()
    {
        return super.getHeight();
    }
    

    override void setFullScreenMode(bool mode)
    {
        super.setFullScreenMode(mode);
        this.displayInfo.update(this, this.canvasStrings.SET_FULL_SCREEN_MODE);
    }
    

    override void sizeChanged(int w, int h)
    {
        this.displayInfo.update(this, this.canvasStrings.SIZE_CHANGED);
    }
    

    ABStack getCommandStack()
    {
        return this.commandStack;
    }
    

    bool isCommand(Command command)
    {
        return this.commandStack.contains(command);
    }
    

    override void addCommand(Command command)
    {
        if (!this.commandStack.contains(command)) {
            this.commandStack.push(command);
            super.addCommand(command);
        }
    }
    

    override void removeCommand(Command command)
    {
        this.commandStack.removeElement(command);
        super.removeCommand(command);
    }
    

    void removeAllCommands()
    {
        int size = this.commandStack.size();
        for (int index = 0; index < size; index++) {
            super.removeCommand(jcast!(Command)(this.commandStack.pop()));
        }
    }
    

    override void setCommandListener(CommandListener l)
    {
        super.setCommandListener(l);
        this.commandListener = l;
    }
    

    CommandListener getCustomCommandListener()
    {
        return this.commandListener;
    }
    

    bool isPaused()
    {
        return this.paused;
    }
    

    void removePauseCommand()
    {
        this.removeCommand(MyCommandsFactory.getInstance().PAUSE_COMMAND);
    }
    

    void pause()
    {
        this.logUtil.putF(this.commonStrings.START, this, this.canvasStrings.PAUSE);
        this.removePauseCommand();
        this.addCommand(MyCommandsFactory.getInstance().RESUME_COMMAND);
        this.setPaused(true);
    }
    

    void unPause()
    {
        this.logUtil.putF(this.commonStrings.START, this, this.canvasStrings.UN_PAUSE);
        this.removeCommand(MyCommandsFactory.getInstance().RESUME_COMMAND);
        this.addCommand(MyCommandsFactory.getInstance().PAUSE_COMMAND);
        this.setPaused(false);
    }
    

    void process()
    {
        this.displayInfo.process();
    }
    

    override void paint(Graphics graphics)
    {
    }
    

    void draw(Graphics graphics)
    {
    }
    

    bool hasChild(MyCanvas displayable)
    {
        return this.childNameList.contains(jbox(displayable.name));
    }
    

    void destroy()
    {
        this.logUtil.putF("Destroyed MyCanvas", this, "destroy");
    }
    

    void setPaused(bool isPaused)
    {
        this.paused = isPaused;
    }
    

    void keyPressedByDevice(int keyCode, int deviceId)
    {
    }
    

    void keyRepeatedByDevice(int keyCode, int deviceId)
    {
    }
    

    void keyReleasedByDevice(int keyCode, int deviceId)
    {
    }
    

    override void pointerDragged(int x, int y)
    {
        this.touchME.pointerDragged(x, y);
    }
    

    override void pointerPressed(int x, int y)
    {
        this.touchME.pointerPressed(x, y);
    }
    

    override void pointerReleased(int x, int y)
    {
        this.touchME.pointerReleased(x, y);
    }
    

    void nextSong(Sound nextSongSound, int leftVolume, int rightVolume)
    {
    }
}

