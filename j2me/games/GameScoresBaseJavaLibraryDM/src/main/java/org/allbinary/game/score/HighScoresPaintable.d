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
module org_allbinary_game_score_HighScoresPaintable;

import jall;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_Anchor;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_color_ColorChangeEvent;
static import org_allbinary_graphics_color_ColorChangeListener;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;
static import org_allbinary_graphics_font_MyFontProcessor;
static import org_allbinary_graphics_font_UpdateMyFontInterface;
static import org_allbinary_graphics_font_UpdateMyFontProcessor;
static import org_allbinary_graphics_paint_Paintable;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_score_NullHighScoresSingletonFactory;
static import org_allbinary_game_score_HighScores;
static import org_allbinary_game_score_HighScore;

class HighScoresPaintable : org_allbinary_graphics_paint_Paintable.Paintable, org_allbinary_graphics_color_ColorChangeListener.ColorChangeListener, org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface
{
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Anchor = org_allbinary_graphics_Anchor.Anchor;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias ColorChangeEvent = org_allbinary_graphics_color_ColorChangeEvent.ColorChangeEvent;
    alias ColorChangeListener = org_allbinary_graphics_color_ColorChangeListener.ColorChangeListener;
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    alias MyFontProcessor = org_allbinary_graphics_font_MyFontProcessor.MyFontProcessor;
    alias UpdateMyFontInterface = org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface;
    alias UpdateMyFontProcessor = org_allbinary_graphics_font_UpdateMyFontProcessor.UpdateMyFontProcessor;
    alias Paintable = org_allbinary_graphics_paint_Paintable.Paintable;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias NullHighScoresSingletonFactory = org_allbinary_game_score_NullHighScoresSingletonFactory.NullHighScoresSingletonFactory;
    alias HighScores = org_allbinary_game_score_HighScores.HighScores;
    alias HighScore = org_allbinary_game_score_HighScore.HighScore;
    private DisplayInfoSingleton displayInfoSingleton;
    private MyFontProcessor myFontProcessor;
    private BasicColor basicColor;
    private HighScores highScores;
    private int anchor;
    private int charHeight;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_HighScoresPaintable()
{
    this.displayInfoSingleton = DisplayInfoSingleton.getInstance();
    this.myFontProcessor = new UpdateMyFontProcessor(this);
    this.basicColor = BasicColorFactory.getInstance().WHITE;
    this.highScores = NullHighScoresSingletonFactory.getInstance();
    this.anchor = Anchor.TOP_LEFT;
}
    static if (__traits(hasMember, org_allbinary_graphics_paint_Paintable.Paintable, "paint") && __traits(getOverloads, org_allbinary_graphics_paint_Paintable.Paintable, "paint").length > 0) alias paint = org_allbinary_graphics_paint_Paintable.Paintable.paint;
    static if (__traits(hasMember, org_allbinary_graphics_paint_Paintable.Paintable, "setBasicColorP") && __traits(getOverloads, org_allbinary_graphics_paint_Paintable.Paintable, "setBasicColorP").length > 0) alias setBasicColorP = org_allbinary_graphics_paint_Paintable.Paintable.setBasicColorP;
    

    this()
    {
        this.jfields_HighScoresPaintable();
    }
    

    void updateMeasurement(Graphics graphics)
    {
        Font font = graphics.getFont();
        this.charHeight = font.getHeight();
        this.myFontProcessor = MyFontProcessor.getInstance();
    }
    

    void onEvent(AllBinaryEventObject eventObject)
    {
        ColorChangeEvent colorChangeEvent = jcast!(ColorChangeEvent)(eventObject);
        this.basicColor = colorChangeEvent.getBasicColorP();
    }
    

    override void paint(Graphics graphics)
    {
        this.myFontProcessor.process(graphics);
        int width = this.displayInfoSingleton.getLastWidth();
        int height = this.displayInfoSingleton.getLastHeight();
        graphics.setColor(this.getBasicColorP().intValue());
        string heading = this.highScores.getHeading();
        int topScoresWidth = (graphics.getFont().stringWidth(heading) >> 1);
        int charHeight = this.charHeight;
        graphics.drawString(heading, (width >> 1) - topScoresWidth, charHeight, this.anchor);
        graphics.drawString(this.highScores.getColumnOneHeading(), 10, charHeight * 3, this.anchor);
        string columnTwoHeading = this.highScores.getColumnTwoHeading();
        int columnTwoHeadingWidth = graphics.getFont().stringWidth(columnTwoHeading);
        graphics.drawString(columnTwoHeading, width - 10 - columnTwoHeadingWidth, charHeight * 3, this.anchor);
        int index = 4;
        int largestSecondColumnWidth = columnTwoHeadingWidth;
        BasicArrayList list = this.highScores.getList();
        int size = list.size();
        int vectorIndex = 0;
        HighScore highScore;
        while (vectorIndex < size && charHeight * index < height - (charHeight * 2)) {
            highScore = jcast!(HighScore)(list.objectArray[vectorIndex]);
            int nextScoreWidth = graphics.getFont().stringWidth(highScore.getScoreString());
            if (nextScoreWidth > largestSecondColumnWidth) {
                largestSecondColumnWidth = nextScoreWidth;
            }
            vectorIndex++;
        }
        vectorIndex = 0;
        while (vectorIndex < size && charHeight * index < height - (charHeight * 2)) {
            highScore = jcast!(HighScore)(list.objectArray[vectorIndex]);
            graphics.drawString(highScore.getName(), 10, charHeight * index, this.anchor);
            graphics.drawString(highScore.getScoreString(), width - 10 - largestSecondColumnWidth, charHeight * index, this.anchor);
            index++;
            vectorIndex++;
        }
    }
    

    override void setBasicColorP(BasicColor basicColor)
    {
        this.basicColor = basicColor;
    }
    

    BasicColor getBasicColorP()
    {
        return this.basicColor;
    }
    

    void setHighScores(HighScores highScores)
    {
        this.highScores = highScores;
    }
}

