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
module org_allbinary_media_graphics_geography_map_GeographicMapCellPositionFactory;

import jall;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_game_layer_AllBinaryTiledLayer;
static import org_allbinary_logic_StdUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPositionBaseFactory;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMapCellPositionFactory;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;

class GeographicMapCellPositionFactory : org_allbinary_media_graphics_geography_map_GeographicMapCellPositionBaseFactory.GeographicMapCellPositionBaseFactory
{
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias AllBinaryTiledLayer = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer;
    alias StdUtil = org_allbinary_logic_StdUtil.StdUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias GeographicMapCellPositionBaseFactory = org_allbinary_media_graphics_geography_map_GeographicMapCellPositionBaseFactory.GeographicMapCellPositionBaseFactory;
    alias BasicGeographicMapCellPositionFactory = org_allbinary_media_graphics_geography_map_BasicGeographicMapCellPositionFactory.BasicGeographicMapCellPositionFactory;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    LogUtil logUtil;
    private static __gshared ABHashtable jcell_hashtable;
    private static ref ABHashtable hashtable() { jclinit(); return jcell_hashtable; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_hashtable = StdUtil.getInstance().createHashtable();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GeographicMapCellPositionFactory()
{
    this.logUtil = LogUtil.getInstance();
}

this()
{
    this.jfields_GeographicMapCellPositionFactory();
}
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_GeographicMapCellPositionBaseFactory.GeographicMapCellPositionBaseFactory, "getInstance") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_GeographicMapCellPositionBaseFactory.GeographicMapCellPositionBaseFactory, "getInstance").length > 0) alias getInstance = org_allbinary_media_graphics_geography_map_GeographicMapCellPositionBaseFactory.GeographicMapCellPositionBaseFactory.getInstance;
    

    override BasicGeographicMapCellPositionFactory getInstance(BasicGeographicMap geographicMapInterface)
    {
        CommonStrings commonStrings = CommonStrings.getInstance();
        AllBinaryTiledLayer allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        JObject geographicMapCellPositionFactoryCanBeNull = GeographicMapCellPositionFactory.hashtable.get(allBinaryTiledLayer.getDataId());
        if (geographicMapCellPositionFactoryCanBeNull is null) {
            this.logUtil.putF(jstr(new StringMaker().append("Creating GeographicMapCellPositionFactory for TileLayer: ").appendint(allBinaryTiledLayer.getDataId().intValue())), this, commonStrings.GET_INSTANCE);
            geographicMapCellPositionFactoryCanBeNull = new BasicGeographicMapCellPositionFactory(geographicMapInterface);
            GeographicMapCellPositionFactory.hashtable.put(allBinaryTiledLayer.getDataId(), geographicMapCellPositionFactoryCanBeNull);
            return jcast!(BasicGeographicMapCellPositionFactory)(geographicMapCellPositionFactoryCanBeNull);
        } else {
            this.logUtil.putF(jstr(new StringMaker().append("Reusing GeographicMapCellPositionFactory for TileLayer: ").appendint(allBinaryTiledLayer.getDataId().intValue())), this, commonStrings.GET_INSTANCE);
            return jcast!(BasicGeographicMapCellPositionFactory)(geographicMapCellPositionFactoryCanBeNull);
        }
        return null;
    }
    

    static ABHashtable getHashtable()
    {
        return GeographicMapCellPositionFactory.hashtable;
    }
}

