/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
module org_allbinary_game_layer_building_BuildingInfoHudPaintable;

import jall;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_ag_layer_hud_basic_NumberStringHud;
static import org_allbinary_game_ag_layer_hud_basic_NumberStringHudFactory;
static import org_allbinary_game_layer_SelectionHudPaintable;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_game_graphics_hud_BasicHudFactory;
static import org_allbinary_game_layer_NullPathFindingLayer;
static import org_allbinary_game_layer_PathFindingLayerInterface;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_font_MyFontProcessor;
static import org_allbinary_logic_math_MathUtil;
static import org_allbinary_game_layer_building_BuildingLayer;

class BuildingInfoHudPaintable : org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable
{
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias NumberStringHud = org_allbinary_game_ag_layer_hud_basic_NumberStringHud.NumberStringHud;
    alias NumberStringHudFactory = org_allbinary_game_ag_layer_hud_basic_NumberStringHudFactory.NumberStringHudFactory;
    alias SelectionHudPaintable = org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias BasicHudFactory = org_allbinary_game_graphics_hud_BasicHudFactory.BasicHudFactory;
    alias NullPathFindingLayer = org_allbinary_game_layer_NullPathFindingLayer.NullPathFindingLayer;
    alias PathFindingLayerInterface = org_allbinary_game_layer_PathFindingLayerInterface.PathFindingLayerInterface;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias MyFontProcessor = org_allbinary_graphics_font_MyFontProcessor.MyFontProcessor;
    alias MathUtil = org_allbinary_logic_math_MathUtil.MathUtil;
    alias BuildingLayer = org_allbinary_game_layer_building_BuildingLayer.BuildingLayer;
    LogUtil logUtil;
    private string HEALTH = "Health:";
    private NumberStringHud productivityHud;
    private NumberStringHud efficiencyHud;
    private NumberStringHud healthHud;
    private NumberStringHud maxHealthHud;
    private PathFindingLayerInterface rtsLayer;
    private int currentHealth = 0;
    private static __gshared BuildingInfoHudPaintable jcell_instance;
    private static ref BuildingInfoHudPaintable instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new BuildingInfoHudPaintable();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BuildingInfoHudPaintable()
{
    this.logUtil = LogUtil.getInstance();
    this.rtsLayer = NullPathFindingLayer.NULL_PATH_FINDING_LAYER;
}
    static if (__traits(hasMember, org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable, "updateMeasurement") && __traits(getOverloads, org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable, "updateMeasurement").length > 0) alias updateMeasurement = org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable.updateMeasurement;
    static if (__traits(hasMember, org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable, "setBasicColorP") && __traits(getOverloads, org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable, "setBasicColorP").length > 0) alias setBasicColorP = org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable.setBasicColorP;
    static if (__traits(hasMember, org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable, "paint") && __traits(getOverloads, org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable, "paint").length > 0) alias paint = org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable.paint;
    static if (__traits(hasMember, org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable, "updateSelectionInfo") && __traits(getOverloads, org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable, "updateSelectionInfo").length > 0) alias updateSelectionInfo = org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable.updateSelectionInfo;
    

    static BuildingInfoHudPaintable getInstance()
    {
        return BuildingInfoHudPaintable.instance;
    }
    

    this()
    {
        this.jfields_BuildingInfoHudPaintable();
        NumberStringHudFactory numberStringHudFactory = NumberStringHudFactory.getInstance();
        NumberStringHud productivityHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD;
        NumberStringHud efficiencyHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD;
        NumberStringHud healthHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD;
        NumberStringHud maxHealthHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD;
        try {
            BasicHudFactory basicHudFactory = BasicHudFactory.getInstance();
            BasicColor basicColor = this.getBasicColorP();
            int textX = this.textX;
            int y = this.y;
            productivityHud = new BuildingInfoHudPaintable.BuildingNumberHud("Productivity:", 999, basicHudFactory, basicColor, textX, y, 1, 0, true);
            efficiencyHud = new BuildingInfoHudPaintable.BuildingNumberHud("Efficiency:", 999, basicHudFactory, basicColor, textX, y, 2, 0, false);
            healthHud = new BuildingInfoHudPaintable.BuildingNumberHud(this.HEALTH, 99999, basicHudFactory, basicColor, textX, y, 3, 0, true);
            maxHealthHud = new BuildingInfoHudPaintable.BuildingNumberHud("/ ", 99999, basicHudFactory, basicColor, textX, y, 3, jlength(this.HEALTH) + 1, false);
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
        }
        this.productivityHud = productivityHud;
        this.efficiencyHud = efficiencyHud;
        this.healthHud = healthHud;
        this.maxHealthHud = maxHealthHud;
    }
    

