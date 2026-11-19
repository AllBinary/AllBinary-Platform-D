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
module org_allbinary_graphics_form_item_CommandTextItemArrayFactory;

import jall;
static import javax_microedition_lcdui_Command;
static import javax_microedition_lcdui_ImageItem;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;
static import org_allbinary_graphics_form_ScreenInfo;
static import org_allbinary_logic_VectorUtil;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_util_visitor_Visitor;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_graphics_form_item_CommandTextItem;
static import org_allbinary_graphics_form_item_ABCustomItem;

class CommandTextItemArrayFactory : JObjectBase
{
    alias Command = javax_microedition_lcdui_Command.Command;
    alias ImageItem = javax_microedition_lcdui_ImageItem.ImageItem;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    alias ScreenInfo = org_allbinary_graphics_form_ScreenInfo.ScreenInfo;
    alias VectorUtil = org_allbinary_logic_VectorUtil.VectorUtil;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias Visitor = org_allbinary_logic_util_visitor_Visitor.Visitor;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias CommandTextItem = org_allbinary_graphics_form_item_CommandTextItem.CommandTextItem;
    alias ABCustomItem = org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem;
    private BasicArrayList list;
    private Visitor visitorInterface;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CommandTextItemArrayFactory()
{
    this.list = new BasicArrayListD();
}
    

    this(Visitor visitorInterface)
    {
        this.jfields_CommandTextItemArrayFactory();
        this.visitorInterface = visitorInterface;
    }
    

    final ABCustomItem[] getInstance(JObject vector, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
    {
        VectorUtil vectorUtil = VectorUtil.getInstance();
        int size = vectorUtil.getSize(vector);
        this.list.clear();
        CommandTextItem textItem;
        int priorityLimit = 7;
        DisplayInfoSingleton displayInfo = DisplayInfoSingleton.getInstance();
        bool isLargeEnoughDisplayForBigMenu = (displayInfo.isPortrait() && displayInfo.getLastHeight() >= ScreenInfo.getInstance().MEDIUM_WIDTH) || (!displayInfo.isPortrait() && displayInfo.getLastWidth() >= ScreenInfo.getInstance().MEDIUM_WIDTH);
        if (!isLargeEnoughDisplayForBigMenu && size > 3) {
            priorityLimit = 3;
        }
        Command command;
        for (int index = 0; index < size; index++) {
            command = jcast!(Command)(vectorUtil.elementAt(vector, index));
            if (command.getPriority() < priorityLimit) {
                Boolean aBoolean = jcast!(Boolean)(this.visitorInterface.visit(command));
                if (aBoolean.booleanValue()) {
                    textItem = new CommandTextItem(command, ImageItem.LAYOUT_DEFAULT, StringUtil.getInstance().EMPTY_STRING, backgroundBasicColor, foregroundBasicColor);
                    this.list.add(textItem);
                }
            }
        }
        ABCustomItem[] textItemArray = new ABCustomItem[](this.list.size());
        int size2 = cast(int) textItemArray.length;
        for (int index = 0; index < size2; index++) {
            textItemArray[index] = jcast!(ABCustomItem)(this.list.objectArray[index]);
        }
        return textItemArray;
    }
}

