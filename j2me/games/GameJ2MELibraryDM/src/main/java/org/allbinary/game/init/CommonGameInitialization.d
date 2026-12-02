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
module org_allbinary_game_init_CommonGameInitialization;

import jall;
static import javax_microedition_lcdui_CommandListener;
static import org_allbinary_game_resource_ResourceInitialization;
static import org_allbinary_game_resource_ResourceLoadingLevelFactory;
static import org_allbinary_graphics_PointFactory;
static import org_allbinary_graphics_canvas_transition_progress_ProgressCanvas;
static import org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_logic_system_security_licensing_AbeClientInformationInterface;
static import org_allbinary_math_AngleFactory;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_game_init_BaseGameInitialization;

class CommonGameInitialization : org_allbinary_game_init_BaseGameInitialization.BaseGameInitialization
{
    alias CommandListener = javax_microedition_lcdui_CommandListener.CommandListener;
    alias ResourceInitialization = org_allbinary_game_resource_ResourceInitialization.ResourceInitialization;
    alias ResourceLoadingLevelFactory = org_allbinary_game_resource_ResourceLoadingLevelFactory.ResourceLoadingLevelFactory;
    alias PointFactory = org_allbinary_graphics_PointFactory.PointFactory;
    alias ProgressCanvas = org_allbinary_graphics_canvas_transition_progress_ProgressCanvas.ProgressCanvas;
    alias ProgressCanvasFactory = org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory.ProgressCanvasFactory;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias AbeClientInformationInterface = org_allbinary_logic_system_security_licensing_AbeClientInformationInterface.AbeClientInformationInterface;
    alias AngleFactory = org_allbinary_math_AngleFactory.AngleFactory;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias BaseGameInitialization = org_allbinary_game_init_BaseGameInitialization.BaseGameInitialization;
    CommonStrings commonStrings;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CommonGameInitialization()
{
    this.commonStrings = CommonStrings.getInstance();
}
    static if (__traits(hasMember, org_allbinary_game_init_BaseGameInitialization.BaseGameInitialization, "init_") && __traits(getOverloads, org_allbinary_game_init_BaseGameInitialization.BaseGameInitialization, "init_").length > 0) alias init_ = org_allbinary_game_init_BaseGameInitialization.BaseGameInitialization.init_;
    

    this(ResourceInitialization[] resourceInitializationArray, int portion)
    {
        super(resourceInitializationArray, portion);
        this.jfields_CommonGameInitialization();
    }
    

    override void init_(AbeClientInformationInterface abeClientInformation, CommandListener commandListener, int level)
    {
        super.init_(abeClientInformation, commandListener, level);
        ResourceLoadingLevelFactory resourceLoadingLevelFactory = ResourceLoadingLevelFactory.getInstance();
        if (!this.isGameInitialized() && level == resourceLoadingLevelFactory.LOAD_ALL.getLevel()) {
            this.setGameInitialized(true);
            ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
            SmallIntegerSingletonFactory.getInstance().init_();
            progressCanvas.addNormalPortion(50, "Integers");
            PointFactory.getInstance().init_();
            progressCanvas.addNormalPortion(50, "Points");
            AngleFactory.getInstance();
            progressCanvas.addNormalPortion(50, "Angles");
            this.initGame();
            this.resourceInitializationArray[this.GAME_RESOURCES].init_();
        }
        super.resourceInitialization(level);
    }
    

    void initGame()
    {
        throw jthrowable(new JException(this.commonStrings.NOT_IMPLEMENTED));
    }
}

