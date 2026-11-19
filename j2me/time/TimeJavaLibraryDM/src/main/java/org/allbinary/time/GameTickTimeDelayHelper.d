/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
module org_allbinary_time_GameTickTimeDelayHelper;

import jall;

class GameTickTimeDelayHelper : JObjectBase
{
    long timeDelta;
    long startTime;
    long lastStartTime;
    

    this(long startTime)
    {
        this.startTime = startTime;
        this.lastStartTime = 0L;
    }
    

    long setStartTime()
    {
        this.startTime = System.currentTimeMillis();
        return this.startTime;
    }
    

    void loop()
    {
        if (this.lastStartTime == Long.MIN_VALUE) {
            this.timeDelta = 0L;
        } else {
            this.timeDelta = System.currentTimeMillis() - this.lastStartTime;
        }
    }
    

    long getTimeFromStart()
    {
        return this.startTime - this.lastStartTime;
    }
}

