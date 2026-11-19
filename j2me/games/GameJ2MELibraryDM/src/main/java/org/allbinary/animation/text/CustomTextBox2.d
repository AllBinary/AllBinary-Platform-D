/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
module org_allbinary_animation_text_CustomTextBox2;

import jall;
static import javax_microedition_lcdui_CommandListener;
static import javax_microedition_lcdui_Font;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_form_item_CustomTextBox;

class CustomTextBox2 : org_allbinary_graphics_form_item_CustomTextBox.CustomTextBox
{
    alias CommandListener = javax_microedition_lcdui_CommandListener.CommandListener;
    alias Font = javax_microedition_lcdui_Font.Font;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias CustomTextBox = org_allbinary_graphics_form_item_CustomTextBox.CustomTextBox;
    

    this(CommandListener cmdListener, string label, string text, int maxSize, int constraints, Font font, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
    {
        super(cmdListener, label, text, maxSize, constraints, font, backgroundBasicColor, foregroundBasicColor);
        this.getTextFieldItem().setFocus(true);
    }
}

