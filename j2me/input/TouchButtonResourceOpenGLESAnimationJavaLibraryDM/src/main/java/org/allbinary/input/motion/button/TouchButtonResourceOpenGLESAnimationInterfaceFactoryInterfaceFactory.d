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
module org_allbinary_input_motion_button_TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory;

import jall;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_graphics_opengles_OpenGLFeatureFactory;
static import org_allbinary_image_opengles_OpenGLImageCacheFactory;
static import org_allbinary_input_motion_button_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory;

class TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory : org_allbinary_input_motion_button_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory
{
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias OpenGLFeatureFactory = org_allbinary_graphics_opengles_OpenGLFeatureFactory.OpenGLFeatureFactory;
    alias OpenGLImageCacheFactory = org_allbinary_image_opengles_OpenGLImageCacheFactory.OpenGLImageCacheFactory;
    alias TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory = org_allbinary_input_motion_button_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory;
    static if (__traits(hasMember, org_allbinary_input_motion_button_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory, "init_") && __traits(getOverloads, org_allbinary_input_motion_button_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory, "init_").length > 0) alias init_ = org_allbinary_input_motion_button_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.init_;
    static if (__traits(hasMember, org_allbinary_input_motion_button_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory, "isFeature") && __traits(getOverloads, org_allbinary_input_motion_button_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory, "isFeature").length > 0) alias isFeature = org_allbinary_input_motion_button_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.isFeature;
    

    this()
    {
        super("OpenGL TouchButton Animations");
    }
    

    override void init_(int level)
    {
        super.initImageCache(OpenGLImageCacheFactory.getInstance(), level);
    }
    

    override bool isFeature()
    {
        if (Features.getInstance().isDefault(OpenGLFeatureFactory.getInstance().OPENGL)) {
            return true;
        } else {
            return false;
        }
        return false;
    }
}

