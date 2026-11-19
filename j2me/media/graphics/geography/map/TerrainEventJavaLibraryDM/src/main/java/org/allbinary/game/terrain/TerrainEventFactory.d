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
module org_allbinary_game_terrain_TerrainEventFactory;

import jall;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_logic_util_event_AllBinaryEventObjectFactoryInterface;
static import org_allbinary_game_terrain_TerrainEvent;

class TerrainEventFactory : JObjectBase, org_allbinary_logic_util_event_AllBinaryEventObjectFactoryInterface.AllBinaryEventObjectFactoryInterface
{
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias AllBinaryEventObjectFactoryInterface = org_allbinary_logic_util_event_AllBinaryEventObjectFactoryInterface.AllBinaryEventObjectFactoryInterface;
    alias TerrainEvent = org_allbinary_game_terrain_TerrainEvent.TerrainEvent;
    

    this()
    {
    }
    

    AllBinaryEventObject getInstance()
    {
        return new TerrainEvent(NullUtil.getInstance().NULL_OBJECT);
    }
}

