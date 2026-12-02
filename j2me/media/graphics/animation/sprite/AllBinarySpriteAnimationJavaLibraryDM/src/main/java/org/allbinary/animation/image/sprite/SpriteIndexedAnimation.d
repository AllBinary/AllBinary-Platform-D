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
module org_allbinary_animation_image_sprite_SpriteIndexedAnimation;

import jall;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_Image;
static import javax_microedition_lcdui_game_Sprite;
static import org_allbinary_animation_AnimationBehavior;
static import org_allbinary_animation_IndexedAnimation;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_color_ColorCompositeInterface;
static import org_allbinary_logic_math_PrimitiveIntUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonLabels;

class SpriteIndexedAnimation : org_allbinary_animation_IndexedAnimation.IndexedAnimation, org_allbinary_graphics_color_ColorCompositeInterface.ColorCompositeInterface
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias Sprite = javax_microedition_lcdui_game_Sprite.Sprite;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    alias IndexedAnimation = org_allbinary_animation_IndexedAnimation.IndexedAnimation;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias ColorCompositeInterface = org_allbinary_graphics_color_ColorCompositeInterface.ColorCompositeInterface;
    alias PrimitiveIntUtil = org_allbinary_logic_math_PrimitiveIntUtil.PrimitiveIntUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    Sprite sprite;
    Image image;
    private BasicColor[] basicColorArray;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getAnimationSize") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getAnimationSize").length > 0) alias getAnimationSize = org_allbinary_animation_IndexedAnimation.IndexedAnimation.getAnimationSize;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "setBasicColorP") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "setBasicColorP").length > 0) alias setBasicColorP = org_allbinary_animation_IndexedAnimation.IndexedAnimation.setBasicColorP;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getBasicColorP") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getBasicColorP").length > 0) alias getBasicColorP = org_allbinary_animation_IndexedAnimation.IndexedAnimation.getBasicColorP;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "paintXY") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "paintXY").length > 0) alias paintXY = org_allbinary_animation_IndexedAnimation.IndexedAnimation.paintXY;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "nextFrame") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "nextFrame").length > 0) alias nextFrame = org_allbinary_animation_IndexedAnimation.IndexedAnimation.nextFrame;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "previousFrame") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "previousFrame").length > 0) alias previousFrame = org_allbinary_animation_IndexedAnimation.IndexedAnimation.previousFrame;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getSize") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getSize").length > 0) alias getSize = org_allbinary_animation_IndexedAnimation.IndexedAnimation.getSize;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "setFrame") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "setFrame").length > 0) alias setFrame = org_allbinary_animation_IndexedAnimation.IndexedAnimation.setFrame;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getFrame") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getFrame").length > 0) alias getFrame = org_allbinary_animation_IndexedAnimation.IndexedAnimation.getFrame;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "isLastFrame") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "isLastFrame").length > 0) alias isLastFrame = org_allbinary_animation_IndexedAnimation.IndexedAnimation.isLastFrame;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "setSequence") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "setSequence").length > 0) alias setSequence = org_allbinary_animation_IndexedAnimation.IndexedAnimation.setSequence;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getSequence") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getSequence").length > 0) alias getSequence = org_allbinary_animation_IndexedAnimation.IndexedAnimation.getSequence;
    

    this(Sprite sprite, Image image, BasicColor[] basicColorArray, AnimationBehavior animationBehavior)
    {
        super(animationBehavior);
        this.sprite = sprite;
        this.image = image;
        this.basicColorArray = basicColorArray;
        if (cast(int) this.basicColorArray.length != 0 && this.getSize() != cast(int) this.basicColorArray.length) {
            throw jthrowable(new JException(jstr(new StringMaker().append(CommonLabels.getInstance().TOTAL_LABEL).appendint(this.getSize()).append("!=").appendint(cast(int) this.basicColorArray.length))));
        }
    }
    

    override int getAnimationSize()
    {
        return this.getSize();
    }
    

    override void setBasicColorP(BasicColor basicColor)
    {
        for (int index = 0; index < cast(int) this.basicColorArray.length; index++) {
            if (basicColor is this.basicColorArray[index]) {
                this.setFrame(index);
                break;
            }
        }
    }
    

    override BasicColor getBasicColorP()
    {
        if (cast(int) this.basicColorArray.length < this.getFrame()) {
            return this.basicColorArray[this.getFrame()];
        } else {
            return BasicColorFactory.getInstance().WHITE;
        }
        return null;
    }
    

    void paintFrame(Graphics graphics, int frame, int x, int y)
    {
        this.setFrame(frame);
        this.sprite.setPosition(x, y);
        this.sprite.paint(graphics);
    }
    

    override void paintXY(Graphics graphics, int x, int y)
    {
        this.sprite.setPosition(x, y);
        this.sprite.paint(graphics);
    }
    

    void paint(Graphics graphics)
    {
        this.sprite.paint(graphics);
    }
    

    override void nextFrame()
    {
        this.sprite.nextFrame();
    }
    

    override void previousFrame()
    {
        this.sprite.prevFrame();
    }
    

    override int getSize()
    {
        return this.sprite.getRawFrameCount();
    }
    

    override void setFrame(int frame)
    {
        this.sprite.setFrame(frame);
    }
    

    override int getFrame()
    {
        return this.sprite.getFrame();
    }
    

    override bool isLastFrame()
    {
        if (this.sprite.getFrame() == this.getSize() - 1) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    int getLastFrame()
    {
        return this.getSize();
    }
    

    override void setSequence(int[] sequence)
    {
    }
    

    override int[] getSequence()
    {
        return PrimitiveIntUtil.getArrayInstance();
    }
    

    void close()
    {
    }
    

    void finalize()
    {
    }
}

