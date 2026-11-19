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
module org_allbinary_time_TimeDelayHelper;

import jall;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_string_CommonLabels;

class TimeDelayHelper : JObjectBase
{
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    private long startTime = cast(long) (-1);
    private long elapsedTimeAtPause;
    int delay;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_TimeDelayHelper()
{
    this.elapsedTimeAtPause = Long.MIN_VALUE;
}
    

    this(int delay)
    {
        this.jfields_TimeDelayHelper();
        this.delay = delay;
        this.setStartTimeTNT();
    }
    

    bool isTimeTNT()
    {
        long currentTime = System.currentTimeMillis();
        if (currentTime - this.startTime > cast(long) (this.delay)) {
            this.startTime = currentTime;
            return true;
        }
        return false;
    }
    

    bool isTimeSinceTNT(int delay)
    {
        long currentTime = System.currentTimeMillis();
        if (currentTime - this.startTime > cast(long) (delay)) {
            this.startTime = currentTime;
            return true;
        }
        return false;
    }
    

    bool isTime(long currentTime)
    {
        if (currentTime - this.startTime > cast(long) (this.delay)) {
            this.startTime = currentTime;
            return true;
        }
        return false;
    }
    

    bool isTimeWithoutReset(long currentTime)
    {
        if (currentTime - this.startTime > cast(long) (this.delay)) {
            return true;
        }
        return false;
    }
    

    bool isTimeSince(int delay, long currentTime)
    {
        if (currentTime - this.startTime > cast(long) (this.delay)) {
            this.startTime = currentTime;
            return true;
        }
        return false;
    }
    

    long getElapsedTNT()
    {
        return System.currentTimeMillis() - this.startTime;
    }
    

    long getElapsed(long currentTime)
    {
        return currentTime - this.startTime;
    }
    

    bool isElapsed(long currentTime, long time)
    {
        if (this.getElapsed(currentTime) > time) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    bool isElapsedTNT(long time)
    {
        if (this.getElapsedTNT() > time) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    void setStartTime(long startTime)
    {
        this.startTime = startTime;
    }
    

    long getStartTime()
    {
        return this.startTime;
    }
    

    void setStartTimeTNT()
    {
        this.startTime = System.currentTimeMillis();
    }
    

    void pause()
    {
        this.elapsedTimeAtPause = this.getElapsedTNT();
        this.startTime = Long.MAX_VALUE;
    }
    

    bool resume()
    {
        if (this.elapsedTimeAtPause != Long.MIN_VALUE) {
            this.startTime = System.currentTimeMillis() + this.elapsedTimeAtPause;
            this.elapsedTimeAtPause = Long.MIN_VALUE;
            this.setStartTimeTNT();
            return true;
        }
        return false;
    }
    

    string toStringAt(long currentTime)
    {
        long elapsed = this.getElapsed(currentTime);
        if (elapsed > 0L) {
            CommonLabels commonLabels = CommonLabels.getInstance();
            string elapsedAsString = Long.toString(elapsed);
            return jstr(new StringMaker().append(commonLabels.START).appendlong(this.startTime).append(commonLabels.CURRENT).appendlong(currentTime).append(commonLabels.ELAPSED).append(elapsedAsString));
        } else {
            return StringUtil.getInstance().EMPTY_STRING;
        }
        return null;
    }
    

    override string toString()
    {
        long currentTime = System.currentTimeMillis();
        long elapsed = this.getElapsed(currentTime);
        if (elapsed > 0L) {
            CommonLabels commonLabels = CommonLabels.getInstance();
            string elapsedAsString = Long.toString(elapsed);
            return jstr(new StringMaker().append(commonLabels.START).appendlong(this.startTime).append(commonLabels.CURRENT).appendlong(currentTime).append(commonLabels.ELAPSED).append(elapsedAsString));
        } else {
            return StringUtil.getInstance().EMPTY_STRING;
        }
        return null;
    }
}

