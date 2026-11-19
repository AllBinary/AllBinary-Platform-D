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
module org_allbinary_game_ag_life_LifeInterface;

import jall;

interface LifeInterface : JObject
{
    short get();
    void set(short lives);
    void reset();
    void add(short lives);
    void deaths(short lives);
    short getMaxlives();
    bool isAlive();
}

