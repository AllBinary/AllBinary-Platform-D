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
module org_allbinary_game_layer_unit_UnitGameResources;

import jall;
static import org_allbinary_game_layer_resources_BasicGameResources;
static import org_allbinary_game_layer_resources_GameGraphicsResourceUtil;
static import org_allbinary_AndroidUtil;
static import org_allbinary_game_configuration_feature_GraphicsFeatureFactory;
static import org_allbinary_logic_string_StringUtil;

class UnitGameResources : org_allbinary_game_layer_resources_BasicGameResources.BasicGameResources
{
    alias BasicGameResources = org_allbinary_game_layer_resources_BasicGameResources.BasicGameResources;
    alias GameGraphicsResourceUtil = org_allbinary_game_layer_resources_GameGraphicsResourceUtil.GameGraphicsResourceUtil;
    alias AndroidUtil = org_allbinary_AndroidUtil.AndroidUtil;
    alias GraphicsFeatureFactory = org_allbinary_game_configuration_feature_GraphicsFeatureFactory.GraphicsFeatureFactory;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    string NAME;
    string RESOURCE_ICON_ANIMATION;
    string RESOURCE_ICON_BUILD;
    string RESOURCE_ICON;
    private string ICON_SIZE = "_64_by_64.png";
    enum string ICON = "_icon";
    enum string BUILD = "_build";
    enum string DESTROY = "_destroy";
    private static __gshared string jcell_ICON_BUILD;
    private static ref string ICON_BUILD() { jclinit(); return jcell_ICON_BUILD; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_ICON_BUILD = "_icon" ~ UnitGameResources.BUILD;
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_UnitGameResources()
{
    this.NAME = StringUtil.getInstance().EMPTY_STRING;
    this.RESOURCE_ICON_ANIMATION = StringUtil.getInstance().EMPTY_STRING;
    this.RESOURCE_ICON_BUILD = StringUtil.getInstance().EMPTY_STRING;
    this.RESOURCE_ICON = StringUtil.getInstance().EMPTY_STRING;
}
    static if (__traits(hasMember, org_allbinary_game_layer_resources_BasicGameResources.BasicGameResources, "append") && __traits(getOverloads, org_allbinary_game_layer_resources_BasicGameResources.BasicGameResources, "append").length > 0) alias append = org_allbinary_game_layer_resources_BasicGameResources.BasicGameResources.append;
    static if (__traits(hasMember, org_allbinary_game_layer_resources_BasicGameResources.BasicGameResources, "getString") && __traits(getOverloads, org_allbinary_game_layer_resources_BasicGameResources.BasicGameResources, "getString").length > 0) alias getString = org_allbinary_game_layer_resources_BasicGameResources.BasicGameResources.getString;
    

    this()
    {
        this.jfields_UnitGameResources();
    }
    

    override void append(string ROOT, string sizeString)
    {
        super.append(ROOT, sizeString);
        string string_ = GameGraphicsResourceUtil.getInstance().getName();
        BasicGameResources.stringBuffer.delete_(0, BasicGameResources.stringBuffer.length());
        BasicGameResources.stringBuffer.append(ROOT);
        BasicGameResources.stringBuffer.append(UnitGameResources.DESTROY);
        BasicGameResources.stringBuffer.append(string_);
        BasicGameResources.stringBuffer.append(sizeString);
        this.RESOURCE_DESTROY = jstr(BasicGameResources.stringBuffer);
        BasicGameResources.stringBuffer.delete_(0, BasicGameResources.stringBuffer.length());
        BasicGameResources.stringBuffer.append(UnitGameResources.ICON);
        BasicGameResources.stringBuffer.append(ROOT);
        this.RESOURCE_ICON_ANIMATION = jstr(BasicGameResources.stringBuffer);
        BasicGameResources.stringBuffer.delete_(0, BasicGameResources.stringBuffer.length());
        BasicGameResources.stringBuffer.append(ROOT);
        BasicGameResources.stringBuffer.append(UnitGameResources.ICON);
        BasicGameResources.stringBuffer.append(string_);
        BasicGameResources.stringBuffer.append(this.ICON_SIZE);
        this.RESOURCE_ICON = jstr(BasicGameResources.stringBuffer);
        BasicGameResources.stringBuffer.delete_(0, BasicGameResources.stringBuffer.length());
        BasicGameResources.stringBuffer.append(ROOT);
        BasicGameResources.stringBuffer.append(UnitGameResources.ICON_BUILD);
        BasicGameResources.stringBuffer.append(string_);
        BasicGameResources.stringBuffer.append(this.ICON_SIZE);
        this.RESOURCE_ICON_BUILD = jstr(BasicGameResources.stringBuffer);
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

