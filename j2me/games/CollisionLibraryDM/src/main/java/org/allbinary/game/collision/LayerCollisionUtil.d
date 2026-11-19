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
module org_allbinary_game_collision_LayerCollisionUtil;

import jall;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_configuration_feature_GameFeatureFactory;
static import org_allbinary_graphics_opengles_OpenGLFeatureUtil;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_game_collision_CollisionProcessor;
static import org_allbinary_game_collision_Collision2DProcessor;
static import org_allbinary_game_collision_CollisionThreedProcessor;

class LayerCollisionUtil : JObjectBase
{
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias GameFeatureFactory = org_allbinary_game_configuration_feature_GameFeatureFactory.GameFeatureFactory;
    alias OpenGLFeatureUtil = org_allbinary_graphics_opengles_OpenGLFeatureUtil.OpenGLFeatureUtil;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias CollisionProcessor = org_allbinary_game_collision_CollisionProcessor.CollisionProcessor;
    alias Collision2DProcessor = org_allbinary_game_collision_Collision2DProcessor.Collision2DProcessor;
    alias CollisionThreedProcessor = org_allbinary_game_collision_CollisionThreedProcessor.CollisionThreedProcessor;
    private CollisionProcessor collisionProcessor;
    private static __gshared LayerCollisionUtil jcell_instance;
    private static ref LayerCollisionUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new LayerCollisionUtil();
}
    

    static LayerCollisionUtil getInstance()
    {
        return LayerCollisionUtil.instance;
    }
    

    this()
    {
        Features features = Features.getInstance();
        GameFeatureFactory gameFeatureFactory = GameFeatureFactory.getInstance();
        if (OpenGLFeatureUtil.getInstance().isAnyThreed() && !features.isFeature(gameFeatureFactory.COLLISIONS_FORCED_TWO_DIMENSIONAL)) {
            this.collisionProcessor = new CollisionThreedProcessor();
        } else {
            this.collisionProcessor = new Collision2DProcessor();
        }
    }
    

    bool isCollision(AllBinaryLayer myLayer, AllBinaryLayer myLayer2)
    {
        return this.collisionProcessor.isCollision(myLayer, myLayer2);
    }
}

