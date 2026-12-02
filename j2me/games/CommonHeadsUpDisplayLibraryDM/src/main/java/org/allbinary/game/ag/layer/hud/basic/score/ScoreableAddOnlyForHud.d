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
module org_allbinary_game_ag_layer_hud_basic_score_ScoreableAddOnlyForHud;

import jall;
static import org_allbinary_game_score_Scoreable;
static import org_allbinary_game_ag_layer_hud_basic_score_ScoreHudWidget;

class ScoreableAddOnlyForHud : org_allbinary_game_score_Scoreable.Scoreable
{
    alias Scoreable = org_allbinary_game_score_Scoreable.Scoreable;
    alias ScoreHudWidget = org_allbinary_game_ag_layer_hud_basic_score_ScoreHudWidget.ScoreHudWidget;
    private ScoreHudWidget scoreHudWidget;
    static if (__traits(hasMember, org_allbinary_game_score_Scoreable.Scoreable, "removePoints") && __traits(getOverloads, org_allbinary_game_score_Scoreable.Scoreable, "removePoints").length > 0) alias removePoints = org_allbinary_game_score_Scoreable.Scoreable.removePoints;
    static if (__traits(hasMember, org_allbinary_game_score_Scoreable.Scoreable, "addPoints") && __traits(getOverloads, org_allbinary_game_score_Scoreable.Scoreable, "addPoints").length > 0) alias addPoints = org_allbinary_game_score_Scoreable.Scoreable.addPoints;
    

    this(ScoreHudWidget scoreVectorGraphic)
    {
        super(0);
        this.scoreHudWidget = scoreVectorGraphic;
        this.getScoreHudWidget().set(0);
    }
    

    override void removePoints(int points)
    {
    }
    

    override void addPoints(int points)
    {
        super.addPoints(points);
        this.getScoreHudWidget().add(points);
    }
    

    ScoreHudWidget getScoreHudWidget()
    {
        return this.scoreHudWidget;
    }
}

