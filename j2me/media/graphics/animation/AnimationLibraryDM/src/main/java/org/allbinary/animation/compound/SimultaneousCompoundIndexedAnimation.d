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
module org_allbinary_animation_compound_SimultaneousCompoundIndexedAnimation;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_AnimationBehavior;
static import org_allbinary_animation_IndexedAnimation;
static import org_allbinary_logic_math_PrimitiveIntUtil;

class SimultaneousCompoundIndexedAnimation : org_allbinary_animation_IndexedAnimation.IndexedAnimation
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    alias IndexedAnimation = org_allbinary_animation_IndexedAnimation.IndexedAnimation;
    alias PrimitiveIntUtil = org_allbinary_logic_math_PrimitiveIntUtil.PrimitiveIntUtil;
    private Animation[] animationInterfaceArray;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "setFrame") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "setFrame").length > 0) alias setFrame = org_allbinary_animation_IndexedAnimation.IndexedAnimation.setFrame;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getFrame") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getFrame").length > 0) alias getFrame = org_allbinary_animation_IndexedAnimation.IndexedAnimation.getFrame;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getSize") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getSize").length > 0) alias getSize = org_allbinary_animation_IndexedAnimation.IndexedAnimation.getSize;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "previousFrame") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "previousFrame").length > 0) alias previousFrame = org_allbinary_animation_IndexedAnimation.IndexedAnimation.previousFrame;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "setSequence") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "setSequence").length > 0) alias setSequence = org_allbinary_animation_IndexedAnimation.IndexedAnimation.setSequence;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getSequence") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getSequence").length > 0) alias getSequence = org_allbinary_animation_IndexedAnimation.IndexedAnimation.getSequence;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "nextFrame") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "nextFrame").length > 0) alias nextFrame = org_allbinary_animation_IndexedAnimation.IndexedAnimation.nextFrame;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "paintXY") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "paintXY").length > 0) alias paintXY = org_allbinary_animation_IndexedAnimation.IndexedAnimation.paintXY;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "paintThreedXYZ") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "paintThreedXYZ").length > 0) alias paintThreedXYZ = org_allbinary_animation_IndexedAnimation.IndexedAnimation.paintThreedXYZ;
    

    this(Animation[] animationInterfaceArray, AnimationBehavior animationBehavior)
    {
        super(animationBehavior);
        this.animationInterfaceArray = animationInterfaceArray;
    }
    

    override void setFrame(int frameIndex)
    {
        IndexedAnimation indexedAnimation;
        for (int index = cast(int) this.animationInterfaceArray.length; --index >= 0; ) {
            indexedAnimation = jcast!(IndexedAnimation)(this.animationInterfaceArray[index]);
            indexedAnimation.setFrame(frameIndex);
        }
    }
    

    override int getFrame()
    {
        IndexedAnimation indexedAnimation = jcast!(IndexedAnimation)(this.animationInterfaceArray[0]);
        return indexedAnimation.getFrame();
    }
    

    override int getSize()
    {
        IndexedAnimation indexedAnimation = jcast!(IndexedAnimation)(this.animationInterfaceArray[0]);
        return indexedAnimation.getSize();
    }
    

    override void previousFrame()
    {
        IndexedAnimation indexedAnimation;
        for (int index = cast(int) this.animationInterfaceArray.length; --index >= 0; ) {
            indexedAnimation = jcast!(IndexedAnimation)(this.animationInterfaceArray[index]);
            indexedAnimation.previousFrame();
        }
    }
    

    override void setSequence(int[] sequence)
    {
    }
    

    override int[] getSequence()
    {
        return PrimitiveIntUtil.getArrayInstance();
    }
    

    override void nextFrame()
    {
        for (int index = cast(int) this.animationInterfaceArray.length; --index >= 0; ) {
            this.animationInterfaceArray[index].nextFrame();
        }
    }
    

    override void paintXY(Graphics graphics, int x, int y)
    {
        int size = cast(int) this.animationInterfaceArray.length;
        for (int index = 0; index < size; index++) {
            this.animationInterfaceArray[index].paintXY(graphics, x, y);
        }
    }
    

    override void paintThreedXYZ(Graphics graphics, int x, int y, int z)
    {
        int size = cast(int) this.animationInterfaceArray.length;
        for (int index = 0; index < size; index++) {
            this.animationInterfaceArray[index].paintThreedXYZ(graphics, x, y, z);
        }
    }
    

    Animation[] getAnimationInterfaceArray()
    {
        return this.animationInterfaceArray;
    }
    

    void setAnimationInterfaceArray(Animation[] animationInterfaceArray)
    {
        this.animationInterfaceArray = animationInterfaceArray;
    }
}

