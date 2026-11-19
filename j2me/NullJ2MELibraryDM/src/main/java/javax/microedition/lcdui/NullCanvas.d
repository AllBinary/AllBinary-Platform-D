// Generated Code Do Not Modify
module javax_microedition_lcdui_NullCanvas;

import jall;
static import java_util_Stack;

class NullCanvas : Canvas
{
    alias Stack = java_util_Stack.Stack;
    private static __gshared NullCanvas jcell_NULL_CANVAS;
    static ref NullCanvas NULL_CANVAS() { jclinit(); return jcell_NULL_CANVAS; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_CANVAS = new NullCanvas();
}
    static if (__traits(hasMember, Canvas, "setFullScreenMode")) alias setFullScreenMode = Canvas.setFullScreenMode;
    static if (__traits(hasMember, Canvas, "sizeChanged")) alias sizeChanged = Canvas.sizeChanged;
    static if (__traits(hasMember, Canvas, "addCommand")) alias addCommand = Canvas.addCommand;
    static if (__traits(hasMember, Canvas, "removeCommand")) alias removeCommand = Canvas.removeCommand;
    static if (__traits(hasMember, Canvas, "setCommandListener")) alias setCommandListener = Canvas.setCommandListener;
    static if (__traits(hasMember, Canvas, "paint")) alias paint = Canvas.paint;
    static if (__traits(hasMember, Canvas, "pointerDragged")) alias pointerDragged = Canvas.pointerDragged;
    static if (__traits(hasMember, Canvas, "pointerPressed")) alias pointerPressed = Canvas.pointerPressed;
    static if (__traits(hasMember, Canvas, "pointerReleased")) alias pointerReleased = Canvas.pointerReleased;
    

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

