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
module org_allbinary_canvas_BaseGameStatistics;

import jall;
static import org_allbinary_logic_math_PrimitiveLongSingleton;
static import org_allbinary_logic_math_ScaleFactorFactory;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_time_GameTickTimeDelayHelper;
static import org_allbinary_time_GameTickTimeDelayHelperFactory;
static import org_allbinary_time_TimeDelayHelper;

class BaseGameStatistics : JObjectBase
{
    alias PrimitiveLongSingleton = org_allbinary_logic_math_PrimitiveLongSingleton.PrimitiveLongSingleton;
    alias ScaleFactorFactory = org_allbinary_logic_math_ScaleFactorFactory.ScaleFactorFactory;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias GameTickTimeDelayHelper = org_allbinary_time_GameTickTimeDelayHelper.GameTickTimeDelayHelper;
    alias GameTickTimeDelayHelperFactory = org_allbinary_time_GameTickTimeDelayHelperFactory.GameTickTimeDelayHelperFactory;
    alias TimeDelayHelper = org_allbinary_time_TimeDelayHelper.TimeDelayHelper;
    private TimeDelayHelper timeDelayHelper;
    private TimeDelayHelper updateDelayHelper;
    private long totalRefreshes;
    private long totalFrames;
    GameTickTimeDelayHelper gameTickTimeDelayHelper;
    private int DEFAULT_SCALE_FACTOR;
    string NOT = "Not enough Time to Calculate";
    private string EMPTY_STRING;
    private string[] STRING_ARRAY;
    private wchar SPACE_CHAR = cast(wchar) ' ';
    private wchar PLUS_CHAR = cast(wchar) '+';
    private wchar X_CHAR = cast(wchar) 'X';
    private wchar[][] CHAR_ARRAY;
    private PrimitiveLongSingleton primitiveLongSingleton;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BaseGameStatistics()
{
    this.timeDelayHelper = new TimeDelayHelper(Integer.MAX_VALUE);
    this.updateDelayHelper = new TimeDelayHelper(2000);
    this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
    this.DEFAULT_SCALE_FACTOR = ScaleFactorFactory.getInstance().DEFAULT_SCALE_FACTOR;
    this.EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING;
    this.STRING_ARRAY = jtyped(cast(string[])[" Total Time: ", this.EMPTY_STRING, " Total Frames: ", this.EMPTY_STRING, " Frames/10 Sec: ", this.EMPTY_STRING, " Total Paints: ", this.EMPTY_STRING, " Paints/10 Sec: ", this.EMPTY_STRING]);
    this.CHAR_ARRAY = jtyped(cast(wchar[][])[jtyped(cast(wchar[])[cast(wchar) 'F', cast(wchar) 'r', cast(wchar) 'a', cast(wchar) 'm', cast(wchar) 'e', cast(wchar) 's', cast(wchar) '/', cast(wchar) '1', cast(wchar) '0', cast(wchar) ' ', cast(wchar) 'S', cast(wchar) 'e', cast(wchar) 'c', cast(wchar) ':']), jtyped(cast(wchar[])[cast(wchar) 'X', cast(wchar) 'X']), jtyped(cast(wchar[])[cast(wchar) 'P', cast(wchar) 'a', cast(wchar) 'i', cast(wchar) 'n', cast(wchar) 't', cast(wchar) 's', cast(wchar) '/', cast(wchar) '1', cast(wchar) '0', cast(wchar) ' ', cast(wchar) 'S', cast(wchar) 'e', cast(wchar) 'c', cast(wchar) ':']), jtyped(cast(wchar[])[cast(wchar) 'X', cast(wchar) 'X'])]);
    this.primitiveLongSingleton = PrimitiveLongSingleton.getInstance();
}
    

    this()
    {
        this.jfields_BaseGameStatistics();
    }
    

    void init_()
    {
        this.timeDelayHelper.setStartTimeTNT();
        this.totalRefreshes = 0L;
        this.totalFrames = 0L;
    }
    

    void add(string string_)
    {
    }
    

    void process()
    {
    }
    

    void nextFrame()
    {
        this.totalFrames++;
    }
    

    void nextRefresh()
    {
        this.totalRefreshes++;
    }
    

    short getRefreshRate()
    {
        long elapsed = this.timeDelayHelper.getElapsed(this.gameTickTimeDelayHelper.startTime);
        if (elapsed > 1L) {
            short time = cast(short) ((this.totalRefreshes / (elapsed >> this.DEFAULT_SCALE_FACTOR)));
            return time;
        } else {
            return 0;
        }
        return 0;
    }
    

