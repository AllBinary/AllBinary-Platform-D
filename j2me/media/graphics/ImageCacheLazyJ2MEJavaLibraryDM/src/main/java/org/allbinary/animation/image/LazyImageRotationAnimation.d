/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
module org_allbinary_animation_image_LazyImageRotationAnimation;

import jall;
static import javax_microedition_khronos_opengles_GL;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_Image;
static import org_allbinary_animation_AnimationBehavior;
static import org_allbinary_animation_IndexedAnimation;
static import org_allbinary_animation_NullRotationAnimationFactory;
static import org_allbinary_animation_RotationAnimation;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_image_ImageCache;
static import org_allbinary_image_ImageCacheFactory;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_math_AngleFactory;
static import org_allbinary_math_AngleInfo;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_media_ScaleProperties;
static import org_allbinary_util_CircularIndexUtil;
static import org_allbinary_animation_image_BaseImageAnimationFactory;

class LazyImageRotationAnimation : org_allbinary_animation_RotationAnimation.RotationAnimation
{
    alias GL = javax_microedition_khronos_opengles_GL.GL;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    alias IndexedAnimation = org_allbinary_animation_IndexedAnimation.IndexedAnimation;
    alias NullRotationAnimationFactory = org_allbinary_animation_NullRotationAnimationFactory.NullRotationAnimationFactory;
    alias RotationAnimation = org_allbinary_animation_RotationAnimation.RotationAnimation;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias ImageCache = org_allbinary_image_ImageCache.ImageCache;
    alias ImageCacheFactory = org_allbinary_image_ImageCacheFactory.ImageCacheFactory;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias AngleFactory = org_allbinary_math_AngleFactory.AngleFactory;
    alias AngleInfo = org_allbinary_math_AngleInfo.AngleInfo;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias ScaleProperties = org_allbinary_media_ScaleProperties.ScaleProperties;
    alias CircularIndexUtil = org_allbinary_util_CircularIndexUtil.CircularIndexUtil;
    alias BaseImageAnimationFactory = org_allbinary_animation_image_BaseImageAnimationFactory.BaseImageAnimationFactory;
    LogUtil logUtil;
    int layoutIndex;
    int instanceId;
    BaseImageAnimationFactory animationInterfaceFactoryInterface;
    private IndexedAnimation NULL_INDEX_ANIMATION;
    private IndexedAnimation animation;
    ScaleProperties scaleProperties;
    enum string SET_REAL_ANIMATION = "setRealAnimation";

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_LazyImageRotationAnimation()
{
    this.logUtil = LogUtil.getInstance();
    this.scaleProperties = ScaleProperties.instance;
}
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "setScale") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "setScale").length > 0) alias setScale = org_allbinary_animation_RotationAnimation.RotationAnimation.setScale;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "getAnimationBehavior") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "getAnimationBehavior").length > 0) alias getAnimationBehavior = org_allbinary_animation_RotationAnimation.RotationAnimation.getAnimationBehavior;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "set") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "set").length > 0) alias set = org_allbinary_animation_RotationAnimation.RotationAnimation.set;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "setAlpha") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "setAlpha").length > 0) alias setAlpha = org_allbinary_animation_RotationAnimation.RotationAnimation.setAlpha;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "setDx") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "setDx").length > 0) alias setDx = org_allbinary_animation_RotationAnimation.RotationAnimation.setDx;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "setDy") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "setDy").length > 0) alias setDy = org_allbinary_animation_RotationAnimation.RotationAnimation.setDy;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "setMaxScale") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "setMaxScale").length > 0) alias setMaxScale = org_allbinary_animation_RotationAnimation.RotationAnimation.setMaxScale;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "nextRotation") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "nextRotation").length > 0) alias nextRotation = org_allbinary_animation_RotationAnimation.RotationAnimation.nextRotation;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "previousRotation") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "previousRotation").length > 0) alias previousRotation = org_allbinary_animation_RotationAnimation.RotationAnimation.previousRotation;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "nextRotationX") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "nextRotationX").length > 0) alias nextRotationX = org_allbinary_animation_RotationAnimation.RotationAnimation.nextRotationX;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "previousRotationX") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "previousRotationX").length > 0) alias previousRotationX = org_allbinary_animation_RotationAnimation.RotationAnimation.previousRotationX;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "nextRotationZ") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "nextRotationZ").length > 0) alias nextRotationZ = org_allbinary_animation_RotationAnimation.RotationAnimation.nextRotationZ;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "previousRotationZ") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "previousRotationZ").length > 0) alias previousRotationZ = org_allbinary_animation_RotationAnimation.RotationAnimation.previousRotationZ;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "changeBasicColor") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "changeBasicColor").length > 0) alias changeBasicColor = org_allbinary_animation_RotationAnimation.RotationAnimation.changeBasicColor;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "getBasicColorP") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "getBasicColorP").length > 0) alias getBasicColorP = org_allbinary_animation_RotationAnimation.RotationAnimation.getBasicColorP;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "getChangeBasicColor") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "getChangeBasicColor").length > 0) alias getChangeBasicColor = org_allbinary_animation_RotationAnimation.RotationAnimation.getChangeBasicColor;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "getChangeColor") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "getChangeColor").length > 0) alias getChangeColor = org_allbinary_animation_RotationAnimation.RotationAnimation.getChangeColor;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "getColor") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "getColor").length > 0) alias getColor = org_allbinary_animation_RotationAnimation.RotationAnimation.getColor;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "getDx") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "getDx").length > 0) alias getDx = org_allbinary_animation_RotationAnimation.RotationAnimation.getDx;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "getDy") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "getDy").length > 0) alias getDy = org_allbinary_animation_RotationAnimation.RotationAnimation.getDy;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "isThreed") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "isThreed").length > 0) alias isThreed = org_allbinary_animation_RotationAnimation.RotationAnimation.isThreed;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "nextFrame") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "nextFrame").length > 0) alias nextFrame = org_allbinary_animation_RotationAnimation.RotationAnimation.nextFrame;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "reset") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "reset").length > 0) alias reset = org_allbinary_animation_RotationAnimation.RotationAnimation.reset;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "setFrame") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "setFrame").length > 0) alias setFrame = org_allbinary_animation_RotationAnimation.RotationAnimation.setFrame;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "getFrame") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "getFrame").length > 0) alias getFrame = org_allbinary_animation_RotationAnimation.RotationAnimation.getFrame;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "getAnimationSize") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "getAnimationSize").length > 0) alias getAnimationSize = org_allbinary_animation_RotationAnimation.RotationAnimation.getAnimationSize;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "getSize") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "getSize").length > 0) alias getSize = org_allbinary_animation_RotationAnimation.RotationAnimation.getSize;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "previousFrame") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "previousFrame").length > 0) alias previousFrame = org_allbinary_animation_RotationAnimation.RotationAnimation.previousFrame;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "isLastFrame") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "isLastFrame").length > 0) alias isLastFrame = org_allbinary_animation_RotationAnimation.RotationAnimation.isLastFrame;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "setSequence") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "setSequence").length > 0) alias setSequence = org_allbinary_animation_RotationAnimation.RotationAnimation.setSequence;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "getSequence") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "getSequence").length > 0) alias getSequence = org_allbinary_animation_RotationAnimation.RotationAnimation.getSequence;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "getWidth") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "getWidth").length > 0) alias getWidth = org_allbinary_animation_RotationAnimation.RotationAnimation.getWidth;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "paintXY") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "paintXY").length > 0) alias paintXY = org_allbinary_animation_RotationAnimation.RotationAnimation.paintXY;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "paintThreedXYZ") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "paintThreedXYZ").length > 0) alias paintThreedXYZ = org_allbinary_animation_RotationAnimation.RotationAnimation.paintThreedXYZ;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "toString") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "toString").length > 0) alias toString = org_allbinary_animation_RotationAnimation.RotationAnimation.toString;
    

    this(int layoutIndex, int instanceId, ScaleProperties scaleProperties, BaseImageAnimationFactory animationInterfaceFactoryInterface, AnimationBehavior animationBehavior)
    {
        super(AngleInfo.getInstance(AngleFactory.getInstance().QUARTER_TOTAL_ANGLE), CircularIndexUtil.createInstance(4), animationBehavior);
        this.jfields_LazyImageRotationAnimation();
        this.layoutIndex = layoutIndex;
        this.instanceId = instanceId;
        this.animationInterfaceFactoryInterface = animationInterfaceFactoryInterface;
        ImageCache imageCache = ImageCacheFactory.getInstance();
        imageCache.add(this);
        this.scaleProperties = scaleProperties;
        this.NULL_INDEX_ANIMATION = jcast!(IndexedAnimation)(NullRotationAnimationFactory.getFactoryInstance().getInstance(0));
        class ActualRotationAnimation : org_allbinary_animation_RotationAnimation.RotationAnimation
        {
            private LazyImageRotationAnimation lazyImageRotationAnimation;
            private int index;
            static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "setFrame") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "setFrame").length > 0) alias setFrame = org_allbinary_animation_RotationAnimation.RotationAnimation.setFrame;
            static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "getFrame") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "getFrame").length > 0) alias getFrame = org_allbinary_animation_RotationAnimation.RotationAnimation.getFrame;
            static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "paintXY") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "paintXY").length > 0) alias paintXY = org_allbinary_animation_RotationAnimation.RotationAnimation.paintXY;
            static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "paintThreedXYZ") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "paintThreedXYZ").length > 0) alias paintThreedXYZ = org_allbinary_animation_RotationAnimation.RotationAnimation.paintThreedXYZ;
            

            this(LazyImageRotationAnimation lazyImageRotationAnimation)
            {
                super(AngleInfo.getInstance(AngleFactory.getInstance().QUARTER_TOTAL_ANGLE), CircularIndexUtil.createInstance(4), animationBehavior);
                this.lazyImageRotationAnimation = lazyImageRotationAnimation;
            }
            

            override void setFrame(int index)
            {
                this.index = index;
            }
            

            override int getFrame()
            {
                return this.index;
            }
            

            override void paintXY(Graphics graphics, int x, int y)
            {
                try {
                    ImageCacheFactory.getInstance().insertFirst(this.outer);
                    this.lazyImageRotationAnimation.animation = this.lazyImageRotationAnimation.NULL_INDEX_ANIMATION;
                } catch (JException e) {
                    LogUtil logUtil = LogUtil.getInstance();
                    logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
                }
            }
            

            override void paintThreedXYZ(Graphics graphics, int x, int y, int z)
            {
                try {
                    ImageCacheFactory.getInstance().insertFirst(this.outer);
                    this.lazyImageRotationAnimation.animation = this.lazyImageRotationAnimation.NULL_INDEX_ANIMATION;
                } catch (JException e) {
                    LogUtil logUtil = LogUtil.getInstance();
                    logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
                }
            }
        }
        this.animation = new ActualRotationAnimation(this);
    }
    

    void setRealAnimation()
    {
        try {
            IndexedAnimation animation = this.animation;
            this.animationInterfaceFactoryInterface.setInitialScale(this.scaleProperties);
            this.animation = jcast!(IndexedAnimation)(this.animationInterfaceFactoryInterface.getInstance(this.instanceId));
            this.animation.setState(animation);
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, LazyImageRotationAnimation.SET_REAL_ANIMATION, e);
        }
    }
    

    override void setScale(float scaleX, float scaleY)
    {
        this.animation.setScale(scaleX, scaleY);
    }
    

    override AnimationBehavior getAnimationBehavior()
    {
        return this.animation.getAnimationBehavior();
    }
    

    override void set(GL gl)
    {
        this.animation.set(gl);
    }
    

    override void setAlpha(int alpha)
    {
        this.animation.setAlpha(alpha);
    }
    

    override void setDx(int dx)
    {
        this.animation.setDx(dx);
    }
    

    override void setDy(int dy)
    {
        this.animation.setDy(dy);
    }
    

    override void setMaxScale(float maxScaleX, float maxScaleY)
    {
        this.animation.setMaxScale(maxScaleX, maxScaleY);
    }
    

    override void nextRotation()
    {
        RotationAnimation rotationAnimation = (jcast!(RotationAnimation)(this.animation));
        rotationAnimation.nextRotation();
    }
    

    override void previousRotation()
    {
        RotationAnimation rotationAnimation = (jcast!(RotationAnimation)(this.animation));
        rotationAnimation.previousRotation();
    }
    

    override void nextRotationX()
    {
        RotationAnimation rotationAnimation = (jcast!(RotationAnimation)(this.animation));
        rotationAnimation.nextRotationX();
    }
    

    override void previousRotationX()
    {
        RotationAnimation rotationAnimation = (jcast!(RotationAnimation)(this.animation));
        rotationAnimation.previousRotationX();
    }
    

    override void nextRotationZ()
    {
        RotationAnimation rotationAnimation = (jcast!(RotationAnimation)(this.animation));
        rotationAnimation.nextRotationZ();
    }
    

    override void previousRotationZ()
    {
        RotationAnimation rotationAnimation = (jcast!(RotationAnimation)(this.animation));
        rotationAnimation.previousRotationZ();
    }
    

    override void changeBasicColor(BasicColor basicColor)
    {
        this.animation.changeBasicColor(basicColor);
    }
    

    override BasicColor getBasicColorP()
    {
        return this.animation.getBasicColorP();
    }
    

    override BasicColor getChangeBasicColor()
    {
        return this.animation.getChangeBasicColor();
    }
    

    override int getChangeColor()
    {
        return this.animation.getChangeColor();
    }
    

    override int getColor()
    {
        return this.animation.getColor();
    }
    

    override int getDx()
    {
        return this.animation.getDx();
    }
    

    override int getDy()
    {
        return this.animation.getDy();
    }
    

    override bool isThreed()
    {
        return this.animation.isThreed();
    }
    

    override void nextFrame()
    {
        this.animation.nextFrame();
    }
    

    override void reset()
    {
        this.animation.reset();
    }
    

    override void setFrame(int index)
    {
        this.animation.setFrame(index);
    }
    

    override int getFrame()
    {
        return this.animation.getFrame();
    }
    

    override int getAnimationSize()
    {
        return this.animation.getAnimationSize();
    }
    

    override int getSize()
    {
        return this.animation.getSize();
    }
    

    override void previousFrame()
    {
        this.animation.previousFrame();
    }
    

    override bool isLastFrame()
    {
        return this.animation.isLastFrame();
    }
    

    override void setSequence(int[] sequence)
    {
        this.animation.setSequence(sequence);
    }
    

    override int[] getSequence()
    {
        return this.animation.getSequence();
    }
    

    override int getWidth()
    {
        return this.animation.getWidth();
    }
    

    override void paintXY(Graphics graphics, int x, int y)
    {
        try {
            this.animation.paintXY(graphics, x, y);
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
        }
    }
    

    override void paintThreedXYZ(Graphics graphics, int x, int y, int z)
    {
        try {
            this.animation.paintThreedXYZ(graphics, x, y, z);
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
        }
    }
    

    override string toString()
    {
        CommonSeps commonSeps = CommonSeps.getInstance();
        Image image = this.animationInterfaceFactoryInterface.getImage();
        return jstr(new StringMaker().append(super.toString()).append(commonSeps.SPACE).append(image.getName()).append(commonSeps.SPACE).appendint(cast(int) (image.getWidth())).append(commonSeps.SPACE).appendint(image.getHeight()));
    }
}

