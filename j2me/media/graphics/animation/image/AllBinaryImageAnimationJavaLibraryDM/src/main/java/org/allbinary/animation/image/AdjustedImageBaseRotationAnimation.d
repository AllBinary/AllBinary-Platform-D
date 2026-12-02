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
module org_allbinary_animation_image_AdjustedImageBaseRotationAnimation;

import jall;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_Image;
static import org_allbinary_animation_AnimationBehavior;
static import org_allbinary_math_AngleInfo;
static import org_allbinary_animation_image_ImageBaseRotationAnimation;

class AdjustedImageBaseRotationAnimation : org_allbinary_animation_image_ImageBaseRotationAnimation.ImageBaseRotationAnimation
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    alias AngleInfo = org_allbinary_math_AngleInfo.AngleInfo;
    alias ImageBaseRotationAnimation = org_allbinary_animation_image_ImageBaseRotationAnimation.ImageBaseRotationAnimation;
    private int dx;
    private int dy;
    static if (__traits(hasMember, org_allbinary_animation_image_ImageBaseRotationAnimation.ImageBaseRotationAnimation, "paintXY") && __traits(getOverloads, org_allbinary_animation_image_ImageBaseRotationAnimation.ImageBaseRotationAnimation, "paintXY").length > 0) alias paintXY = org_allbinary_animation_image_ImageBaseRotationAnimation.ImageBaseRotationAnimation.paintXY;
    

    this(Image image, AngleInfo angleInfo, short totalAngle, int dx, int dy, AnimationBehavior animationBehavior)
    {
        super(image, angleInfo, totalAngle, animationBehavior);
        this.init_(dx, dy);
    }
    

    void init_(int dx, int dy)
    {
        this.dx = dx;
        this.dy = dy;
    }
    

    override void paintXY(Graphics graphics, int x, int y)
    {
        super.paintXY(graphics, x + this.dx, y + this.dy);
    }
}

