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
module org_allbinary_game_configuration_feature_GameFeatureCanvas;

import jall;
static import javax_microedition_lcdui_Canvas;
static import javax_microedition_lcdui_Graphics;

class GameFeatureCanvas : javax_microedition_lcdui_Canvas.Canvas
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    static if (__traits(hasMember, javax_microedition_lcdui_Canvas.Canvas, "paint") && __traits(getOverloads, javax_microedition_lcdui_Canvas.Canvas, "paint").length > 0) alias paint = javax_microedition_lcdui_Canvas.Canvas.paint;
    

    this()
    {
    }
    

    override void paint(Graphics graphics)
    {
    }
}

