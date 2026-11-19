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
module org_allbinary_animation_NullAnimationFactory;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_media_ScaleProperties;
static import org_allbinary_animation_AnimationInterfaceFactoryInterface;
static import org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface;
static import org_allbinary_animation_Animation;

class NullAnimationFactory : JObjectBase, org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface, org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface.ProceduralAnimationInterfaceFactoryInterface
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias ScaleProperties = org_allbinary_media_ScaleProperties.ScaleProperties;
    alias AnimationInterfaceFactoryInterface = org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface;
    alias ProceduralAnimationInterfaceFactoryInterface = org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface.ProceduralAnimationInterfaceFactoryInterface;
    alias Animation = org_allbinary_animation_Animation.Animation;
    private Animation NULL_ANIMATION;
    Animation[] EMPTY_ARRAY;
    private static __gshared NullAnimationFactory jcell_NULL_NOT_FOR_USE_ANIMATION_FACTORY;
    static ref NullAnimationFactory NULL_NOT_FOR_USE_ANIMATION_FACTORY() { jclinit(); return jcell_NULL_NOT_FOR_USE_ANIMATION_FACTORY; }
    private static __gshared NullAnimationFactory jcell_NULL_ANIMATION_FACTORY;
    private static ref NullAnimationFactory NULL_ANIMATION_FACTORY() { jclinit(); return jcell_NULL_ANIMATION_FACTORY; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_NOT_FOR_USE_ANIMATION_FACTORY = new NullAnimationFactory();
    jcell_NULL_ANIMATION_FACTORY = new NullAnimationFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_NullAnimationFactory()
{
    this.NULL_ANIMATION = new class Animation
    {

        override void paintXY(Graphics graphics, int x, int y)
        {
        }
    };
    this.EMPTY_ARRAY = new Animation[](0);
}
    

    this()
    {
        this.jfields_NullAnimationFactory();
    }
    

    static NullAnimationFactory getFactoryInstance()
    {
        return NullAnimationFactory.NULL_ANIMATION_FACTORY;
    }
    

    Animation getInstance(int instanceId)
    {
        return this.NULL_ANIMATION;
    }
    

    Animation getInstanceAnimation(Animation animationInterface)
    {
        return this.NULL_ANIMATION;
    }
    

    void setInitialScale(ScaleProperties scaleProperties)
    {
    }
}

