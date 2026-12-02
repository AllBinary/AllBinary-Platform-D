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
module org_allbinary_game_ag_layer_hud_basic_score_ScoreHudWidget;

import jall;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_ag_layer_hud_basic_NumberStringHud;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;

class ScoreHudWidget : org_allbinary_game_ag_layer_hud_basic_NumberStringHud.NumberStringHud
{
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias NumberStringHud = org_allbinary_game_ag_layer_hud_basic_NumberStringHud.NumberStringHud;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    static if (__traits(hasMember, org_allbinary_game_ag_layer_hud_basic_NumberStringHud.NumberStringHud, "updateMeasurement") && __traits(getOverloads, org_allbinary_game_ag_layer_hud_basic_NumberStringHud.NumberStringHud, "updateMeasurement").length > 0) alias updateMeasurement = org_allbinary_game_ag_layer_hud_basic_NumberStringHud.NumberStringHud.updateMeasurement;
    

    static ScoreHudWidget getInstance(int maxscore, int location, int direction)
    {
        return new ScoreHudWidget(maxscore, location, direction, 2, BasicColorFactory.getInstance().GREY);
    }
    

    this(int maxscore, int location, int direction, int bufferZone, BasicColor basicColor)
    {
        super("Pts ", maxscore, location, direction, bufferZone, basicColor);
        this.updateMaxHeight = 14;
    }
    

    override void updateMeasurement(Graphics graphics)
    {
        Font font = graphics.getFont();
        this.updateMaxWidth = font.getSize() * 5;
        super.updateMeasurement(graphics);
    }
}

