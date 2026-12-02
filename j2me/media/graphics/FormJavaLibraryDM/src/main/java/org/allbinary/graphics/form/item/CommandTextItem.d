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
module org_allbinary_graphics_form_item_CommandTextItem;

import jall;
static import javax_microedition_lcdui_Command;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_form_item_ABTextItem;

class CommandTextItem : org_allbinary_graphics_form_item_ABTextItem.ABTextItem
{
    alias Command = javax_microedition_lcdui_Command.Command;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias ABTextItem = org_allbinary_graphics_form_item_ABTextItem.ABTextItem;
    private Command command;
    static if (__traits(hasMember, org_allbinary_graphics_form_item_ABTextItem.ABTextItem, "isFocusable") && __traits(getOverloads, org_allbinary_graphics_form_item_ABTextItem.ABTextItem, "isFocusable").length > 0) alias isFocusable = org_allbinary_graphics_form_item_ABTextItem.ABTextItem.isFocusable;
    

    this(Command command, int layout, string altText, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
    {
        super(command.getLabel(), layout, altText, backgroundBasicColor, foregroundBasicColor);
        this.command = command;
    }
    

    override bool isFocusable()
    {
        return true;
    }
    

    Command getCommand()
    {
        return this.command;
    }
}

