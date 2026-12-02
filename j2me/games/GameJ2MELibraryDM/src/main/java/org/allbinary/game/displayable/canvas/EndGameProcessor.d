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
module org_allbinary_game_displayable_canvas_EndGameProcessor;

import jall;
static import org_allbinary_canvas_Processor;
static import org_allbinary_game_score_HighScores;
static import org_allbinary_game_score_HighScoresHelperBase;
static import org_allbinary_game_score_NullHighScoresSingletonFactory;
static import org_allbinary_game_state_GameStateFactory;
static import org_allbinary_graphics_paint_NullPaintable;
static import org_allbinary_game_displayable_canvas_AllBinaryGameCanvas;

class EndGameProcessor : org_allbinary_canvas_Processor.Processor
{
    alias Processor = org_allbinary_canvas_Processor.Processor;
    alias HighScores = org_allbinary_game_score_HighScores.HighScores;
    alias HighScoresHelperBase = org_allbinary_game_score_HighScoresHelperBase.HighScoresHelperBase;
    alias NullHighScoresSingletonFactory = org_allbinary_game_score_NullHighScoresSingletonFactory.NullHighScoresSingletonFactory;
    alias GameStateFactory = org_allbinary_game_state_GameStateFactory.GameStateFactory;
    alias NullPaintable = org_allbinary_graphics_paint_NullPaintable.NullPaintable;
    alias AllBinaryGameCanvas = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas;
    GameStateFactory gameStateFactory;
    private AllBinaryGameCanvas gameCanvas;
    private long WAIT = 5000L;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_EndGameProcessor()
{
    this.gameStateFactory = GameStateFactory.getInstance();
}
    static if (__traits(hasMember, org_allbinary_canvas_Processor.Processor, "process") && __traits(getOverloads, org_allbinary_canvas_Processor.Processor, "process").length > 0) alias process = org_allbinary_canvas_Processor.Processor.process;
    

    this(AllBinaryGameCanvas gameCanvas)
    {
        this.jfields_EndGameProcessor();
        this.gameCanvas = gameCanvas;
    }
    

    override void process()
    {
        if (this.gameCanvas.isHighScoreSubmitted()) {
            if (this.gameCanvas.getGameStateTimeHelper().isElapsedTNT(this.WAIT)) {
                if (this.gameCanvas.getGameState() is this.gameStateFactory.SHOW_END_RESULT_GAME_STATE) {
                    HighScoresHelperBase highScoresBase = jcast!(HighScoresHelperBase)(this.gameCanvas.highScoresHelper);
                    HighScores highScores = highScoresBase.getSelectedHighScores();
                    if (highScores !is NullHighScoresSingletonFactory.getInstance()) {
                        highScoresBase.selectHighScores();
                        this.gameCanvas.getRealHighScoresPaintable().setHighScores(highScores);
                        this.gameCanvas.setGameState(this.gameStateFactory.SHOW_HIGH_SCORE_GAME_STATE);
                        this.gameCanvas.setHighScoresPaintable(this.gameCanvas.getRealHighScoresPaintable());
                    }
                } else if (this.gameCanvas.getGameState() is this.gameStateFactory.SHOW_HIGH_SCORE_GAME_STATE) {
                    this.gameCanvas.setGameState(this.gameStateFactory.SHOW_END_RESULT_GAME_STATE);
                    this.gameCanvas.setHighScoresPaintable(NullPaintable.getInstance());
                }
            }
        }
    }
}

