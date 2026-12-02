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
module org_allbinary_game_paint_help_InputMappingHelpPaintable;

import jall;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_input_GameKey;
static import org_allbinary_game_input_GameKeyFactory;
static import org_allbinary_game_input_Input;
static import org_allbinary_game_input_PlatformInputMappingFactory;
static import org_allbinary_game_input_mapping_GameInputMapping;
static import org_allbinary_game_input_mapping_PersistentInputMapping;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_color_BasicColorUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_string_CommonLabels;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_paint_help_HelpPaintable;
static import org_allbinary_game_paint_help_UpdateMyFontProperties;

class InputMappingHelpPaintable : org_allbinary_game_paint_help_HelpPaintable.HelpPaintable
{
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias GameKey = org_allbinary_game_input_GameKey.GameKey;
    alias GameKeyFactory = org_allbinary_game_input_GameKeyFactory.GameKeyFactory;
    alias Input = org_allbinary_game_input_Input.Input;
    alias PlatformInputMappingFactory = org_allbinary_game_input_PlatformInputMappingFactory.PlatformInputMappingFactory;
    alias GameInputMapping = org_allbinary_game_input_mapping_GameInputMapping.GameInputMapping;
    alias PersistentInputMapping = org_allbinary_game_input_mapping_PersistentInputMapping.PersistentInputMapping;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias BasicColorUtil = org_allbinary_graphics_color_BasicColorUtil.BasicColorUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias HelpPaintable = org_allbinary_game_paint_help_HelpPaintable.HelpPaintable;
    alias UpdateMyFontProperties = org_allbinary_game_paint_help_UpdateMyFontProperties.UpdateMyFontProperties;
    LogUtil logUtil;
    CommonStrings commonStrings;
    CommonSeps commonSeps;
    StringUtil stringUtil;
    private BasicColorFactory basicColorFactory;
    private GameKey NONE;
    private string EMPTY_STRING;
    private GameInputMapping[] gameInputMappingArray;
    private BasicArrayList[] keyMappingArray;
    private BasicColor[] actionBasicColor;
    private BasicColor[][] inputBasicColorArray;
    private BasicColor selectedBasicColor;
    private UpdateMyFontProperties updateMyFontProperties;
    enum string AND = " and ";
    enum string SEP = ", ";
    enum string MORE_THAN_TWO_IN_LIST_AND = ", and ";

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_InputMappingHelpPaintable()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.commonSeps = CommonSeps.getInstance();
    this.stringUtil = StringUtil.getInstance();
    this.basicColorFactory = BasicColorFactory.getInstance();
    this.NONE = GameKeyFactory.getInstance().NONE;
    this.EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING;
    this.keyMappingArray = new BasicArrayList[](0);
    this.actionBasicColor = BasicColorUtil.getInstance().ZERO_ARRAY;
    this.inputBasicColorArray = new BasicColor[][](0, 0);
    this.updateMyFontProperties = new UpdateMyFontProperties();
}
    static if (__traits(hasMember, org_allbinary_game_paint_help_HelpPaintable.HelpPaintable, "updateMeasurement") && __traits(getOverloads, org_allbinary_game_paint_help_HelpPaintable.HelpPaintable, "updateMeasurement").length > 0) alias updateMeasurement = org_allbinary_game_paint_help_HelpPaintable.HelpPaintable.updateMeasurement;
    static if (__traits(hasMember, org_allbinary_game_paint_help_HelpPaintable.HelpPaintable, "paint") && __traits(getOverloads, org_allbinary_game_paint_help_HelpPaintable.HelpPaintable, "paint").length > 0) alias paint = org_allbinary_game_paint_help_HelpPaintable.HelpPaintable.paint;
    

    this(GameInputMapping[] gameInputMappingArray, BasicColor backgroundBasicColor, BasicColor basicColor)
    {
        super("Input Mapping", backgroundBasicColor, basicColor);
        this.jfields_InputMappingHelpPaintable();
        this.gameInputMappingArray = gameInputMappingArray;
        this.update(this.NONE, this.NONE);
        if (backgroundBasicColor is this.basicColorFactory.WHITE || basicColor is this.basicColorFactory.WHITE) {
            this.selectedBasicColor = this.basicColorFactory.RED;
        } else {
            this.selectedBasicColor = this.basicColorFactory.WHITE;
        }
    }
    

    override void updateMeasurement(Graphics graphics)
    {
        Font font = graphics.getFont();
        UpdateMyFontProperties updateMyFontProperties = new UpdateMyFontProperties();
        updateMyFontProperties.charHeight = font.getHeight();
        StringMaker stringMaker = new StringMaker();
        string[] inputInfo = this.inputInfo;
        int size = cast(int) inputInfo.length;
        updateMyFontProperties.actionStringArray = new string[](size);
        updateMyFontProperties.keymappingBeginWidthArray = new int[](size);
        updateMyFontProperties.actionStringDeltaXArray = new int[](size);
        updateMyFontProperties.inputDeltaXArray = new int[][](size, 0);
        updateMyFontProperties.sepArray = new string[][](size, 0);
        updateMyFontProperties.sepWidthArray = new int[][](size, 0);
        BasicArrayList list;
        string keyMappings;
        string actionString;
        Input input;
        int size2 = 0;
        for (int index = 0; index < size; index++) {
            list = this.keyMappingArray[index];
            keyMappings = this.get(list);
            stringMaker.delete_(0, stringMaker.length());
            actionString = jstr(stringMaker.append(inputInfo[index]).append(commonSeps.COLON).append(commonSeps.SPACE).append(commonSeps.SPACE));
            updateMyFontProperties.actionStringArray[index] = actionString;
            stringMaker.delete_(0, stringMaker.length());
            updateMyFontProperties.keymappingBeginWidthArray[index] = (font.stringWidth(jstr(stringMaker.append(updateMyFontProperties.actionStringArray[index]).append(keyMappings))) >> 1);
            updateMyFontProperties.actionStringDeltaXArray[index] = font.stringWidth(actionString);
            size2 = list.size();
            updateMyFontProperties.inputDeltaXArray[index] = new int[](size2);
            updateMyFontProperties.sepArray[index] = new string[](size2);
            updateMyFontProperties.sepWidthArray[index] = new int[](size2);
            for (int index2 = 0; index2 < size2; index2++) {
                input = jcast!(Input)(list.objectArray[index2]);
                updateMyFontProperties.inputDeltaXArray[index][index2] = font.stringWidth(input.getName());
                updateMyFontProperties.sepArray[index][index2] = EMPTY_STRING;
                if (index2 + 1 < list.size()) {
                    if (list.size() == 2) {
                        updateMyFontProperties.sepArray[index][index2] = InputMappingHelpPaintable.AND;
                    } else {
                        if (index2 + 2 == list.size()) {
                            updateMyFontProperties.sepArray[index][index2] = InputMappingHelpPaintable.MORE_THAN_TWO_IN_LIST_AND;
                        } else {
                            updateMyFontProperties.sepArray[index][index2] = InputMappingHelpPaintable.SEP;
                        }
                    }
                }
                if (updateMyFontProperties.sepArray[index][index2] !is EMPTY_STRING) {
                    updateMyFontProperties.sepWidthArray[index][index2] = font.stringWidth(updateMyFontProperties.sepArray[index][index2]);
                }
            }
        }
        this.updateMyFontProperties = updateMyFontProperties;
        super.updateMeasurement(graphics);
    }
    

    void update(GameKey selectedGameKey, Input selectedInput)
    {
        StringMaker stringMaker = new StringMaker();
        this.logUtil.putF(jstr(stringMaker.append(CommonLabels.getInstance().START_LABEL).append("selected GameKey: ").append(this.stringUtil.toString(selectedGameKey)).append(" Input: ").append(this.stringUtil.toString(selectedInput))), this, this.commonStrings.UPDATE);
        PersistentInputMapping gameKeyMapping = PlatformInputMappingFactory.getInstance().getPersistentInputMappingInstance();
        int size = cast(int) this.gameInputMappingArray.length;
        string[] keyInfo = new string[](size);
        BasicArrayList[] keyMappingArray = new BasicArrayList[](size);
        BasicColor[] actionBasicColor = new BasicColor[](size);
        BasicColor[][] inputBasicColorArray = new BasicColor[][](size);
        GameInputMapping gameInputMapping;
        GameKey gameKey;
        BasicArrayList list;
        for (int index = 0; index < size; index++) {
            gameInputMapping = this.gameInputMappingArray[index];
            gameKey = gameInputMapping.getGameKey();
            list = gameKeyMapping.getInputMapping().getMappedInput(gameKey);
            int size2 = list.size();
            inputBasicColorArray[index] = new BasicColor[](size2);
            for (int index2 = 0; index2 < size2; index2++) {
                inputBasicColorArray[index][index2] = this.basicColor;
            }
            if (gameKey is selectedGameKey) {
                stringMaker.delete_(0, stringMaker.length());
                this.logUtil.putF(jstr(stringMaker.append("Found: selected GameKey: ").append(this.stringUtil.toString(selectedGameKey))), this, this.commonStrings.UPDATE);
                actionBasicColor[index] = this.selectedBasicColor;
                int indexOfSelectedInput = list.indexOf(selectedInput);
                if (indexOfSelectedInput >= 0) {
                    stringMaker.delete_(0, stringMaker.length());
                    this.logUtil.putF(jstr(stringMaker.append("Found: selected Input: ").append(this.stringUtil.toString(selectedInput))), this, this.commonStrings.UPDATE);
                    inputBasicColorArray[index][indexOfSelectedInput] = this.selectedBasicColor;
                }
            } else {
                actionBasicColor[index] = this.basicColor;
            }
            keyInfo[index] = gameInputMapping.getName();
            keyMappingArray[index] = list;
        }
        this.keyMappingArray = keyMappingArray;
        this.actionBasicColor = actionBasicColor;
        this.inputBasicColorArray = inputBasicColorArray;
        super.setInputInfoP(keyInfo);
        this.myFontProcessor = this.updateMyFontProcessor;
    }
    

    private string get(BasicArrayList keyList)
    {
        StringMaker stringBuffer = new StringMaker();
        Input key;
        int size = keyList.size();
        for (int index = 0; index < size; index++) {
            key = jcast!(Input)(keyList.objectArray[index]);
            stringBuffer.append(key.getName());
            if (index + 1 < keyList.size()) {
                if (keyList.size() == 2) {
                    stringBuffer.append(InputMappingHelpPaintable.AND);
                } else {
                    if (index + 2 == keyList.size()) {
                        stringBuffer.append(InputMappingHelpPaintable.MORE_THAN_TWO_IN_LIST_AND);
                    } else {
                        stringBuffer.append(InputMappingHelpPaintable.SEP);
                    }
                }
            }
        }
        return jstr(stringBuffer);
    }
    

    override void paint(Graphics graphics)
    {
        this.myFontProcessor.process(graphics);
        int halfWidth = this.displayInfo.getLastHalfWidth();
        graphics.setColor(this.basicColor.intValue());
        graphics.drawString(this.title, halfWidth - this.titleBeginWidth, this.updateMyFontProperties.charHeight, this.anchor);
        string[] inputInfo = this.inputInfo;
        int size = cast(int) inputInfo.length;
        int y = 0;
        int deltaX = 0;
        int size2 = 0;
        string actionString;
        Input input;
        BasicArrayList list;
        string sep;
        int beginWidth;
        for (int index = 0; index < size; index++) {
            y = (index + 3) * this.updateMyFontProperties.charHeight;
            deltaX = 0;
            list = this.keyMappingArray[index];
            size2 = list.size();
            beginWidth = this.updateMyFontProperties.keymappingBeginWidthArray[index];
            graphics.setColor(this.actionBasicColor[index].intValue());
            actionString = this.updateMyFontProperties.actionStringArray[index];
            graphics.drawString(actionString, halfWidth - beginWidth + deltaX, y, this.anchor);
            deltaX += this.updateMyFontProperties.actionStringDeltaXArray[index];
            for (int index2 = 0; index2 < size2; index2++) {
                input = jcast!(Input)(list.objectArray[index2]);
                graphics.setColor(this.inputBasicColorArray[index][index2].intValue());
                graphics.drawString(input.getName(), halfWidth - beginWidth + deltaX, y, this.anchor);
                deltaX += this.updateMyFontProperties.inputDeltaXArray[index][index2];
                sep = this.updateMyFontProperties.sepArray[index][index2];
                graphics.setColor(this.basicColor.intValue());
                graphics.drawString(sep, halfWidth - beginWidth + deltaX, y, this.anchor);
                deltaX += this.updateMyFontProperties.sepWidthArray[index][index2];
            }
        }
    }
}

