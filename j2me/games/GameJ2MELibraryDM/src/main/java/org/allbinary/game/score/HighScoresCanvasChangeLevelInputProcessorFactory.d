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
module org_allbinary_game_score_HighScoresCanvasChangeLevelInputProcessorFactory;

import jall;
static import org_allbinary_game_score_displayable_HighScoresCanvas;
static import org_allbinary_game_score_HighScoresCanvasInputProcessorFactoryInterface;
static import org_allbinary_game_score_HighScoresCanvasLevelChangeInputProcessor;
static import org_allbinary_game_score_HighScoresCanvasInputProcessor;

class HighScoresCanvasChangeLevelInputProcessorFactory : JObjectBase, org_allbinary_game_score_HighScoresCanvasInputProcessorFactoryInterface.HighScoresCanvasInputProcessorFactoryInterface
{
    alias HighScoresCanvas = org_allbinary_game_score_displayable_HighScoresCanvas.HighScoresCanvas;
    alias HighScoresCanvasInputProcessorFactoryInterface = org_allbinary_game_score_HighScoresCanvasInputProcessorFactoryInterface.HighScoresCanvasInputProcessorFactoryInterface;
    alias HighScoresCanvasLevelChangeInputProcessor = org_allbinary_game_score_HighScoresCanvasLevelChangeInputProcessor.HighScoresCanvasLevelChangeInputProcessor;
    alias HighScoresCanvasInputProcessor = org_allbinary_game_score_HighScoresCanvasInputProcessor.HighScoresCanvasInputProcessor;
    

    HighScoresCanvasInputProcessor getInstance(HighScoresCanvas highScoresCanvas)
    {
        return new HighScoresCanvasLevelChangeInputProcessor(highScoresCanvas);
    }
}