    TimeDelayHelper getTimeDelayHelper()
    {
        return this.timeDelayHelper;
    }
    

    wchar[][] to2DCharArray()
    {
        long totalTime = this.timeDelayHelper.getElapsed(this.gameTickTimeDelayHelper.startTime);
        totalTime = (totalTime >> this.DEFAULT_SCALE_FACTOR);
        if (totalTime > 0L && this.updateDelayHelper.isTime(this.gameTickTimeDelayHelper.startTime)) {
            int framesPerSec = cast(int) ((this.totalFrames / totalTime));
            if (framesPerSec < 10) {
                this.CHAR_ARRAY[1][0] = this.SPACE_CHAR;
                this.CHAR_ARRAY[1][1] = this.primitiveLongSingleton.NUMBER_CHAR_ARRAY[framesPerSec];
            } else if (framesPerSec < 100) {
                int tens = framesPerSec / 10;
                int removeTens = tens * 10;
                this.CHAR_ARRAY[1][0] = this.primitiveLongSingleton.NUMBER_CHAR_ARRAY[tens];
                this.CHAR_ARRAY[1][1] = this.primitiveLongSingleton.NUMBER_CHAR_ARRAY[framesPerSec - removeTens];
            } else {
                this.CHAR_ARRAY[1][0] = this.PLUS_CHAR;
                this.CHAR_ARRAY[1][1] = this.PLUS_CHAR;
            }
            int refreshesPerSec = cast(int) ((this.totalRefreshes / totalTime));
            if (refreshesPerSec < 10) {
                this.CHAR_ARRAY[3][0] = this.X_CHAR;
                this.CHAR_ARRAY[3][1] = this.primitiveLongSingleton.NUMBER_CHAR_ARRAY[refreshesPerSec];
            } else if (refreshesPerSec < 100) {
                int tens = refreshesPerSec / 10;
                int removeTens = tens * 10;
                this.CHAR_ARRAY[3][0] = this.primitiveLongSingleton.NUMBER_CHAR_ARRAY[refreshesPerSec / 10];
                this.CHAR_ARRAY[3][1] = this.primitiveLongSingleton.NUMBER_CHAR_ARRAY[refreshesPerSec - removeTens];
            } else {
                this.CHAR_ARRAY[3][0] = this.PLUS_CHAR;
                this.CHAR_ARRAY[3][1] = this.PLUS_CHAR;
            }
        }
        return this.CHAR_ARRAY;
    }
    

    string[] toStringArray()
    {
        long totalTime = this.timeDelayHelper.getElapsed(this.gameTickTimeDelayHelper.startTime);
        totalTime = (totalTime / 10000L);
        if (totalTime > 0L) {
            this.STRING_ARRAY[1] = Long.toString(totalTime);
            this.STRING_ARRAY[3] = Long.toString(this.totalFrames);
            this.STRING_ARRAY[5] = Long.toString(this.totalFrames / totalTime);
            this.STRING_ARRAY[7] = Long.toString(this.totalRefreshes);
            this.STRING_ARRAY[9] = Long.toString(this.totalRefreshes / totalTime);
        } else {
            string string_ = this.EMPTY_STRING;
            this.STRING_ARRAY[1] = string_;
            this.STRING_ARRAY[3] = string_;
            this.STRING_ARRAY[5] = string_;
            this.STRING_ARRAY[7] = string_;
            this.STRING_ARRAY[9] = string_;
        }
        return this.STRING_ARRAY;
    }
    

    string toStringAt(long totalTime)
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(this.STRING_ARRAY[0]);
        stringBuffer.appendlong(totalTime);
        stringBuffer.append(this.STRING_ARRAY[2]);
        stringBuffer.appendlong(this.totalFrames);
        stringBuffer.append(this.STRING_ARRAY[4]);
        stringBuffer.appendlong(this.totalFrames / totalTime);
        if (this.totalRefreshes > 0L) {
            stringBuffer.append(this.STRING_ARRAY[6]);
            stringBuffer.appendlong(this.totalRefreshes);
            stringBuffer.append(this.STRING_ARRAY[8]);
            stringBuffer.appendlong(this.totalRefreshes / totalTime);
            stringBuffer.append(CommonSeps.getInstance().NEW_LINE);
        }
        return jstr(stringBuffer);
    }
    

    override string toString()
    {
        long totalTime = this.timeDelayHelper.getElapsed(this.gameTickTimeDelayHelper.startTime);
        totalTime = (totalTime / 1000L);
        if (totalTime > 0L) {
            return this.toStringAt(totalTime);
        } else {
            return this.NOT;
        }
        return null;
    }
}

