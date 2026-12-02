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
module org_allbinary_animation_NullIndexedAnimationInner;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_animation_NullIndexedAnimation;
static import org_allbinary_animation_IndexedAnimationBehavior;

class NullIndexedAnimationInner : org_allbinary_animation_NullIndexedAnimation.NullIndexedAnimation
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias NullIndexedAnimation = org_allbinary_animation_NullIndexedAnimation.NullIndexedAnimation;
    alias IndexedAnimationBehavior = org_allbinary_animation_IndexedAnimationBehavior.IndexedAnimationBehavior;
    static if (__traits(hasMember, org_allbinary_animation_NullIndexedAnimation.NullIndexedAnimation, "paintXY") && __traits(getOverloads, org_allbinary_animation_NullIndexedAnimation.NullIndexedAnimation, "paintXY").length > 0) alias paintXY = org_allbinary_animation_NullIndexedAnimation.NullIndexedAnimation.paintXY;
    

    this()
    {
        super(new IndexedAnimationBehavior(1, 250));
    }
    

    override void paintXY(Graphics graphics, int x, int y)
    {
    }
}

