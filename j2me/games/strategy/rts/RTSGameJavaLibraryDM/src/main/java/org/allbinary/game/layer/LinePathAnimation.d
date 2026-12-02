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
module org_allbinary_game_layer_LinePathAnimation;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_layer_Layer;

class LinePathAnimation : JObjectBase
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias Layer = org_allbinary_layer_Layer.Layer;
    private static __gshared LinePathAnimation jcell_instance;
    private static ref LinePathAnimation instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new LinePathAnimation();
}
    

    static LinePathAnimation getInstance()
    {
        return LinePathAnimation.instance;
    }
    

    void paint(Graphics graphics, GPoint point, GPoint nextPoint, Layer tiledLayer)
    {
        graphics.drawLine(nextPoint.getX(), nextPoint.getY(), point.getX(), point.getY());
    }
}

