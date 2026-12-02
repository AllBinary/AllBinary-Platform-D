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
module org_allbinary_game_score_HighScoresHelper2;

import jall;
static import org_allbinary_util_CircularIndexUtil;
static import org_allbinary_game_score_HighScoresHelperBase;
static import org_allbinary_game_score_NullHighScoresSingletonFactory;
static import org_allbinary_game_score_HighScores;

class HighScoresHelper2 : org_allbinary_game_score_HighScoresHelperBase.HighScoresHelperBase
{
    alias CircularIndexUtil = org_allbinary_util_CircularIndexUtil.CircularIndexUtil;
    alias HighScoresHelperBase = org_allbinary_game_score_HighScoresHelperBase.HighScoresHelperBase;
    alias NullHighScoresSingletonFactory = org_allbinary_game_score_NullHighScoresSingletonFactory.NullHighScoresSingletonFactory;
    alias HighScores = org_allbinary_game_score_HighScores.HighScores;
    private CircularIndexUtil circularIndexUtil;
    private HighScores selectedHighScores;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_HighScoresHelper2()
{
    this.circularIndexUtil = CircularIndexUtil.createInstanceAt(0, 0);
    this.selectedHighScores = NullHighScoresSingletonFactory.getInstance();
}

this()
{
    this.jfields_HighScoresHelper2();
}
    static if (__traits(hasMember, org_allbinary_game_score_HighScoresHelperBase.HighScoresHelperBase, "setSelectedHighScores") && __traits(getOverloads, org_allbinary_game_score_HighScoresHelperBase.HighScoresHelperBase, "setSelectedHighScores").length > 0) alias setSelectedHighScores = org_allbinary_game_score_HighScoresHelperBase.HighScoresHelperBase.setSelectedHighScores;
    static if (__traits(hasMember, org_allbinary_game_score_HighScoresHelperBase.HighScoresHelperBase, "getSelectedHighScores") && __traits(getOverloads, org_allbinary_game_score_HighScoresHelperBase.HighScoresHelperBase, "getSelectedHighScores").length > 0) alias getSelectedHighScores = org_allbinary_game_score_HighScoresHelperBase.HighScoresHelperBase.getSelectedHighScores;
    static if (__traits(hasMember, org_allbinary_game_score_HighScoresHelperBase.HighScoresHelperBase, "setHighScoresArray") && __traits(getOverloads, org_allbinary_game_score_HighScoresHelperBase.HighScoresHelperBase, "setHighScoresArray").length > 0) alias setHighScoresArray = org_allbinary_game_score_HighScoresHelperBase.HighScoresHelperBase.setHighScoresArray;
    static if (__traits(hasMember, org_allbinary_game_score_HighScoresHelperBase.HighScoresHelperBase, "selectHighScores") && __traits(getOverloads, org_allbinary_game_score_HighScoresHelperBase.HighScoresHelperBase, "selectHighScores").length > 0) alias selectHighScores = org_allbinary_game_score_HighScoresHelperBase.HighScoresHelperBase.selectHighScores;
    

    override void setSelectedHighScores(HighScores selectedHighScores)
    {
        this.selectedHighScores = selectedHighScores;
    }
    

    override HighScores getSelectedHighScores()
    {
        return this.selectedHighScores;
    }
    

    override void setHighScoresArray(HighScores[] highScoresArrayP)
    {
        super.setHighScoresArray(highScoresArrayP);
        this.circularIndexUtil.setSize(cast(int) this.highScoresArrayP.length);
        this.selectHighScores();
    }
    

    override void selectHighScores()
    {
        if (cast(int) this.highScoresArrayP.length == 0) {
            this.setSelectedHighScores(NullHighScoresSingletonFactory.getInstance());
            return;
        }
        this.circularIndexUtil.next();
        HighScores highScores = this.highScoresArrayP[this.circularIndexUtil.getIndex()];
        int index = 0;
        while (highScores.getTotal() < 1 && index < cast(int) this.highScoresArrayP.length) {
            highScores = this.highScoresArrayP[this.circularIndexUtil.next()];
            index++;
        }
        this.setSelectedHighScores(highScores);
    }
}

