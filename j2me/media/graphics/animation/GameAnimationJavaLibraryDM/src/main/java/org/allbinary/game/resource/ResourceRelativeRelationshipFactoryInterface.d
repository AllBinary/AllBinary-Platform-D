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
module org_allbinary_game_resource_ResourceRelativeRelationshipFactoryInterface;

import jall;
static import org_allbinary_game_configuration_feature_GameFeatureControlledInterface;
static import org_allbinary_graphics_RelativeRelationship;
static import org_allbinary_util_BasicArrayList;

interface ResourceRelativeRelationshipFactoryInterface : JObject, org_allbinary_game_configuration_feature_GameFeatureControlledInterface.GameFeatureControlledInterface
{
    alias GameFeatureControlledInterface = org_allbinary_game_configuration_feature_GameFeatureControlledInterface.GameFeatureControlledInterface;
    alias RelativeRelationship = org_allbinary_graphics_RelativeRelationship.RelativeRelationship;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    BasicArrayList getResourceRelativeRelationshipList(string resource);
    void addResourceRelativeRelationship(string resource, RelativeRelationship relativeRelationship);
}

