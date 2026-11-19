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
module org_allbinary_game_resource_FeaturedResourceRelativeRelationshipFactory;

import jall;
static import org_allbinary_graphics_PointFactory;
static import org_allbinary_graphics_RelativeRelationship;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_relationship_RelativeLayerRelationship;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_util_BasicArrayListUtil;
static import org_allbinary_game_resource_FeaturedResourceFactory;
static import org_allbinary_game_resource_ResourceRelativeRelationshipFactoryInterface;

class FeaturedResourceRelativeRelationshipFactory : org_allbinary_game_resource_FeaturedResourceFactory.FeaturedResourceFactory
{
    alias PointFactory = org_allbinary_graphics_PointFactory.PointFactory;
    alias RelativeRelationship = org_allbinary_graphics_RelativeRelationship.RelativeRelationship;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias RelativeLayerRelationship = org_allbinary_layer_relationship_RelativeLayerRelationship.RelativeLayerRelationship;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias BasicArrayListUtil = org_allbinary_util_BasicArrayListUtil.BasicArrayListUtil;
    alias FeaturedResourceFactory = org_allbinary_game_resource_FeaturedResourceFactory.FeaturedResourceFactory;
    alias ResourceRelativeRelationshipFactoryInterface = org_allbinary_game_resource_ResourceRelativeRelationshipFactoryInterface.ResourceRelativeRelationshipFactoryInterface;
    private BasicArrayListUtil basicArrayListUtil;
    private static __gshared FeaturedResourceRelativeRelationshipFactory jcell_INSTANCE;
    private static ref FeaturedResourceRelativeRelationshipFactory INSTANCE() { jclinit(); return jcell_INSTANCE; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_INSTANCE = new FeaturedResourceRelativeRelationshipFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_FeaturedResourceRelativeRelationshipFactory()
{
    this.basicArrayListUtil = BasicArrayListUtil.getInstance();
}
    

    this()
    {
        this.jfields_FeaturedResourceRelativeRelationshipFactory();
    }
    

    static FeaturedResourceRelativeRelationshipFactory getInstance()
    {
        return FeaturedResourceRelativeRelationshipFactory.INSTANCE;
    }
    

    BasicArrayList getRelativeRelationshipList(string resource, AllBinaryLayer layer)
    {
        BasicArrayList featureReleaseList = this.getList();
        int size = this.getList().size();
        for (int index = 0; index < size; index++) {
            ResourceRelativeRelationshipFactoryInterface featureInterface = jcast!(ResourceRelativeRelationshipFactoryInterface)(featureReleaseList.objectArray[index]);
            if (featureInterface.isFeature()) {
                BasicArrayList list = featureInterface.getResourceRelativeRelationshipList(resource);
                if (list !is this.basicArrayListUtil.getImmutableInstance()) {
                    return this.duplicate(list, layer);
                }
            }
        }
        throw jthrowable(new JException(jstr(new StringMaker().append("Not available for current feature selection or Resource: ").append(resource))));
    }
    

    private BasicArrayList duplicate(BasicArrayList list, AllBinaryLayer layer)
    {
        PointFactory pointFactory = PointFactory.getInstance();
        BasicArrayList newList = new BasicArrayListD();
        int size = list.size();
        for (int index = 0; index < size; index++) {
            RelativeRelationship relativeRelationship = jcast!(RelativeRelationship)(list.objectArray[index]);
            newList.add(new RelativeLayerRelationship(layer, pointFactory.createXY(relativeRelationship.getX(), relativeRelationship.getY()), BasicArrayListUtil.getInstance().getImmutableInstance()));
        }
        return newList;
    }
}

