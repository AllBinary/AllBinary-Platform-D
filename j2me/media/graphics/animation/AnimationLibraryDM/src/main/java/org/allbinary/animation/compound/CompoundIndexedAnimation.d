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
module org_allbinary_animation_compound_CompoundIndexedAnimation;

import jall;
static import javax_microedition_khronos_opengles_GL;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_AnimationBehavior;
static import org_allbinary_animation_IndexedAnimation;
static import org_allbinary_logic_math_PrimitiveIntUtil;
static import org_allbinary_util_CircularIndexUtil;
static import org_allbinary_animation_compound_CompoundAnimationInterface;

class CompoundIndexedAnimation : org_allbinary_animation_IndexedAnimation.IndexedAnimation, org_allbinary_animation_compound_CompoundAnimationInterface.CompoundAnimationInterface
{
    alias GL = javax_microedition_khronos_opengles_GL.GL;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    alias IndexedAnimation = org_allbinary_animation_IndexedAnimation.IndexedAnimation;
    alias PrimitiveIntUtil = org_allbinary_logic_math_PrimitiveIntUtil.PrimitiveIntUtil;
    alias CircularIndexUtil = org_allbinary_util_CircularIndexUtil.CircularIndexUtil;
    alias CompoundAnimationInterface = org_allbinary_animation_compound_CompoundAnimationInterface.CompoundAnimationInterface;
    private CircularIndexUtil circularIndexUtil;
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
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "set") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "set").length > 0) alias set = org_allbinary_animation_IndexedAnimation.IndexedAnimation.set;
    

    this(Animation[] animationInterfaceArray, AnimationBehavior animationBehavior)
    {
        super(animationBehavior);
        this.animationInterfaceArray = animationInterfaceArray;
        this.circularIndexUtil = CircularIndexUtil.createInstance(cast(int) this.animationInterfaceArray.length);
    }
    

    override void setFrame(int index)
    {
        IndexedAnimation indexedAnimation = jcast!(IndexedAnimation)(this.animationInterfaceArray[this.circularIndexUtil.getIndex()]);
        indexedAnimation.setFrame(index);
    }
    

    override int getFrame()
    {
        IndexedAnimation indexedAnimation = jcast!(IndexedAnimation)(this.animationInterfaceArray[this.circularIndexUtil.getIndex()]);
        return indexedAnimation.getFrame();
    }
    

    override int getSize()
    {
        IndexedAnimation indexedAnimation = jcast!(IndexedAnimation)(this.animationInterfaceArray[this.circularIndexUtil.getIndex()]);
        return indexedAnimation.getSize();
    }
    

    override void previousFrame()
    {
        IndexedAnimation indexedAnimation = jcast!(IndexedAnimation)(this.animationInterfaceArray[this.circularIndexUtil.getIndex()]);
        indexedAnimation.previousFrame();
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
        this.animationInterfaceArray[this.circularIndexUtil.getIndex()].nextFrame();
    }
    

    override void paintXY(Graphics graphics, int x, int y)
    {
        this.animationInterfaceArray[this.circularIndexUtil.getIndex()].paintXY(graphics, x, y);
    }
    

    override void paintThreedXYZ(Graphics graphics, int x, int y, int z)
    {
        this.animationInterfaceArray[this.circularIndexUtil.getIndex()].paintThreedXYZ(graphics, x, y, z);
    }
    

    IndexedAnimation getCurrentAnimation()
    {
        return jcast!(IndexedAnimation)(this.animationInterfaceArray[this.circularIndexUtil.getIndex()]);
    }
    

    void nextAnimation()
    {
        int frame = this.getFrame();
        this.circularIndexUtil.next();
        this.setFrame(frame);
    }
    

    void previousAnimation()
    {
        int frame = this.getFrame();
        this.circularIndexUtil.previous();
        this.setFrame(frame);
    }
    

    void setAnimation(int index)
    {
        int frame = this.getFrame();
        this.circularIndexUtil.setIndex(index);
        this.setFrame(frame);
    }
    

    Animation[] getAnimationInterfaceArray()
    {
        return this.animationInterfaceArray;
    }
    

    void setAnimationInterfaceArray(Animation[] animationInterfaceArray)
    {
        this.animationInterfaceArray = animationInterfaceArray;
    }
    

    override void set(GL gl)
    {
        for (int index = cast(int) this.animationInterfaceArray.length; --index >= 0; ) {
            this.animationInterfaceArray[index].set(gl);
        }
    }
}

