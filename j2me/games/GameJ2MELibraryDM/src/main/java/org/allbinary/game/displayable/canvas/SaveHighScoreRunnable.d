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
module org_allbinary_game_displayable_canvas_SaveHighScoreRunnable;

import jall;
static import org_allbinary_game_score_displayable_HighScoreTextBox;
static import org_allbinary_graphics_canvas_transition_progress_ProgressCanvas;
static import org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;

class SaveHighScoreRunnable : JObjectBase, Runnable
{
    alias HighScoreTextBox = org_allbinary_game_score_displayable_HighScoreTextBox.HighScoreTextBox;
    alias ProgressCanvas = org_allbinary_graphics_canvas_transition_progress_ProgressCanvas.ProgressCanvas;
    alias ProgressCanvasFactory = org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory.ProgressCanvasFactory;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    private ProgressCanvas progressCanvas;
    private bool isLast;
    private HighScoreTextBox textBox;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_SaveHighScoreRunnable()
{
    this.progressCanvas = ProgressCanvasFactory.getInstance();
}
    

    this(bool isLast, HighScoreTextBox textBox)
    {
        this.jfields_SaveHighScoreRunnable();
        this.isLast = isLast;
        this.textBox = textBox;
    }
    

    void run()
    {
        LogUtil logUtil = LogUtil.getInstance();
        try {
            if (this.isLast) {
                this.textBox.submit();
            } else {
                this.textBox.saveHighScore();
            }
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            logUtil.put(commonStrings.EXCEPTION, this, "run", e);
            this.progressCanvas.end();
        }
    }
}

