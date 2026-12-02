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
module org_allbinary_game_layer_RTSScrollSelectionFormFactory;

import jall;
static import org_allbinary_graphics_form_item_ABCustomItem;
static import org_allbinary_graphics_PointFactory;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;
static import org_allbinary_graphics_form_FormTypeFactory;
static import org_allbinary_graphics_form_MultipleScrollSelectionHorizontalForm;
static import org_allbinary_graphics_form_ScrollSelectionForm;
static import org_allbinary_input_motion_button_CommonButtons;
static import org_allbinary_input_motion_button_TouchButtonLocationHelper;

class RTSScrollSelectionFormFactory : JObjectBase
{
    alias ABCustomItem = org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem;
    alias PointFactory = org_allbinary_graphics_PointFactory.PointFactory;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    alias FormTypeFactory = org_allbinary_graphics_form_FormTypeFactory.FormTypeFactory;
    alias MultipleScrollSelectionHorizontalForm = org_allbinary_graphics_form_MultipleScrollSelectionHorizontalForm.MultipleScrollSelectionHorizontalForm;
    alias ScrollSelectionForm = org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm;
    alias CommonButtons = org_allbinary_input_motion_button_CommonButtons.CommonButtons;
    alias TouchButtonLocationHelper = org_allbinary_input_motion_button_TouchButtonLocationHelper.TouchButtonLocationHelper;
    

    static ScrollSelectionForm getInstance(string formLabel, ABCustomItem[] items)
    {
        BasicColorFactory basicColorFactory = BasicColorFactory.getInstance();
        TouchButtonLocationHelper touchButtonLocationHelper = new TouchButtonLocationHelper();
        DisplayInfoSingleton displayInfo = DisplayInfoSingleton.getInstance();
        int menuX = CommonButtons.getInstance().STANDARD_BUTTON_SIZE + touchButtonLocationHelper.getColumnsRemainderHalf();
        int width = displayInfo.getLastWidth() - (menuX * 2);
        Rectangle menuRectangle = new Rectangle(PointFactory.getInstance().createXY(menuX, 16), width, CommonButtons.getInstance().STANDARD_BUTTON_SIZE);
        return MultipleScrollSelectionHorizontalForm.createForm(formLabel, items, menuRectangle, FormTypeFactory.getInstance().HORIZONTAL_FORM, 0, basicColorFactory.BLACK, basicColorFactory.WHITE);
    }
}

