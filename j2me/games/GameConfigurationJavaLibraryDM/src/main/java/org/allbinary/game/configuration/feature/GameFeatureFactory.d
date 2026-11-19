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
module org_allbinary_game_configuration_feature_GameFeatureFactory;

import jall;
static import org_allbinary_game_configuration_feature_GameFeature;
static import org_allbinary_game_configuration_feature_Feature;

class GameFeatureFactory : JObjectBase
{
    alias GameFeature = org_allbinary_game_configuration_feature_GameFeature.GameFeature;
    alias Feature = org_allbinary_game_configuration_feature_Feature.Feature;
    GameFeature SOUND;
    GameFeature MUSIC;
    Feature SCREEN_SHAKE;
    Feature POST_IMAGE_LOADING_MODIFICATION;
    GameFeature HEALTH_BARS;
    GameFeature DAMAGE_FLOATERS;
    GameFeature GAME_INPUT_LAYER_PROCESSOR;
    GameFeature ARTIFICIAL_INTELLEGENCE_PROCESSOR;
    GameFeature COLLIDABLE_INTERFACE_LAYER_PROCESSOR;
    GameFeature TICKABLE_LAYER_PROCESSOR;
    GameFeature CHEATING;
    GameFeature DROPPED_ITEMS;
    GameFeature DROPPED_ITEMS_FROM_DEATH;
    GameFeature TEST_DESTROYED_LAYER_PROCESSOR;
    GameFeature COLLISIONS_WITH_SOURCE;
    GameFeature COLLISIONS_FORCED_TWO_DIMENSIONAL;
    private static __gshared GameFeatureFactory jcell_instance;
    private static ref GameFeatureFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GameFeatureFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GameFeatureFactory()
{
    this.SOUND = new GameFeature("Sound");
    this.MUSIC = new GameFeature("Music");
    this.SCREEN_SHAKE = new Feature("Screen Shake");
    this.POST_IMAGE_LOADING_MODIFICATION = new Feature("Post Image Loading Modification (Scaling, Rotation, or Other)");
    this.HEALTH_BARS = new GameFeature("Health Bars");
    this.DAMAGE_FLOATERS = new GameFeature("Damage Floaters");
    this.GAME_INPUT_LAYER_PROCESSOR = new GameFeature("Game Input Layer Processor");
    this.ARTIFICIAL_INTELLEGENCE_PROCESSOR = new GameFeature("Artificial Intelligence Layer Processor");
    this.COLLIDABLE_INTERFACE_LAYER_PROCESSOR = new GameFeature("Collidable Interface Layer Processor");
    this.TICKABLE_LAYER_PROCESSOR = new GameFeature("Tickable Layer Processor");
    this.CHEATING = new GameFeature("Cheating");
    this.DROPPED_ITEMS = new GameFeature("Drops");
    this.DROPPED_ITEMS_FROM_DEATH = new GameFeature("Drops from Dead");
    this.TEST_DESTROYED_LAYER_PROCESSOR = new GameFeature("Destroyed Layer Processor");
    this.COLLISIONS_WITH_SOURCE = new GameFeature("Allow Collisions With Source");
    this.COLLISIONS_FORCED_TWO_DIMENSIONAL = new GameFeature("Collisions Forced Two Dimensional");
}
    

    static GameFeatureFactory getInstance()
    {
        return GameFeatureFactory.instance;
    }
    

    this()
    {
        this.jfields_GameFeatureFactory();
    }
}

