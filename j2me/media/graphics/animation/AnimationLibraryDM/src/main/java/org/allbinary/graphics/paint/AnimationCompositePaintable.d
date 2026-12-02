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
module org_allbinary_graphics_paint_AnimationCompositePaintable;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_animation_Animation;
static import org_allbinary_graphics_paint_InitUpdatePaintable;

class AnimationCompositePaintable : org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias InitUpdatePaintable = org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable;
    private Animation animationInterface;
    static if (__traits(hasMember, org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable, "paint") && __traits(getOverloads, org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable, "paint").length > 0) alias paint = org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable.paint;
    static if (__traits(hasMember, org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable, "paintThreed") && __traits(getOverloads, org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable, "paintThreed").length > 0) alias paintThreed = org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable.paintThreed;
    

    this(Animation animationInterface)
    {
        this.animationInterface = animationInterface;
    }
    

    override void paint(Graphics graphics)
    {
        this.animationInterface.paintXY(graphics, 0, 0);
    }
    

    override void paintThreed(Graphics graphics)
    {
        this.animationInterface.paintThreedXYZ(graphics, 0, 0, 0);
    }
}

