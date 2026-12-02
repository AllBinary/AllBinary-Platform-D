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
module org_allbinary_game_ag_layer_hud_basic_time_HudTimer;

import jall;
static import org_allbinary_logic_math_PrimitiveLongSingleton;
static import org_allbinary_logic_math_PrimitiveLongUtil;
static import org_allbinary_time_GameTickTimeDelayHelper;
static import org_allbinary_time_GameTickTimeDelayHelperFactory;

class HudTimer : JObjectBase
{
    alias PrimitiveLongSingleton = org_allbinary_logic_math_PrimitiveLongSingleton.PrimitiveLongSingleton;
    alias PrimitiveLongUtil = org_allbinary_logic_math_PrimitiveLongUtil.PrimitiveLongUtil;
    alias GameTickTimeDelayHelper = org_allbinary_time_GameTickTimeDelayHelper.GameTickTimeDelayHelper;
    alias GameTickTimeDelayHelperFactory = org_allbinary_time_GameTickTimeDelayHelperFactory.GameTickTimeDelayHelperFactory;
    private long startTime = cast(long) (-1);
    private long hundredthTime;
    private long maxTime;
    private long modifier;
    private wchar[] hundrethsString;
    private int totalDigits = 1;
    private PrimitiveLongUtil primitiveLongUtil;
    private wchar[] MAX;
    private GameTickTimeDelayHelper gameTickTimeDelayHelper;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_HudTimer()
{
    this.hundrethsString = PrimitiveLongSingleton.getInstance().ZERO;
    this.MAX = jtyped(cast(wchar[])[cast(wchar) 'L', cast(wchar) 'O', cast(wchar) 'L']);
    this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
}
    

    this(int maxTime)
    {
        this.jfields_HudTimer();
        this.primitiveLongUtil = PrimitiveLongUtil.createPowerOfTen(maxTime);
        this.maxTime = cast(long) (maxTime);
    }
    

    void start()
    {
        this.hundredthTime = 0L;
        this.startTime = this.gameTickTimeDelayHelper.startTime;
    }
    

    long get()
    {
        return this.hundredthTime;
    }
    

    void update()
    {
        long lastLowerTime = this.hundredthTime;
        long currentTime = ((this.modifier + this.gameTickTimeDelayHelper.startTime) - this.startTime);
        if (currentTime < 0L) {
            currentTime = 0L;
        }
        this.hundredthTime = currentTime / 100L;
        if (this.hundredthTime >= this.maxTime) {
            if (this.startTime > 0L) {
                this.hundrethsString = this.MAX;
            }
        } else if (lastLowerTime != this.hundredthTime) {
            this.hundrethsString = this.primitiveLongUtil.getCharArray(cast(int) (this.hundredthTime));
            this.totalDigits = this.primitiveLongUtil.getCurrentTotalDigits();
        }
    }
    

    void reduce(int value)
    {
        this.modifier -= cast(long) (value);
    }
    

    void add(int value)
    {
        this.modifier += cast(long) (value);
    }
    

    wchar[] getTimeChars()
    {
        return this.hundrethsString;
    }
    

    int getCurrentTotalDigits()
    {
        return this.totalDigits;
    }
}

