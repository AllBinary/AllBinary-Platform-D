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
module org_allbinary_animation_resource_FeatureResourceAnimationInterfaceFactoryInterface;

import jall;
static import org_allbinary_game_configuration_feature_GameFeatureControlledInterface;
static import org_allbinary_game_resource_RectangleResourceFactoryInterface;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_animation_resource_ResourceAnimationInterfaceFactoryInterface;

interface FeatureResourceAnimationInterfaceFactoryInterface : JObject, org_allbinary_animation_resource_ResourceAnimationInterfaceFactoryInterface.ResourceAnimationInterfaceFactoryInterface, org_allbinary_game_resource_RectangleResourceFactoryInterface.RectangleResourceFactoryInterface, org_allbinary_game_configuration_feature_GameFeatureControlledInterface.GameFeatureControlledInterface
{
    alias GameFeatureControlledInterface = org_allbinary_game_configuration_feature_GameFeatureControlledInterface.GameFeatureControlledInterface;
    alias RectangleResourceFactoryInterface = org_allbinary_game_resource_RectangleResourceFactoryInterface.RectangleResourceFactoryInterface;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias ResourceAnimationInterfaceFactoryInterface = org_allbinary_animation_resource_ResourceAnimationInterfaceFactoryInterface.ResourceAnimationInterfaceFactoryInterface;
    ABHashtable getHashtable();
}

