// Generated Code Do Not Modify
module javax_microedition_lcdui_NullCanvas;

import jall;
static import java_util_Stack;
static import javax_microedition_lcdui_Canvas;
static import javax_microedition_lcdui_Command;
static import javax_microedition_lcdui_CommandListener;
static import javax_microedition_lcdui_Graphics;

class NullCanvas : javax_microedition_lcdui_Canvas.Canvas
{
    alias Stack = java_util_Stack.Stack;
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias Command = javax_microedition_lcdui_Command.Command;
    alias CommandListener = javax_microedition_lcdui_CommandListener.CommandListener;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    private static __gshared NullCanvas jcell_NULL_CANVAS;
    static ref NullCanvas NULL_CANVAS() { jclinit(); return jcell_NULL_CANVAS; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_CANVAS = new NullCanvas();
}
    static if (__traits(hasMember, javax_microedition_lcdui_Canvas.Canvas, "setFullScreenMode") && __traits(getOverloads, javax_microedition_lcdui_Canvas.Canvas, "setFullScreenMode").length > 0) alias setFullScreenMode = javax_microedition_lcdui_Canvas.Canvas.setFullScreenMode;
    static if (__traits(hasMember, javax_microedition_lcdui_Canvas.Canvas, "sizeChanged") && __traits(getOverloads, javax_microedition_lcdui_Canvas.Canvas, "sizeChanged").length > 0) alias sizeChanged = javax_microedition_lcdui_Canvas.Canvas.sizeChanged;
    static if (__traits(hasMember, javax_microedition_lcdui_Canvas.Canvas, "addCommand") && __traits(getOverloads, javax_microedition_lcdui_Canvas.Canvas, "addCommand").length > 0) alias addCommand = javax_microedition_lcdui_Canvas.Canvas.addCommand;
    static if (__traits(hasMember, javax_microedition_lcdui_Canvas.Canvas, "removeCommand") && __traits(getOverloads, javax_microedition_lcdui_Canvas.Canvas, "removeCommand").length > 0) alias removeCommand = javax_microedition_lcdui_Canvas.Canvas.removeCommand;
    static if (__traits(hasMember, javax_microedition_lcdui_Canvas.Canvas, "setCommandListener") && __traits(getOverloads, javax_microedition_lcdui_Canvas.Canvas, "setCommandListener").length > 0) alias setCommandListener = javax_microedition_lcdui_Canvas.Canvas.setCommandListener;
    static if (__traits(hasMember, javax_microedition_lcdui_Canvas.Canvas, "paint") && __traits(getOverloads, javax_microedition_lcdui_Canvas.Canvas, "paint").length > 0) alias paint = javax_microedition_lcdui_Canvas.Canvas.paint;
    static if (__traits(hasMember, javax_microedition_lcdui_Canvas.Canvas, "pointerDragged") && __traits(getOverloads, javax_microedition_lcdui_Canvas.Canvas, "pointerDragged").length > 0) alias pointerDragged = javax_microedition_lcdui_Canvas.Canvas.pointerDragged;
    static if (__traits(hasMember, javax_microedition_lcdui_Canvas.Canvas, "pointerPressed") && __traits(getOverloads, javax_microedition_lcdui_Canvas.Canvas, "pointerPressed").length > 0) alias pointerPressed = javax_microedition_lcdui_Canvas.Canvas.pointerPressed;
    static if (__traits(hasMember, javax_microedition_lcdui_Canvas.Canvas, "pointerReleased") && __traits(getOverloads, javax_microedition_lcdui_Canvas.Canvas, "pointerReleased").length > 0) alias pointerReleased = javax_microedition_lcdui_Canvas.Canvas.pointerReleased;
    

    this()
    {
    }
    

    override void setFullScreenMode(bool mode)
    {
    }
    

    override void sizeChanged(int w, int h)
    {
    }
    

    Stack getCommandStack()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    bool isCommand(Command command)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    override void addCommand(Command command)
    {
    }
    

    override void removeCommand(Command command)
    {
    }
    

    void removeAllCommands()
    {
    }
    

    override void setCommandListener(CommandListener l)
    {
    }
    

    CommandListener getCustomCommandListener()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    bool isPaused()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void removePauseCommand()
    {
    }
    

    void pause()
    {
    }
    

    void unPause()
    {
    }
    

    void process()
    {
    }
    

    override void paint(Graphics graphics)
    {
    }
    

    void destroy()
    {
    }
    

    void setPaused(bool isPaused)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    override void pointerDragged(int x, int y)
    {
    }
    

    override void pointerPressed(int x, int y)
    {
    }
    

    override void pointerReleased(int x, int y)
    {
    }
}

