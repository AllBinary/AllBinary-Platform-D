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
module org_allbinary_animation_AnimationInterface;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_paint_LocationPaintableInterface;

interface AnimationInterface : JObject, org_allbinary_graphics_paint_LocationPaintableInterface.LocationPaintableInterface
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias LocationPaintableInterface = org_allbinary_graphics_paint_LocationPaintableInterface.LocationPaintableInterface;
    void nextFrame();
    void paintThreedXYZ(Graphics graphics, int x, int y, int z);
}

