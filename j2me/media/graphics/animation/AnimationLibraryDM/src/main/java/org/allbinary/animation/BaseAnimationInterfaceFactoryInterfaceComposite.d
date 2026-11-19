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
module org_allbinary_animation_BaseAnimationInterfaceFactoryInterfaceComposite;

import jall;
static import org_allbinary_media_ScaleProperties;
static import org_allbinary_animation_AnimationInterfaceFactoryInterface;
static import org_allbinary_animation_BasicAnimationInterfaceFactoryInterface;
static import org_allbinary_animation_NullAnimationFactory;
static import org_allbinary_animation_Animation;

class BaseAnimationInterfaceFactoryInterfaceComposite : JObjectBase, org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface
{
    alias ScaleProperties = org_allbinary_media_ScaleProperties.ScaleProperties;
    alias AnimationInterfaceFactoryInterface = org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface;
    alias BasicAnimationInterfaceFactoryInterface = org_allbinary_animation_BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface;
    alias NullAnimationFactory = org_allbinary_animation_NullAnimationFactory.NullAnimationFactory;
    alias Animation = org_allbinary_animation_Animation.Animation;
    private BasicAnimationInterfaceFactoryInterface[] basicAnimationInterfaceFactoryInterfaceArray;
    

    this(BasicAnimationInterfaceFactoryInterface[] basicAnimationInterfaceFactoryInterfaceArray)
    {
        this.basicAnimationInterfaceFactoryInterfaceArray = basicAnimationInterfaceFactoryInterfaceArray;
    }
    

    Animation getInstance(int instanceId)
    {
        return NullAnimationFactory.getFactoryInstance().getInstance(0);
    }
    

    BasicAnimationInterfaceFactoryInterface[] getBasicAnimationInterfaceFactoryInterfaceArray()
    {
        return this.basicAnimationInterfaceFactoryInterfaceArray;
    }
    

    void setBasicAnimationInterfaceFactoryInterfaceArray(BasicAnimationInterfaceFactoryInterface[] basicAnimationInterfaceFactoryInterfaceArray)
    {
        this.basicAnimationInterfaceFactoryInterfaceArray = basicAnimationInterfaceFactoryInterfaceArray;
    }
    

    void setInitialScale(ScaleProperties scaleProperties)
    {
    }
}

