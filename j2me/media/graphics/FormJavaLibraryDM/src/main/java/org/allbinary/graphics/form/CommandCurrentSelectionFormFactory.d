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
module org_allbinary_graphics_form_CommandCurrentSelectionFormFactory;

import jall;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_configuration_feature_TouchFeatureFactory;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_form_item_ABCustomItem;
static import org_allbinary_graphics_form_ScrollSelectionFormNoneFactory;
static import org_allbinary_graphics_form_CommandCurrentSelectionForm;
static import org_allbinary_graphics_form_ScrollSelectionForm;
static import org_allbinary_graphics_form_FormType;

class CommandCurrentSelectionFormFactory : JObjectBase
{
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias TouchFeatureFactory = org_allbinary_game_configuration_feature_TouchFeatureFactory.TouchFeatureFactory;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias ABCustomItem = org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem;
    alias ScrollSelectionFormNoneFactory = org_allbinary_graphics_form_ScrollSelectionFormNoneFactory.ScrollSelectionFormNoneFactory;
    alias CommandCurrentSelectionForm = org_allbinary_graphics_form_CommandCurrentSelectionForm.CommandCurrentSelectionForm;
    alias ScrollSelectionForm = org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm;
    alias FormType = org_allbinary_graphics_form_FormType.FormType;
    

    static ScrollSelectionForm getInstance(string title, ABCustomItem[] items, Rectangle rectangle, FormType formType, int border, bool moveForSmallScreen, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
    {
        if (Features.getInstance().isFeature(TouchFeatureFactory.getInstance().TOUCH_ENABLED)) {
            ScrollSelectionForm scrollSelectionForm = new CommandCurrentSelectionForm(title, items, border, moveForSmallScreen, backgroundBasicColor, foregroundBasicColor);
            scrollSelectionForm.init_(rectangle, formType);
            return scrollSelectionForm;
        } else {
            return ScrollSelectionFormNoneFactory.getInstance();
        }
        return null;
    }
}

