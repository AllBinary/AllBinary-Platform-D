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
module org_allbinary_animation_compound_SimultaneousCompoundIndexAnimation;

import jall;
static import javax_microedition_khronos_opengles_GL;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_animation_AnimationBehavior;
static import org_allbinary_animation_IndexedAnimation;
static import org_allbinary_logic_math_PrimitiveIntUtil;

class SimultaneousCompoundIndexAnimation : org_allbinary_animation_IndexedAnimation.IndexedAnimation
{
    alias GL = javax_microedition_khronos_opengles_GL.GL;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    alias IndexedAnimation = org_allbinary_animation_IndexedAnimation.IndexedAnimation;
    alias PrimitiveIntUtil = org_allbinary_logic_math_PrimitiveIntUtil.PrimitiveIntUtil;
    private IndexedAnimation[] animationInterfaceArray;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "setFrame") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "setFrame").length > 0) alias setFrame = org_allbinary_animation_IndexedAnimation.IndexedAnimation.setFrame;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getFrame") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getFrame").length > 0) alias getFrame = org_allbinary_animation_IndexedAnimation.IndexedAnimation.getFrame;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getAnimationSize") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getAnimationSize").length > 0) alias getAnimationSize = org_allbinary_animation_IndexedAnimation.IndexedAnimation.getAnimationSize;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getSize") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getSize").length > 0) alias getSize = org_allbinary_animation_IndexedAnimation.IndexedAnimation.getSize;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "previousFrame") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "previousFrame").length > 0) alias previousFrame = org_allbinary_animation_IndexedAnimation.IndexedAnimation.previousFrame;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "nextFrame") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "nextFrame").length > 0) alias nextFrame = org_allbinary_animation_IndexedAnimation.IndexedAnimation.nextFrame;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "setSequence") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "setSequence").length > 0) alias setSequence = org_allbinary_animation_IndexedAnimation.IndexedAnimation.setSequence;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getSequence") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getSequence").length > 0) alias getSequence = org_allbinary_animation_IndexedAnimation.IndexedAnimation.getSequence;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "paintXY") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "paintXY").length > 0) alias paintXY = org_allbinary_animation_IndexedAnimation.IndexedAnimation.paintXY;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "paintThreedXYZ") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "paintThreedXYZ").length > 0) alias paintThreedXYZ = org_allbinary_animation_IndexedAnimation.IndexedAnimation.paintThreedXYZ;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "set") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "set").length > 0) alias set = org_allbinary_animation_IndexedAnimation.IndexedAnimation.set;
    

    this(IndexedAnimation[] animationInterfaceArray, AnimationBehavior animationBehavior)
    {
        super(animationBehavior);
        this.animationInterfaceArray = animationInterfaceArray;
    }
    

    override void setFrame(int frameIndex)
    {
        for (int index = cast(int) this.animationInterfaceArray.length; --index >= 0; ) {
            this.animationInterfaceArray[index].setFrame(frameIndex);
        }
    }
    

    override int getFrame()
    {
        return this.animationInterfaceArray[0].getFrame();
    }
    

    override int getAnimationSize()
    {
        return this.animationInterfaceArray[0].getAnimationSize();
    }
    

    override int getSize()
    {
        return this.animationInterfaceArray[0].getSize();
    }
    

    override void previousFrame()
    {
        for (int index = cast(int) this.animationInterfaceArray.length; --index >= 0; ) {
            this.animationInterfaceArray[index].previousFrame();
        }
    }
    

    override void nextFrame()
    {
        for (int index = cast(int) this.animationInterfaceArray.length; --index >= 0; ) {
            this.animationInterfaceArray[index].nextFrame();
        }
    }
    

    override void setSequence(int[] sequence)
    {
    }
    

    override int[] getSequence()
    {
        return PrimitiveIntUtil.getArrayInstance();
    }
    

    override void paintXY(Graphics graphics, int x, int y)
    {
        for (int index = cast(int) this.animationInterfaceArray.length; --index >= 0; ) {
            this.animationInterfaceArray[index].paintXY(graphics, x, y);
        }
    }
    

    override void paintThreedXYZ(Graphics graphics, int x, int y, int z)
    {
        for (int index = cast(int) this.animationInterfaceArray.length; --index >= 0; ) {
            this.animationInterfaceArray[index].paintThreedXYZ(graphics, x, y, z);
        }
    }
    

    override void set(GL gl)
    {
        for (int index = cast(int) this.animationInterfaceArray.length; --index >= 0; ) {
            this.animationInterfaceArray[index].set(gl);
        }
    }
    

    IndexedAnimation[] getAnimationInterfaceArray()
    {
        return this.animationInterfaceArray;
    }
    

    void setAnimationInterfaceArray(IndexedAnimation[] animationInterfaceArray)
    {
        this.animationInterfaceArray = animationInterfaceArray;
    }
}

