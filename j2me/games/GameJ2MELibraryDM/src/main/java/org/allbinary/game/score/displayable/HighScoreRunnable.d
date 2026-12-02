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
module org_allbinary_game_score_displayable_HighScoreRunnable;

import jall;
static import org_allbinary_J2MEUtil;
static import org_allbinary_logic_ABSystemWrapper;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_thread_ARunnable;
static import org_allbinary_game_score_displayable_HighScoresCanvas;

class HighScoreRunnable : org_allbinary_thread_ARunnable.ARunnable
{
    alias J2MEUtil = org_allbinary_J2MEUtil.J2MEUtil;
    alias ABSystemWrapper = org_allbinary_logic_ABSystemWrapper.ABSystemWrapper;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias ARunnable = org_allbinary_thread_ARunnable.ARunnable;
    alias HighScoresCanvas = org_allbinary_game_score_displayable_HighScoresCanvas.HighScoresCanvas;
    HighScoresCanvas highScoresCanvas;
    static if (__traits(hasMember, org_allbinary_thread_ARunnable.ARunnable, "run") && __traits(getOverloads, org_allbinary_thread_ARunnable.ARunnable, "run").length > 0) alias run = org_allbinary_thread_ARunnable.ARunnable.run;
    

    this(HighScoresCanvas highScoresCanvas)
    {
        this.highScoresCanvas = highScoresCanvas;
    }
    

    override void run()
    {
        CommonStrings commonStrings = CommonStrings.getInstance();
        LogUtil logUtil = LogUtil.getInstance();
        HighScoresCanvas highScoresCanvas = this.highScoresCanvas;
        try {
            bool isHTML = J2MEUtil.isHTML();
            if (!isHTML) {
                while (!highScoresCanvas.hasPainted) {
                }
                highScoresCanvas.hasPainted = false;
            }
            StringMaker stringMaker = new StringMaker();
            ABSystemWrapper systemWrapper = ABSystemWrapper.getInstance();
            long currentTimeMillis = systemWrapper.currentTimeMillis();
            logUtil.putF(jstr(stringMaker.append("HighScoresCanvas - Request repaint to be sure: ").appendlong(currentTimeMillis)), this, commonStrings.RUN);
            highScoresCanvas.repaintBehavior.onChangeRepaint(highScoresCanvas);
            if (!isHTML) {
                while (!highScoresCanvas.hasPainted) {
                }
            }
            stringMaker.delete_(0, stringMaker.length());
            logUtil.putF(jstr(stringMaker.append("HighScoresCanvas - Now that the canvas has completed repaint go ahead and fetch the scores: ").appendlong(currentTimeMillis)), this, commonStrings.RUN);
            highScoresCanvas.executeUpdate();
        } catch (JException e) {
            logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
        }
    }
}

