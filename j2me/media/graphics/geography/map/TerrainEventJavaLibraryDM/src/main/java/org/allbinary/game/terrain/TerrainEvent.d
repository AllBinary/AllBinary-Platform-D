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
module org_allbinary_game_terrain_TerrainEvent;

import jall;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_game_terrain_BasicTerrainInfo;

class TerrainEvent : org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject
{
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias BasicTerrainInfo = org_allbinary_game_terrain_BasicTerrainInfo.BasicTerrainInfo;
    private BasicTerrainInfo basicTerrainInfo;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_TerrainEvent()
{
    this.basicTerrainInfo = BasicTerrainInfo.NULL_BASIC_TERRAIN_INFO;
}
    

    this(JObject basicTerrainInfo)
    {
        super(basicTerrainInfo);
        this.jfields_TerrainEvent();
        this.setBasicTerrainInfo(this.basicTerrainInfo);
    }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append("TerrainEvent: \n");
        stringBuffer.append("LayerInterface: ");
        stringBuffer.append(jstr(this.basicTerrainInfo));
        return jstr(stringBuffer);
    }
    

    BasicTerrainInfo getBasicTerrainInfo()
    {
        return this.basicTerrainInfo;
    }
    

    void setBasicTerrainInfo(BasicTerrainInfo basicTerrainInfo)
    {
        this.basicTerrainInfo = basicTerrainInfo;
    }
    

    void setBasicTerrainInfoForCircularStaticPool(BasicTerrainInfo basicTerrainInfo)
    {
        this.basicTerrainInfo = basicTerrainInfo;
    }
}

