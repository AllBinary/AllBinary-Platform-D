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
module org_allbinary_game_resource_ResourceLoadingLevelFactory;

import jall;
static import org_allbinary_game_resource_ResourceLoadingLevel;

class ResourceLoadingLevelFactory : JObjectBase
{
    alias ResourceLoadingLevel = org_allbinary_game_resource_ResourceLoadingLevel.ResourceLoadingLevel;
    ResourceLoadingLevel LOAD_EARLY;
    ResourceLoadingLevel LOAD_TOUCH;
    ResourceLoadingLevel LOAD_GAME;
    ResourceLoadingLevel LEVEL;
    ResourceLoadingLevel MAX_LEVEL;
    ResourceLoadingLevel LOAD_ALL;
    private ResourceLoadingLevel[] RESOURCE_LOADING_LEVEL_ARRAY;
    private static __gshared ResourceLoadingLevelFactory jcell_instance;
    private static ref ResourceLoadingLevelFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ResourceLoadingLevelFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ResourceLoadingLevelFactory()
{
    this.LOAD_EARLY = new ResourceLoadingLevel("Load Early", Integer.MAX_VALUE);
    this.LOAD_TOUCH = new ResourceLoadingLevel("Load Touch", Integer.MAX_VALUE - 1);
    this.LOAD_GAME = new ResourceLoadingLevel("Load Game", Integer.MAX_VALUE - 2);
    this.LEVEL = new ResourceLoadingLevel("Level", Integer.MAX_VALUE - 99);
    this.MAX_LEVEL = new ResourceLoadingLevel("Max Level", Integer.MAX_VALUE - 100);
    this.LOAD_ALL = new ResourceLoadingLevel("Load All", -1);
    this.RESOURCE_LOADING_LEVEL_ARRAY = jtyped(cast(ResourceLoadingLevel[])[this.LOAD_ALL, this.MAX_LEVEL, this.LEVEL, this.LOAD_GAME, this.LOAD_TOUCH, this.LOAD_EARLY]);
}

this()
{
    this.jfields_ResourceLoadingLevelFactory();
}
    

    static ResourceLoadingLevelFactory getInstance()
    {
        return ResourceLoadingLevelFactory.instance;
    }
    

    string getLevelString(int level)
    {
        for (int index = 0; index < cast(int) this.RESOURCE_LOADING_LEVEL_ARRAY.length; index++) {
            if (level == this.RESOURCE_LOADING_LEVEL_ARRAY[index].getLevel()) {
                return this.RESOURCE_LOADING_LEVEL_ARRAY[index].getName();
            }
        }
        return Integer.toString(level);
    }
}

