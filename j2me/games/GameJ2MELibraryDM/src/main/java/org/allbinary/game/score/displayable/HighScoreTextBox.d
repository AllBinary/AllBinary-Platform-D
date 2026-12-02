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
module org_allbinary_game_score_displayable_HighScoreTextBox;

import jall;
static import javax_microedition_lcdui_CommandListener;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_TextField;
static import org_allbinary_PostGameCommandFactory;
static import org_allbinary_game_GameInfo;
static import org_allbinary_game_score_HighScore;
static import org_allbinary_game_score_HighScoresHelperBaseInterface;
static import org_allbinary_game_score_HighScoresFactoryInterface;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_form_item_CustomTextBox;
static import org_allbinary_graphics_paint_NullPaintable;
static import org_allbinary_graphics_paint_Paintable;
static import org_allbinary_graphics_paint_SimpleTextPaintable;
static import org_allbinary_input_event_VirtualKeyboardEventHandler;
static import org_allbinary_logic_system_os_GenericOperatingSystem;
static import org_allbinary_logic_system_os_OperatingSystemFactory;
static import org_allbinary_logic_system_security_licensing_AbeClientInformationInterface;
static import org_allbinary_logic_system_security_licensing_InApplicationPurchaseFactory;
static import org_allbinary_game_score_displayable_HighScoreUtil;

class HighScoreTextBox : org_allbinary_graphics_form_item_CustomTextBox.CustomTextBox
{
    alias CommandListener = javax_microedition_lcdui_CommandListener.CommandListener;
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias TextField = javax_microedition_lcdui_TextField.TextField;
    alias PostGameCommandFactory = org_allbinary_PostGameCommandFactory.PostGameCommandFactory;
    alias GameInfo = org_allbinary_game_GameInfo.GameInfo;
    alias HighScore = org_allbinary_game_score_HighScore.HighScore;
    alias HighScoresHelperBaseInterface = org_allbinary_game_score_HighScoresHelperBaseInterface.HighScoresHelperBaseInterface;
    alias HighScoresFactoryInterface = org_allbinary_game_score_HighScoresFactoryInterface.HighScoresFactoryInterface;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias CustomTextBox = org_allbinary_graphics_form_item_CustomTextBox.CustomTextBox;
    alias NullPaintable = org_allbinary_graphics_paint_NullPaintable.NullPaintable;
    alias Paintable = org_allbinary_graphics_paint_Paintable.Paintable;
    alias SimpleTextPaintable = org_allbinary_graphics_paint_SimpleTextPaintable.SimpleTextPaintable;
    alias VirtualKeyboardEventHandler = org_allbinary_input_event_VirtualKeyboardEventHandler.VirtualKeyboardEventHandler;
    alias GenericOperatingSystem = org_allbinary_logic_system_os_GenericOperatingSystem.GenericOperatingSystem;
    alias OperatingSystemFactory = org_allbinary_logic_system_os_OperatingSystemFactory.OperatingSystemFactory;
    alias AbeClientInformationInterface = org_allbinary_logic_system_security_licensing_AbeClientInformationInterface.AbeClientInformationInterface;
    alias InApplicationPurchaseFactory = org_allbinary_logic_system_security_licensing_InApplicationPurchaseFactory.InApplicationPurchaseFactory;
    alias HighScoreUtil = org_allbinary_game_score_displayable_HighScoreUtil.HighScoreUtil;
    private VirtualKeyboardEventHandler virtualKeyboardEventHandler;
    private HighScoreUtil highScoreUtil;
    private Paintable pleaseWait;
    private Paintable paintable;
    bool submitted = false;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_HighScoreTextBox()
{
    this.virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();
    this.pleaseWait = new SimpleTextPaintable(this.commonStrings.PLEASE_WAIT, BasicColorFactory.getInstance().WHITE);
    this.paintable = NullPaintable.getInstance();
}
    static if (__traits(hasMember, org_allbinary_graphics_form_item_CustomTextBox.CustomTextBox, "initCommands") && __traits(getOverloads, org_allbinary_graphics_form_item_CustomTextBox.CustomTextBox, "initCommands").length > 0) alias initCommands = org_allbinary_graphics_form_item_CustomTextBox.CustomTextBox.initCommands;
    static if (__traits(hasMember, org_allbinary_graphics_form_item_CustomTextBox.CustomTextBox, "open") && __traits(getOverloads, org_allbinary_graphics_form_item_CustomTextBox.CustomTextBox, "open").length > 0) alias open = org_allbinary_graphics_form_item_CustomTextBox.CustomTextBox.open;
    static if (__traits(hasMember, org_allbinary_graphics_form_item_CustomTextBox.CustomTextBox, "close") && __traits(getOverloads, org_allbinary_graphics_form_item_CustomTextBox.CustomTextBox, "close").length > 0) alias close = org_allbinary_graphics_form_item_CustomTextBox.CustomTextBox.close;
    static if (__traits(hasMember, org_allbinary_graphics_form_item_CustomTextBox.CustomTextBox, "update") && __traits(getOverloads, org_allbinary_graphics_form_item_CustomTextBox.CustomTextBox, "update").length > 0) alias update = org_allbinary_graphics_form_item_CustomTextBox.CustomTextBox.update;
    static if (__traits(hasMember, org_allbinary_graphics_form_item_CustomTextBox.CustomTextBox, "paint") && __traits(getOverloads, org_allbinary_graphics_form_item_CustomTextBox.CustomTextBox, "paint").length > 0) alias paint = org_allbinary_graphics_form_item_CustomTextBox.CustomTextBox.paint;
    static if (__traits(hasMember, org_allbinary_graphics_form_item_CustomTextBox.CustomTextBox, "submit") && __traits(getOverloads, org_allbinary_graphics_form_item_CustomTextBox.CustomTextBox, "submit").length > 0) alias submit = org_allbinary_graphics_form_item_CustomTextBox.CustomTextBox.submit;
    

