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
module org_allbinary_game_resource_ResourceRelativeRelationshipFactory;

import jall;
static import org_allbinary_graphics_RelativeRelationship;
static import org_allbinary_logic_StdUtil;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_util_BasicArrayListUtil;
static import org_allbinary_game_resource_ResourceRelativeRelationshipFactoryInterface;

class ResourceRelativeRelationshipFactory : JObjectBase, org_allbinary_game_resource_ResourceRelativeRelationshipFactoryInterface.ResourceRelativeRelationshipFactoryInterface
{
    alias RelativeRelationship = org_allbinary_graphics_RelativeRelationship.RelativeRelationship;
    alias StdUtil = org_allbinary_logic_StdUtil.StdUtil;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias BasicArrayListUtil = org_allbinary_util_BasicArrayListUtil.BasicArrayListUtil;
    alias ResourceRelativeRelationshipFactoryInterface = org_allbinary_game_resource_ResourceRelativeRelationshipFactoryInterface.ResourceRelativeRelationshipFactoryInterface;
    private BasicArrayListUtil basicArrayListUtil;
    private ABHashtable hashtable;
    private bool initialized;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ResourceRelativeRelationshipFactory()
{
    this.basicArrayListUtil = BasicArrayListUtil.getInstance();
    this.hashtable = StdUtil.getInstance().createHashtable();
}

this()
{
    this.jfields_ResourceRelativeRelationshipFactory();
}
    

    void init_(int level)
    {
        this.setInitialized(true);
    }
    

    BasicArrayList getResourceRelativeRelationshipList(string resource)
    {
        JObject listCanBeNull = this.hashtable.get(resource);
        if (listCanBeNull is null) {
            return this.basicArrayListUtil.getImmutableInstance();
        }
        return jcast!(BasicArrayList)(listCanBeNull);
    }
    

    void addResourceRelativeRelationship(string resource, RelativeRelationship hardPoint)
    {
        BasicArrayList list = this.getResourceRelativeRelationshipList(resource);
        if (list is this.basicArrayListUtil.getImmutableInstance()) {
            list = new BasicArrayListD();
        }
        list.add(hardPoint);
        this.hashtable.put(resource, list);
    }
    

    bool isLoadingLevel(int level)
    {
        return false;
    }
    

    bool isFeature()
    {
        return false;
    }
    

    void setInitialized(bool initialized)
    {
        this.initialized = initialized;
    }
    

    bool isInitialized()
    {
        return this.initialized;
    }
}

