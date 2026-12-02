// Generated Code Do Not Modify
module org_allbinary_game_displayable_canvas_NullDisplayable;

import jall;
static import javax_microedition_lcdui_Canvas;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_canvas_BaseGameStatistics;
static import org_allbinary_canvas_GameStatisticsFactory;

//J2MEForJ2ME
class NullDisplayable : javax_microedition_lcdui_Canvas.Canvas
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias BaseGameStatistics = org_allbinary_canvas_BaseGameStatistics.BaseGameStatistics;
    alias GameStatisticsFactory = org_allbinary_canvas_GameStatisticsFactory.GameStatisticsFactory;
    private BaseGameStatistics baseGameStatistics;
    private static __gshared NullDisplayable jcell_SINGLETON;
    private static ref NullDisplayable SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new NullDisplayable();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_NullDisplayable()
{
    this.baseGameStatistics = GameStatisticsFactory.getInstance();
}
    static if (__traits(hasMember, javax_microedition_lcdui_Canvas.Canvas, "paint") && __traits(getOverloads, javax_microedition_lcdui_Canvas.Canvas, "paint").length > 0) alias paint = javax_microedition_lcdui_Canvas.Canvas.paint;
    

    static NullDisplayable getInstance()
    {
        return NullDisplayable.SINGLETON;
    }
    

    this()
    {
        this.jfields_NullDisplayable();
    }
    

    override void paint(Graphics graphics)
    {
        this.baseGameStatistics.nextRefresh();
    }
}

