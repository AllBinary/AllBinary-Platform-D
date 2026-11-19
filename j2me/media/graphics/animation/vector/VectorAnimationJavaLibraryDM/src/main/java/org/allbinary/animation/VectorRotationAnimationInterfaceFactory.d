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
module org_allbinary_animation_VectorRotationAnimationInterfaceFactory;

import jall;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_media_ScaleProperties;
static import org_allbinary_animation_AnimationInterfaceFactoryInterface;
static import org_allbinary_animation_AnimationBehaviorFactory;
static import org_allbinary_animation_VectorRotationAnimation;
static import org_allbinary_animation_Animation;

class VectorRotationAnimationInterfaceFactory : JObjectBase, org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface
{
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias ScaleProperties = org_allbinary_media_ScaleProperties.ScaleProperties;
    alias AnimationInterfaceFactoryInterface = org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface;
    alias AnimationBehaviorFactory = org_allbinary_animation_AnimationBehaviorFactory.AnimationBehaviorFactory;
    alias VectorRotationAnimation = org_allbinary_animation_VectorRotationAnimation.VectorRotationAnimation;
    alias Animation = org_allbinary_animation_Animation.Animation;
    private int[][][] currentPoints;
    private BasicColor basicColor;
    AnimationBehaviorFactory animationBehaviorFactory;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_VectorRotationAnimationInterfaceFactory()
{
    this.currentPoints = NullUtil.getInstance().NULL_INT_ARRAY_ARRAY_ARRAY;
    this.basicColor = BasicColorFactory.getInstance().WHITE;
}
    

    this(int[][][] currentPoints, BasicColor basicColor, AnimationBehaviorFactory animationBehaviorFactory)
    {
        this.jfields_VectorRotationAnimationInterfaceFactory();
        this.currentPoints = currentPoints;
        this.setBasicColorP(basicColor);
        this.animationBehaviorFactory = animationBehaviorFactory;
    }
    

    Animation getInstance(int instanceId)
    {
        return new VectorRotationAnimation(this.currentPoints, this.getBasicColorP(), this.animationBehaviorFactory.getOrCreateInstance());
    }
    

    void setBasicColorP(BasicColor basicColor)
    {
        this.basicColor = basicColor;
    }
    

    BasicColor getBasicColorP()
    {
        return this.basicColor;
    }
    

    void setInitialScale(ScaleProperties scaleProperties)
    {
    }
}