    this(HighScoresFactoryInterface highScoresFactoryInterface, HighScoresHelperBaseInterface highScoresHelper, AbeClientInformationInterface abeClientInformation, GameInfo gameInfo, CommandListener cmdListener, string name, HighScore highScore, BasicColor backgrounBasicColor, BasicColor foregroundBasicColor)
    {
        super(cmdListener, "New High Score Enter Name:", name, 12, TextField.ANY, Font.getDefaultFont(), backgrounBasicColor, foregroundBasicColor);
        this.jfields_HighScoreTextBox();
        this.highScoreUtil = new HighScoreUtil(highScoresFactoryInterface, highScoresHelper, abeClientInformation, gameInfo, cmdListener, name, highScore);
        GenericOperatingSystem operatingSystemInterface = OperatingSystemFactory.getInstance().getOperatingSystemInstance();
        if (operatingSystemInterface.isOverScan()) {
            string username = InApplicationPurchaseFactory.getInstance().getUserName();
            this.getTextFieldItem().setString(username);
        }
    }
    

    override void initCommands(CommandListener cmdListener)
    {
        this.removeAllCommands();
        PostGameCommandFactory.getInstance().addCommands(this);
        this.addCommand(HighScoreUtil.SUBMIT_TEXTBOX_COMMAND);
        this.setCommandListener(cmdListener);
    }
    

    override void open()
    {
        this.virtualKeyboardEventHandler.open();
        this.paintable = NullPaintable.getInstance();
        super.open();
    }
    

    override void close()
    {
        this.virtualKeyboardEventHandler.close();
        this.paintable = this.pleaseWait;
        this.repaintBehavior.onChangeRepaint(this);
        super.close();
        this.removeCommand(HighScoreUtil.SUBMIT_TEXTBOX_COMMAND);
        this.update();
        if (this.submitted) {
            this.highScoreUtil.saveHighScore();
        } else {
        }
        this.paintable = NullPaintable.getInstance();
        this.repaintBehavior.onChangeRepaint(this);
    }
    

    override void update()
    {
        string name = this.getTextFieldItem().getString();
        this.highScoreUtil.update(name);
        super.update();
    }
    

    override void paint(Graphics graphics)
    {
        super.paint(graphics);
        this.paintable.paint(graphics);
    }
    

    void saveHighScore()
    {
        this.highScoreUtil.saveHighScore();
    }
    

    override void submit()
    {
        this.highScoreUtil.submit(this);
    }
}

