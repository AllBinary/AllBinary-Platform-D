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
module org_allbinary_animation_caption_CaptionAnimation;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_animation_Animation;

class CaptionAnimation : org_allbinary_animation_Animation.Animation
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Animation = org_allbinary_animation_Animation.Animation;
    private Animation animationInterface;
    private Animation overlayAnimationInterface;
    private int captionDx;
    private int captionDy;
    private int dx;
    private int dy;
    static if (__traits(hasMember, org_allbinary_animation_Animation.Animation, "nextFrame") && __traits(getOverloads, org_allbinary_animation_Animation.Animation, "nextFrame").length > 0) alias nextFrame = org_allbinary_animation_Animation.Animation.nextFrame;
    static if (__traits(hasMember, org_allbinary_animation_Animation.Animation, "paintXY") && __traits(getOverloads, org_allbinary_animation_Animation.Animation, "paintXY").length > 0) alias paintXY = org_allbinary_animation_Animation.Animation.paintXY;
    static if (__traits(hasMember, org_allbinary_animation_Animation.Animation, "paintThreedXYZ") && __traits(getOverloads, org_allbinary_animation_Animation.Animation, "paintThreedXYZ").length > 0) alias paintThreedXYZ = org_allbinary_animation_Animation.Animation.paintThreedXYZ;
    

    this(Animation animationInterface, Animation overlayAnimationInterface, int captionDx, int captionDy, int dx, int dy)
    {
        this.animationInterface = animationInterface;
        this.overlayAnimationInterface = overlayAnimationInterface;
        this.captionDx = captionDx;
        this.captionDy = captionDy;
        this.dx = dx;
        this.dy = dy;
    }
    

    override void nextFrame()
    {
    }
    

    override void paintXY(Graphics graphics, int x, int y)
    {
        this.animationInterface.paintXY(graphics, x + this.captionDx, y + this.captionDy);
        this.overlayAnimationInterface.paintXY(graphics, x + this.captionDx + this.dx, y + this.captionDy + this.dy);
    }
    

    override void paintThreedXYZ(Graphics graphics, int x, int y, int z)
    {
        this.animationInterface.paintThreedXYZ(graphics, x + this.captionDx, y + this.captionDy, z);
        this.overlayAnimationInterface.paintThreedXYZ(graphics, x + this.captionDx + this.dx, y + this.captionDy + this.dy, z);
    }
}