    override void updateMeasurement(Graphics graphics)
    {
        Font font = graphics.getFont();
        int totalLength = jlength(this.HEALTH) + MathUtil.getInstance().getTotalDigits(this.currentHealth);
        this.maxHealthHud.setX(this.textX + MyFontProcessor.defaultStringWidth(font, totalLength));
        this.myFontProcessor = MyFontProcessor.getInstance();
    }
    

    override void setBasicColorP(BasicColor basicColor)
    {
        super.setBasicColorP(basicColor);
        this.productivityHud.setBasicColorP(basicColor);
        this.efficiencyHud.setBasicColorP(basicColor);
        this.healthHud.setBasicColorP(basicColor);
        this.maxHealthHud.setBasicColorP(basicColor);
    }
    

    override void paint(Graphics graphics)
    {
        super.paint(graphics);
        this.myFontProcessor.process(graphics);
        this.productivityHud.paint(graphics);
        this.efficiencyHud.paint(graphics);
        this.healthHud.paint(graphics);
        this.maxHealthHud.paint(graphics);
        this.getAnimationInterface().paintXY(graphics, this.imageX, this.y);
    }
    

    override void updateSelectionInfo()
    {
        BuildingLayer buildingLayer = jcast!(BuildingLayer)(this.rtsLayer);
        this.setName(buildingLayer.getName());
        this.setAnimationInterface(buildingLayer.getVerticleBuildAnimationInterface());
        this.productivityHud.set(buildingLayer.getProductivity());
        this.efficiencyHud.set(buildingLayer.getEfficiency() / 100);
        this.currentHealth = buildingLayer.getHealthInterface().getHealth();
        this.healthHud.set(this.currentHealth);
        this.myFontProcessor = this.updateMyFontProcessor;
        this.maxHealthHud.set(buildingLayer.getHealthInterface().getMaxHealth());
    }
    

    void setRtsLayer(PathFindingLayerInterface rtsLayer)
    {
        this.rtsLayer = rtsLayer;
    }

    static final class BuildingNumberHud : org_allbinary_game_ag_layer_hud_basic_NumberStringHud.NumberStringHud
    {
        private int baseTextX;
        private int baseY;
        private int row;
        private int prefixLength;
        private bool positionBeforeMeasurement;
        static if (__traits(hasMember, org_allbinary_game_ag_layer_hud_basic_NumberStringHud.NumberStringHud, "updateMeasurement") && __traits(getOverloads, org_allbinary_game_ag_layer_hud_basic_NumberStringHud.NumberStringHud, "updateMeasurement").length > 0) alias updateMeasurement = org_allbinary_game_ag_layer_hud_basic_NumberStringHud.NumberStringHud.updateMeasurement;
        

        this(string label, int maximum, BasicHudFactory basicHudFactory, BasicColor basicColor, int baseTextX, int baseY, int row, int prefixLength, bool positionBeforeMeasurement)
        {
            super(label, maximum, basicHudFactory.ABSOLUTE, basicHudFactory.HORIZONTAL, 0, basicColor);
            this.baseTextX = baseTextX;
            this.baseY = baseY;
            this.row = row;
            this.prefixLength = prefixLength;
            this.positionBeforeMeasurement = positionBeforeMeasurement;
        }
        

        override void updateMeasurement(Graphics graphics)
        {
            if (!this.positionBeforeMeasurement) {
                super.updateMeasurement(graphics);
            }
            Font font = graphics.getFont();
            this.updateMaxWidth = this.baseTextX + this.prefixLength * font.getHeight();
            this.updateMaxHeight = this.baseY + this.row * font.getHeight();
            if (this.positionBeforeMeasurement) {
                super.updateMeasurement(graphics);
            }
        }
    }
}

