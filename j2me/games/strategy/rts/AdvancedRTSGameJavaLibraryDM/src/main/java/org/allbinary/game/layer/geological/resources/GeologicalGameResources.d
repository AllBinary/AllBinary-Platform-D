/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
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
module org_allbinary_game_layer_geological_resources_GeologicalGameResources;

import jall;
static import org_allbinary_game_layer_resources_BasicGameResources;
static import org_allbinary_game_layer_resources_GameGraphicsResourceUtil;
static import org_allbinary_AndroidUtil;
static import org_allbinary_game_configuration_feature_GraphicsFeatureFactory;
static import org_allbinary_logic_NullUtil;

class GeologicalGameResources : org_allbinary_game_layer_resources_BasicGameResources.BasicGameResources
{
    alias BasicGameResources = org_allbinary_game_layer_resources_BasicGameResources.BasicGameResources;
    alias GameGraphicsResourceUtil = org_allbinary_game_layer_resources_GameGraphicsResourceUtil.GameGraphicsResourceUtil;
    alias AndroidUtil = org_allbinary_AndroidUtil.AndroidUtil;
    alias GraphicsFeatureFactory = org_allbinary_game_configuration_feature_GraphicsFeatureFactory.GraphicsFeatureFactory;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    private static __gshared JObject jcell_instance;
    private static ref JObject instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = NullUtil.getInstance().NULL_OBJECT;
}
    static if (__traits(hasMember, org_allbinary_game_layer_resources_BasicGameResources.BasicGameResources, "append") && __traits(getOverloads, org_allbinary_game_layer_resources_BasicGameResources.BasicGameResources, "append").length > 0) alias append = org_allbinary_game_layer_resources_BasicGameResources.BasicGameResources.append;
    static if (__traits(hasMember, org_allbinary_game_layer_resources_BasicGameResources.BasicGameResources, "getString") && __traits(getOverloads, org_allbinary_game_layer_resources_BasicGameResources.BasicGameResources, "getString").length > 0) alias getString = org_allbinary_game_layer_resources_BasicGameResources.BasicGameResources.getString;
    

    static BasicGameResources getInstance()
    {
        if (GeologicalGameResources.instance is NullUtil.getInstance().NULL_OBJECT) {
            GeologicalGameResources.instance = new GeologicalGameResources();
        }
        return jcast!(GeologicalGameResources)(GeologicalGameResources.instance);
    }
    

    this()
    {
        string ROOT = "/resource";
        string SMALL = "_20_by_20.png";
        string MEDIUM = SMALL;
        string SIZE_FOUR = SMALL;
        string SIZE_FIVE = SMALL;
        string SIZE_SIX = SMALL;
        string[] SIZE = jtyped(cast(string[])[SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX]);
        super.init_(ROOT, SIZE);
    }
    

    override void append(string ROOT, string sizeString)
    {
        super.append(ROOT, sizeString);
    }
    

    override string getString()
    {
        if (AndroidUtil.isAndroid()) {
            return GameGraphicsResourceUtil.getInstance().getStringForFeature(GraphicsFeatureFactory.getInstance().SPRITE_QUARTER_ROTATION_GRAPHICS);
        } else {
            return super.getString();
        }
        return null;
    }
}

