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
module org_allbinary_animation_NullRotationAnimation2;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_math_AngleFactory;
static import org_allbinary_math_AngleInfo;
static import org_allbinary_util_CircularIndexUtil;
static import org_allbinary_animation_NullRotationAnimation;
static import org_allbinary_animation_IndexedAnimationBehavior;

class NullRotationAnimation2 : org_allbinary_animation_NullRotationAnimation.NullRotationAnimation
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias AngleFactory = org_allbinary_math_AngleFactory.AngleFactory;
    alias AngleInfo = org_allbinary_math_AngleInfo.AngleInfo;
    alias CircularIndexUtil = org_allbinary_util_CircularIndexUtil.CircularIndexUtil;
    alias NullRotationAnimation = org_allbinary_animation_NullRotationAnimation.NullRotationAnimation;
    alias IndexedAnimationBehavior = org_allbinary_animation_IndexedAnimationBehavior.IndexedAnimationBehavior;
    static if (__traits(hasMember, org_allbinary_animation_NullRotationAnimation.NullRotationAnimation, "paintXY") && __traits(getOverloads, org_allbinary_animation_NullRotationAnimation.NullRotationAnimation, "paintXY").length > 0) alias paintXY = org_allbinary_animation_NullRotationAnimation.NullRotationAnimation.paintXY;
    

    this()
    {
        super(AngleInfo.getInstance(AngleFactory.getInstance().QUARTER_TOTAL_ANGLE), CircularIndexUtil.createInstance(4), new IndexedAnimationBehavior(1, 250));
    }
    

    override void paintXY(Graphics graphics, int x, int y)
    {
    }
}

