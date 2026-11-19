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
module org_allbinary_animation_VectorExplosionAnimationFactory;

import jall;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface;
static import org_allbinary_animation_VectorExplosionGenerator;
static import org_allbinary_animation_AnimationBehaviorFactory;
static import org_allbinary_animation_VectorAnimationInterface;
static import org_allbinary_animation_VectorRotationAnimation;
static import org_allbinary_animation_Animation;

class VectorExplosionAnimationFactory : JObjectBase, org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface.ProceduralAnimationInterfaceFactoryInterface
{
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias ProceduralAnimationInterfaceFactoryInterface = org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface.ProceduralAnimationInterfaceFactoryInterface;
    alias VectorExplosionGenerator = org_allbinary_animation_VectorExplosionGenerator.VectorExplosionGenerator;
    alias AnimationBehaviorFactory = org_allbinary_animation_AnimationBehaviorFactory.AnimationBehaviorFactory;
    alias VectorAnimationInterface = org_allbinary_animation_VectorAnimationInterface.VectorAnimationInterface;
    alias VectorRotationAnimation = org_allbinary_animation_VectorRotationAnimation.VectorRotationAnimation;
    alias Animation = org_allbinary_animation_Animation.Animation;
    private VectorExplosionGenerator vectorExplosionGenerator;
    private BasicColor basicColor;
    AnimationBehaviorFactory animationBehaviorFactory;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_VectorExplosionAnimationFactory()
{
    this.vectorExplosionGenerator = VectorExplosionGenerator.getInstance_jstatic();
    this.basicColor = BasicColorFactory.getInstance().WHITE;
}
    

    this(BasicColor basicColor, AnimationBehaviorFactory animationBehaviorFactory)
    {
        this.jfields_VectorExplosionAnimationFactory();
        this.animationBehaviorFactory = animationBehaviorFactory;
        this.setBasicColorP(basicColor);
    }
    

    Animation getInstanceAnimation(Animation animationInterface)
    {
        VectorAnimationInterface vectorRotationAnimationInterface = jcast!(VectorAnimationInterface)(animationInterface);
        int frame = vectorRotationAnimationInterface.getFrame();
        int[][] framePoints = vectorRotationAnimationInterface.getPoints(frame);
        int[][][] points = this.vectorExplosionGenerator.getInstance(framePoints, 6, this.vectorExplosionGenerator.ROTATION);
        return new VectorRotationAnimation(points, this.getBasicColorP(), this.animationBehaviorFactory.getOrCreateInstance());
    }
    

    private void setBasicColorP(BasicColor basicColor)
    {
        this.basicColor = basicColor;
    }
    

    private BasicColor getBasicColorP()
    {
        return this.basicColor;
    }
}

