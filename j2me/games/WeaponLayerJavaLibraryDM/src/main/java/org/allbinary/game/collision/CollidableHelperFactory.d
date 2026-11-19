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
module org_allbinary_game_collision_CollidableHelperFactory;

import jall;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_configuration_feature_GameFeatureFactory;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_game_collision_SourceCollisionHelper;
static import org_allbinary_game_collision_CollisionHelper;

class CollidableHelperFactory : JObjectBase
{
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias GameFeatureFactory = org_allbinary_game_configuration_feature_GameFeatureFactory.GameFeatureFactory;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias SourceCollisionHelper = org_allbinary_game_collision_SourceCollisionHelper.SourceCollisionHelper;
    alias CollisionHelper = org_allbinary_game_collision_CollisionHelper.CollisionHelper;
    

    static CollisionHelper getInstance()
    {
        if (Features.getInstance().isFeature(GameFeatureFactory.getInstance().COLLISIONS_WITH_SOURCE)) {
            return new CollisionHelper(AllBinaryLayer.NULL_ALLBINARY_LAYER);
        } else {
            return new SourceCollisionHelper(AllBinaryLayer.NULL_ALLBINARY_LAYER);
        }
        return null;
    }
}

