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
module org_allbinary_game_displayable_canvas_EndGameInfo;

import jall;
static import org_allbinary_game_GameInfo;
static import org_allbinary_graphics_displayable_MyCanvas;
static import org_allbinary_logic_string_StringUtil;

class EndGameInfo : JObjectBase
{
    alias GameInfo = org_allbinary_game_GameInfo.GameInfo;
    alias MyCanvas = org_allbinary_graphics_displayable_MyCanvas.MyCanvas;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    string NORMAL_GAME_OVER_WIN = "You Won";
    private string TEASER_DEMO_GAME_END_LAST_LEVEL = "End of Demo.";
    private string TEASER_DEMO_GAME_END = "Demo Game Over.";
    private string gameOverStr;
    private string winStr;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_EndGameInfo()
{
    this.gameOverStr = StringUtil.getInstance().EMPTY_STRING;
    this.winStr = this.gameOverStr;
}

this()
{
    this.jfields_EndGameInfo();
}
    

    final void update(GameInfo gameInfo, MyCanvas myCanvas)
    {
        if (gameInfo.isLastLevel()) {
            this.setWinStr(this.TEASER_DEMO_GAME_END_LAST_LEVEL);
            this.setGameOverStr(this.TEASER_DEMO_GAME_END_LAST_LEVEL);
        } else {
            this.setWinStr(this.NORMAL_GAME_OVER_WIN);
            this.setGameOverStr(this.TEASER_DEMO_GAME_END);
        }
    }
    

    string getGameOverStr()
    {
        return this.gameOverStr;
    }
    

    void setGameOverStr(string gameOverStr)
    {
        this.gameOverStr = gameOverStr;
    }
    

    string getWinStr()
    {
        return this.winStr;
    }
    

    void setWinStr(string winStr)
    {
        this.winStr = winStr;
    }
}

