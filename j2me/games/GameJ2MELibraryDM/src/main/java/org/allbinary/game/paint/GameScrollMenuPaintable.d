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
module org_allbinary_game_paint_GameScrollMenuPaintable;

import jall;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_ColorChangeEventHandler;
static import org_allbinary_graphics_color_ColorChangeListener;
static import org_allbinary_graphics_form_FormPaintable;
static import org_allbinary_graphics_form_ScrollSelectionForm;
static import org_allbinary_graphics_form_item_ABStringComponent;
static import org_allbinary_graphics_form_item_ABTextItem;
static import org_allbinary_graphics_paint_Paintable;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_game_paint_BasicGameDemoPaintable;
static import org_allbinary_game_paint_MainGameDemoStatePaintable;

class GameScrollMenuPaintable : org_allbinary_game_paint_BasicGameDemoPaintable.BasicGameDemoPaintable, org_allbinary_graphics_color_ColorChangeListener.ColorChangeListener
{
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias ColorChangeEventHandler = org_allbinary_graphics_color_ColorChangeEventHandler.ColorChangeEventHandler;
    alias ColorChangeListener = org_allbinary_graphics_color_ColorChangeListener.ColorChangeListener;
    alias FormPaintable = org_allbinary_graphics_form_FormPaintable.FormPaintable;
    alias ScrollSelectionForm = org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm;
    alias ABStringComponent = org_allbinary_graphics_form_item_ABStringComponent.ABStringComponent;
    alias ABTextItem = org_allbinary_graphics_form_item_ABTextItem.ABTextItem;
    alias Paintable = org_allbinary_graphics_paint_Paintable.Paintable;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias BasicGameDemoPaintable = org_allbinary_game_paint_BasicGameDemoPaintable.BasicGameDemoPaintable;
    alias MainGameDemoStatePaintable = org_allbinary_game_paint_MainGameDemoStatePaintable.MainGameDemoStatePaintable;
    static if (__traits(hasMember, org_allbinary_game_paint_BasicGameDemoPaintable.BasicGameDemoPaintable, "setState") && __traits(getOverloads, org_allbinary_game_paint_BasicGameDemoPaintable.BasicGameDemoPaintable, "setState").length > 0) alias setState = org_allbinary_game_paint_BasicGameDemoPaintable.BasicGameDemoPaintable.setState;
    

    this(Paintable mainDemoStatePaintable, Paintable ownershipPaintable, Paintable helpPaintableInterface, BasicColor basicColor)
    {
        super(mainDemoStatePaintable, ownershipPaintable, helpPaintableInterface);
        this.setColor(basicColor);
        ColorChangeEventHandler.getInstance().addListenerInterface(this);
    }
    

    override void setState(int state)
    {
        this.setCurrentStatePaintable(this.getMainDemoStatePaintable());
    }
    

    void onEvent(AllBinaryEventObject eventObject)
    {
    }
    

    void setColor(BasicColor basicColor)
    {
        MainGameDemoStatePaintable mainGameDemoStatePaintable = jcast!(MainGameDemoStatePaintable)(this.getMainDemoStatePaintable());
        FormPaintable formPaintable = jcast!(FormPaintable)(mainGameDemoStatePaintable.getMenuPaintableInterface());
        ScrollSelectionForm scrollSelectionForm = jcast!(ScrollSelectionForm)(formPaintable.getForm());
        mainGameDemoStatePaintable.getOwnershipPaintableInterface().setBasicColorP(basicColor);
        scrollSelectionForm.setButtonBasicColor(basicColor);
        ABTextItem item;
        ABStringComponent stringComponent;
        for (int index = scrollSelectionForm.size() - 1; index >= 0; index--) {
            item = jcast!(ABTextItem)(scrollSelectionForm.get(index));
            stringComponent = item.getLabelStringComponent();
            if (stringComponent !is null) {
                stringComponent.setForegroundBasicColor(basicColor);
            }
        }
    }
}

