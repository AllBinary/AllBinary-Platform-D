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
module org_allbinary_game_layer_LinePathRelativeAnimation;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_layer_Layer;
static import org_allbinary_game_layer_LinePathAnimation;

class LinePathRelativeAnimation : org_allbinary_game_layer_LinePathAnimation.LinePathAnimation
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias Layer = org_allbinary_layer_Layer.Layer;
    alias LinePathAnimation = org_allbinary_game_layer_LinePathAnimation.LinePathAnimation;
    private static __gshared LinePathRelativeAnimation jcell_instanceC;
    private static ref LinePathRelativeAnimation instanceC() { jclinit(); return jcell_instanceC; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instanceC = new LinePathRelativeAnimation();
}
    static if (__traits(hasMember, org_allbinary_game_layer_LinePathAnimation.LinePathAnimation, "getInstance") && __traits(getOverloads, org_allbinary_game_layer_LinePathAnimation.LinePathAnimation, "getInstance").length > 0) alias getInstance = org_allbinary_game_layer_LinePathAnimation.LinePathAnimation.getInstance;
    static if (__traits(hasMember, org_allbinary_game_layer_LinePathAnimation.LinePathAnimation, "paint") && __traits(getOverloads, org_allbinary_game_layer_LinePathAnimation.LinePathAnimation, "paint").length > 0) alias paint = org_allbinary_game_layer_LinePathAnimation.LinePathAnimation.paint;
    

    static LinePathAnimation getInstance()
    {
        return LinePathRelativeAnimation.instanceC;
    }
    

    override void paint(Graphics graphics, GPoint point, GPoint nextPoint, Layer tiledLayer)
    {
        graphics.drawLine(nextPoint.getX() - tiledLayer.getXP(), nextPoint.getY() - tiledLayer.getYP(), point.getX() - tiledLayer.getXP(), point.getY() - tiledLayer.getYP());
    }
}

