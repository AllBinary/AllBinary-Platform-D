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
module org_allbinary_animation_special_TitleAnimation;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_animation_AnimationBehavior;
static import org_allbinary_animation_IndexedAnimation;
static import org_allbinary_animation_IndexedAnimationBehavior;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;
static import org_allbinary_logic_ABSystemWrapper;
static import org_allbinary_logic_math_PrimitiveIntUtil;
static import org_allbinary_animation_special_SpecialAnimation;

class TitleAnimation : org_allbinary_animation_special_SpecialAnimation.SpecialAnimation
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    alias IndexedAnimation = org_allbinary_animation_IndexedAnimation.IndexedAnimation;
    alias IndexedAnimationBehavior = org_allbinary_animation_IndexedAnimationBehavior.IndexedAnimationBehavior;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    alias ABSystemWrapper = org_allbinary_logic_ABSystemWrapper.ABSystemWrapper;
    alias PrimitiveIntUtil = org_allbinary_logic_math_PrimitiveIntUtil.PrimitiveIntUtil;
    alias SpecialAnimation = org_allbinary_animation_special_SpecialAnimation.SpecialAnimation;
    ABSystemWrapper systemWrapper;
    float deltaX = 0;
    float deltaY = 0;
    float deltaZ = 0;
    BasicColor[] basicColorArray;
    int[] dxArray;
    int[] dyArray;
    int widthP;
    IndexedAnimation[] animationInterfaceArray;
    int sizeP;
    int y;
    private long lastFrameStartTime;
    private DisplayInfoSingleton displayInfoSingleton;
    BasicColor CLEAR_COLOR;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_TitleAnimation()
{
    this.systemWrapper = ABSystemWrapper.getInstance();
    this.displayInfoSingleton = DisplayInfoSingleton.getInstance();
    this.CLEAR_COLOR = BasicColorFactory.getInstance().CLEAR_COLOR;
}
    static if (__traits(hasMember, org_allbinary_animation_special_SpecialAnimation.SpecialAnimation, "nextFrame") && __traits(getOverloads, org_allbinary_animation_special_SpecialAnimation.SpecialAnimation, "nextFrame").length > 0) alias nextFrame = org_allbinary_animation_special_SpecialAnimation.SpecialAnimation.nextFrame;
    static if (__traits(hasMember, org_allbinary_animation_special_SpecialAnimation.SpecialAnimation, "isComplete") && __traits(getOverloads, org_allbinary_animation_special_SpecialAnimation.SpecialAnimation, "isComplete").length > 0) alias isComplete = org_allbinary_animation_special_SpecialAnimation.SpecialAnimation.isComplete;
    static if (__traits(hasMember, org_allbinary_animation_special_SpecialAnimation.SpecialAnimation, "setSequence") && __traits(getOverloads, org_allbinary_animation_special_SpecialAnimation.SpecialAnimation, "setSequence").length > 0) alias setSequence = org_allbinary_animation_special_SpecialAnimation.SpecialAnimation.setSequence;
    static if (__traits(hasMember, org_allbinary_animation_special_SpecialAnimation.SpecialAnimation, "getSequence") && __traits(getOverloads, org_allbinary_animation_special_SpecialAnimation.SpecialAnimation, "getSequence").length > 0) alias getSequence = org_allbinary_animation_special_SpecialAnimation.SpecialAnimation.getSequence;
    static if (__traits(hasMember, org_allbinary_animation_special_SpecialAnimation.SpecialAnimation, "getSize") && __traits(getOverloads, org_allbinary_animation_special_SpecialAnimation.SpecialAnimation, "getSize").length > 0) alias getSize = org_allbinary_animation_special_SpecialAnimation.SpecialAnimation.getSize;
    static if (__traits(hasMember, org_allbinary_animation_special_SpecialAnimation.SpecialAnimation, "getFrame") && __traits(getOverloads, org_allbinary_animation_special_SpecialAnimation.SpecialAnimation, "getFrame").length > 0) alias getFrame = org_allbinary_animation_special_SpecialAnimation.SpecialAnimation.getFrame;
    static if (__traits(hasMember, org_allbinary_animation_special_SpecialAnimation.SpecialAnimation, "setFrame") && __traits(getOverloads, org_allbinary_animation_special_SpecialAnimation.SpecialAnimation, "setFrame").length > 0) alias setFrame = org_allbinary_animation_special_SpecialAnimation.SpecialAnimation.setFrame;
    static if (__traits(hasMember, org_allbinary_animation_special_SpecialAnimation.SpecialAnimation, "setLastFrame") && __traits(getOverloads, org_allbinary_animation_special_SpecialAnimation.SpecialAnimation, "setLastFrame").length > 0) alias setLastFrame = org_allbinary_animation_special_SpecialAnimation.SpecialAnimation.setLastFrame;
    static if (__traits(hasMember, org_allbinary_animation_special_SpecialAnimation.SpecialAnimation, "reset") && __traits(getOverloads, org_allbinary_animation_special_SpecialAnimation.SpecialAnimation, "reset").length > 0) alias reset = org_allbinary_animation_special_SpecialAnimation.SpecialAnimation.reset;
    static if (__traits(hasMember, org_allbinary_animation_special_SpecialAnimation.SpecialAnimation, "previousFrame") && __traits(getOverloads, org_allbinary_animation_special_SpecialAnimation.SpecialAnimation, "previousFrame").length > 0) alias previousFrame = org_allbinary_animation_special_SpecialAnimation.SpecialAnimation.previousFrame;
    static if (__traits(hasMember, org_allbinary_animation_special_SpecialAnimation.SpecialAnimation, "paintXY") && __traits(getOverloads, org_allbinary_animation_special_SpecialAnimation.SpecialAnimation, "paintXY").length > 0) alias paintXY = org_allbinary_animation_special_SpecialAnimation.SpecialAnimation.paintXY;
    

    static TitleAnimation createAnimation(IndexedAnimation[] animationInterfaceArray, BasicColor[] basicColorArray, int[] dxArray, int[] dyArray, int y, int width)
    {
        return new TitleAnimation(animationInterfaceArray, basicColorArray, dxArray, dyArray, y, width, new IndexedAnimationBehavior(1, 250));
    }
    

    this(IndexedAnimation[] animationInterfaceArray, BasicColor[] basicColorArray, int[] dxArray, int[] dyArray, int y, int width, AnimationBehavior animationBehavior)
    {
        super(animationBehavior);
        this.jfields_TitleAnimation();
        this.lastFrameStartTime = this.systemWrapper.currentTimeMillis();
        this.animationInterfaceArray = animationInterfaceArray;
        this.sizeP = cast(int) this.animationInterfaceArray.length;
        this.basicColorArray = basicColorArray;
        this.dxArray = dxArray;
        this.dyArray = dyArray;
        this.y = y;
        this.widthP = width;
        this.reset();
    }
    

    override void nextFrame()
    {
        long currentTime = this.systemWrapper.currentTimeMillis();
        long totalTimeElapsed = currentTime - this.lastFrameStartTime;
        IndexedAnimationBehavior indexedAnimationBehavior = jcast!(IndexedAnimationBehavior)(this.getAnimationBehavior());
        if (totalTimeElapsed > indexedAnimationBehavior.frameDelayTime) {
            this.previousFrame();
            this.lastFrameStartTime = currentTime;
        }
        if (this.animationInterfaceArray[0].getFrame() == 0) {
            indexedAnimationBehavior.loopIndex++;
        }
    }
    

    override bool isComplete()
    {
        IndexedAnimationBehavior indexedAnimationBehavior = jcast!(IndexedAnimationBehavior)(this.getAnimationBehavior());
        if (indexedAnimationBehavior.loopTotal == -1 || indexedAnimationBehavior.loopIndex < indexedAnimationBehavior.loopTotal || this.getFrame() != 0) {
            return false;
        } else {
            return true;
        }
        return false;
    }
    

    override void setSequence(int[] sequence)
    {
    }
    

    override int[] getSequence()
    {
        return PrimitiveIntUtil.getArrayInstance();
    }
    

    override int getSize()
    {
        return this.animationInterfaceArray[0].getSize();
    }
    

    override int getFrame()
    {
        return this.animationInterfaceArray[0].getFrame();
    }
    

    override void setFrame(int frame)
    {
        for (int index = 0; index < this.sizeP; index++) {
            this.animationInterfaceArray[index].setFrame(frame);
        }
    }
    

    override void setLastFrame()
    {
        this.setFrame(this.getSize() - 1);
    }
    

    override void reset()
    {
        this.setLastFrame();
        IndexedAnimationBehavior indexedAnimationBehavior = (jcast!(IndexedAnimationBehavior)(this.getAnimationBehavior()));
        indexedAnimationBehavior.reset();
    }
    

    override void previousFrame()
    {
        for (int index = 0; index < this.sizeP; index++) {
            this.animationInterfaceArray[index].previousFrame();
        }
    }
    

    void paintFrameXY(Graphics graphics, int frame, int x, int y)
    {
        this.setFrame(frame);
        this.paintXY(graphics, x, y);
    }
    

    override void paintXY(Graphics graphics, int ax, int ay)
    {
        int x = 0;
        if (this.widthP != Integer.MIN_VALUE) {
            x = ((this.displayInfoSingleton.getLastWidth() - this.widthP) / 2);
        }
        int deltaX;
        int deltaY;
        for (int index = 0; index < this.sizeP; index++) {
            deltaX = this.dxArray[index] + x;
            deltaY = this.dyArray[index] + this.y;
            if (this.basicColorArray[index] !is this.CLEAR_COLOR) {
                this.basicSetColorUtil.setBasicColorP(graphics, this.basicColorArray[index]);
            }
            this.animationInterfaceArray[index].paintXY(graphics, deltaX, deltaY);
        }
    }
}

