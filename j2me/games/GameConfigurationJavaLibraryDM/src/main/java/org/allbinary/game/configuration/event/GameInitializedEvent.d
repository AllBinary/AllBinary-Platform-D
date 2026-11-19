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
module org_allbinary_game_configuration_event_GameInitializedEvent;

import jall;
static import org_allbinary_game_resource_ResourceLoadingLevel;
static import org_allbinary_game_resource_ResourceLoadingLevelFactory;
static import org_allbinary_logic_util_event_AllBinaryEventObject;

class GameInitializedEvent : org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject
{
    alias ResourceLoadingLevel = org_allbinary_game_resource_ResourceLoadingLevel.ResourceLoadingLevel;
    alias ResourceLoadingLevelFactory = org_allbinary_game_resource_ResourceLoadingLevelFactory.ResourceLoadingLevelFactory;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    private ResourceLoadingLevel resourceLoadingLevel;
    private int level;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GameInitializedEvent()
{
    this.resourceLoadingLevel = ResourceLoadingLevelFactory.getInstance().LEVEL;
}
    

    this(JObject anyType)
    {
        super(anyType);
        this.jfields_GameInitializedEvent();
    }
    

    void setLevel(int level)
    {
        this.level = level;
        this.resourceLoadingLevel = ResourceLoadingLevelFactory.getInstance().LEVEL;
    }
    

    int getLevel()
    {
        return this.level;
    }
    

    void setResourceLoadingLevel(ResourceLoadingLevel resourceLoadingLevel)
    {
        this.resourceLoadingLevel = resourceLoadingLevel;
        this.level = this.resourceLoadingLevel.getLevel();
    }
    

    ResourceLoadingLevel getResourceLoadingLevel()
    {
        return this.resourceLoadingLevel;
    }
}

