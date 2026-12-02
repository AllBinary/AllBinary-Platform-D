/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
module org_allbinary_game_layer_unit_DecalAnimationInterfaceFactory;

import jall;
static import org_allbinary_game_layer_resources_BasicGameResources;
static import org_allbinary_animation_AnimationInterfaceFactoryInterface;
static import org_allbinary_animation_FeaturedAnimationInterfaceFactoryInterfaceFactory;
static import org_allbinary_animation_NullRotationAnimationFactory;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;

class DecalAnimationInterfaceFactory : JObjectBase
{
    alias BasicGameResources = org_allbinary_game_layer_resources_BasicGameResources.BasicGameResources;
    alias AnimationInterfaceFactoryInterface = org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface;
    alias FeaturedAnimationInterfaceFactoryInterfaceFactory = org_allbinary_animation_FeaturedAnimationInterfaceFactoryInterfaceFactory.FeaturedAnimationInterfaceFactoryInterfaceFactory;
    alias NullRotationAnimationFactory = org_allbinary_animation_NullRotationAnimationFactory.NullRotationAnimationFactory;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    private static __gshared DecalAnimationInterfaceFactory jcell_instance;
    private static ref DecalAnimationInterfaceFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new DecalAnimationInterfaceFactory();
}
    

    static DecalAnimationInterfaceFactory getInstance()
    {
        return DecalAnimationInterfaceFactory.instance;
    }
    

    AnimationInterfaceFactoryInterface getAnimationFactory(BasicGameResources basicGameResources, BasicColor basicColor)
    {
        AnimationInterfaceFactoryInterface animationInterfaceFactoryInterface;
        if (basicColor is BasicColorFactory.getInstance().RED) {
            animationInterfaceFactoryInterface = jcast!(AnimationInterfaceFactoryInterface)(FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().get(basicGameResources.RESOURCE));
        } else {
            animationInterfaceFactoryInterface = NullRotationAnimationFactory.getFactoryInstance();
        }
        return animationInterfaceFactoryInterface;
    }
}

