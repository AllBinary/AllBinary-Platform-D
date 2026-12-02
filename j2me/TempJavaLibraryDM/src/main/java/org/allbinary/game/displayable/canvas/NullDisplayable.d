// Generated Code Do Not Modify
module org_allbinary_game_displayable_canvas_NullDisplayable;

import jall;
static import javax_microedition_lcdui_Canvas;
static import javax_microedition_lcdui_Graphics;

//Temp should not be in any build
class NullDisplayable : javax_microedition_lcdui_Canvas.Canvas
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    private static __gshared NullDisplayable jcell_SINGLETON;
    private static ref NullDisplayable SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new NullDisplayable();
}
    static if (__traits(hasMember, javax_microedition_lcdui_Canvas.Canvas, "paint") && __traits(getOverloads, javax_microedition_lcdui_Canvas.Canvas, "paint").length > 0) alias paint = javax_microedition_lcdui_Canvas.Canvas.paint;
    

    static NullDisplayable getInstance()
    {
        return NullDisplayable.SINGLETON;
    }
    

    this()
    {
    }
    

    override void paint(Graphics graphics)
    {
    }
}

