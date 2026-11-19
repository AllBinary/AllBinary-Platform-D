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
module org_allbinary_animation_IndependentVectorExplosionRotationAnimationFactory;

import jall;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_vector_VectorInfo;
static import org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface;
static import org_allbinary_animation_VectorAnimationFactoryInterface;
static import org_allbinary_animation_VectorRotationGenerator;
static import org_allbinary_animation_VectorExplosionGenerator;
static import org_allbinary_animation_IndexedAnimation;
static import org_allbinary_animation_Animation;

class IndependentVectorExplosionRotationAnimationFactory : JObjectBase, org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface.ProceduralAnimationInterfaceFactoryInterface
{
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias VectorInfo = org_allbinary_vector_VectorInfo.VectorInfo;
    alias ProceduralAnimationInterfaceFactoryInterface = org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface.ProceduralAnimationInterfaceFactoryInterface;
    alias VectorAnimationFactoryInterface = org_allbinary_animation_VectorAnimationFactoryInterface.VectorAnimationFactoryInterface;
    alias VectorRotationGenerator = org_allbinary_animation_VectorRotationGenerator.VectorRotationGenerator;
    alias VectorExplosionGenerator = org_allbinary_animation_VectorExplosionGenerator.VectorExplosionGenerator;
    alias IndexedAnimation = org_allbinary_animation_IndexedAnimation.IndexedAnimation;
    alias Animation = org_allbinary_animation_Animation.Animation;
    private int[][][] framePoints;
    private VectorInfo vectorInfo;
    private BasicColor basicColor;
    private VectorAnimationFactoryInterface vectorAnimationFactoryInterface;
    private VectorExplosionGenerator vectorExplosionGenerator;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_IndependentVectorExplosionRotationAnimationFactory()
{
    this.framePoints = NullUtil.getInstance().NULL_INT_ARRAY_ARRAY_ARRAY;
    this.vectorExplosionGenerator = VectorExplosionGenerator.getInstance_jstatic();
}
    

    this(VectorInfo vectorInfo, BasicColor basicColor, VectorAnimationFactoryInterface vectorAnimationFactoryInterface)
    {
        this.jfields_IndependentVectorExplosionRotationAnimationFactory();
        this.vectorInfo = vectorInfo;
        this.basicColor = basicColor;
        this.vectorAnimationFactoryInterface = vectorAnimationFactoryInterface;
        this.init_();
    }
    

    void init_()
    {
        this.framePoints = VectorRotationGenerator.getInstance_jstatic().getInstance(this.vectorInfo);
    }
    

    Animation getInstanceAnimation(Animation animationInterface)
    {
        int frame = 0;
        if (animationInterface !is null) {
            IndexedAnimation rotationAnimationInterface = jcast!(IndexedAnimation)(animationInterface);
            frame = rotationAnimationInterface.getFrame();
        }
        int[][][] points = this.vectorExplosionGenerator.getInstance(this.framePoints[frame], 6, this.vectorExplosionGenerator.ROTATION);
        return this.vectorAnimationFactoryInterface.getInstance(points, this.basicColor);
    }
}

