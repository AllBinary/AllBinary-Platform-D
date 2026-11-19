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
module org_allbinary_business_advertisement_AdConfiguration;

import jall;
static import org_allbinary_direction_Direction;
static import org_allbinary_game_state_GameState;

class AdConfiguration : JObjectBase
{
    alias Direction = org_allbinary_direction_Direction.Direction;
    alias GameState = org_allbinary_game_state_GameState.GameState;
    string INNERACTIVE;
    string LEADBOLT;
    string ADMOB;
    

    this(JObject[] advertIdArray)
    {
        this.INNERACTIVE = jstringOf(advertIdArray[0]);
        this.ADMOB = jstringOf(advertIdArray[1]);
        this.LEADBOLT = jstringOf(advertIdArray[2]);
    }
    

    Direction[] getValidAdSpots()
    {
        return new Direction[](0);
    }
    

    void process(GameState gameState)
    {
    }
    

    void processDemo(int state)
    {
    }
    

    void setShowAds()
    {
    }
    

    void setToggleAds(bool showAds)
    {
    }
    

    bool isShowAds()
    {
        return true;
    }
}

