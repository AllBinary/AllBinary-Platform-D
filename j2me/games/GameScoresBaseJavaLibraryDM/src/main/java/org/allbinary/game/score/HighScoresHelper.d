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
module org_allbinary_game_score_HighScoresHelper;

import jall;
static import org_allbinary_util_CircularIndexUtil;
static import org_allbinary_game_score_HighScoresHelperBase;
static import org_allbinary_game_score_HighScores;

class HighScoresHelper : org_allbinary_game_score_HighScoresHelperBase.HighScoresHelperBase
{
    alias CircularIndexUtil = org_allbinary_util_CircularIndexUtil.CircularIndexUtil;
    alias HighScoresHelperBase = org_allbinary_game_score_HighScoresHelperBase.HighScoresHelperBase;
    alias HighScores = org_allbinary_game_score_HighScores.HighScores;
    private CircularIndexUtil circularIndexUtil;
    int lastIndex = -1;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_HighScoresHelper()
{
    this.circularIndexUtil = CircularIndexUtil.createInstanceAt(0, 0);
}

this()
{
    this.jfields_HighScoresHelper();
}
    static if (__traits(hasMember, org_allbinary_game_score_HighScoresHelperBase.HighScoresHelperBase, "setHighScoresArray") && __traits(getOverloads, org_allbinary_game_score_HighScoresHelperBase.HighScoresHelperBase, "setHighScoresArray").length > 0) alias setHighScoresArray = org_allbinary_game_score_HighScoresHelperBase.HighScoresHelperBase.setHighScoresArray;
    static if (__traits(hasMember, org_allbinary_game_score_HighScoresHelperBase.HighScoresHelperBase, "getNextHighScores") && __traits(getOverloads, org_allbinary_game_score_HighScoresHelperBase.HighScoresHelperBase, "getNextHighScores").length > 0) alias getNextHighScores = org_allbinary_game_score_HighScoresHelperBase.HighScoresHelperBase.getNextHighScores;
    static if (__traits(hasMember, org_allbinary_game_score_HighScoresHelperBase.HighScoresHelperBase, "isAnyHighScores") && __traits(getOverloads, org_allbinary_game_score_HighScoresHelperBase.HighScoresHelperBase, "isAnyHighScores").length > 0) alias isAnyHighScores = org_allbinary_game_score_HighScoresHelperBase.HighScoresHelperBase.isAnyHighScores;
    

    override void setHighScoresArray(HighScores[] highScoresArrayP)
    {
        super.setHighScoresArray(highScoresArrayP);
        this.circularIndexUtil.setSize(cast(int) this.highScoresArrayP.length);
    }
    

    override HighScores getNextHighScores()
    {
        HighScores highScores = this.highScoresArrayP[this.circularIndexUtil.getIndex()];
        int index = 0;
        while ((highScores.getTotal() < 1 || this.lastIndex == this.circularIndexUtil.getIndex()) && index < cast(int) this.highScoresArrayP.length) {
            this.circularIndexUtil.next();
            highScores = this.highScoresArrayP[this.circularIndexUtil.getIndex()];
            index++;
        }
        this.lastIndex = this.circularIndexUtil.getIndex();
        return highScores;
    }
    

    override bool isAnyHighScores()
    {
        if (cast(int) this.highScoresArrayP.length < 1) {
            return false;
        }
        bool anyScores = false;
        HighScores highScores;
        for (int index = cast(int) this.highScoresArrayP.length - 1; index >= 0; index--) {
            highScores = this.highScoresArrayP[index];
            if (highScores.getTotal() > 0) {
                anyScores = true;
            }
        }
        return anyScores;
    }
}

