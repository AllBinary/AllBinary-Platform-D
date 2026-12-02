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
module org_allbinary_game_ag_layer_hud_basic_PlayerGameNotificationHud;

import jall;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_business_advertisement_GameAdStateFactory;
static import org_allbinary_canvas_Processor;
static import org_allbinary_game_GameAdState;
static import org_allbinary_game_ag_layer_hud_basic_notification_GameNotification;
static import org_allbinary_game_ag_layer_hud_basic_notification_GameNotificationHud;
static import org_allbinary_game_layer_hud_event_GameNotificationEventHandler;
static import org_allbinary_graphics_CustomGPoint;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;
static import org_allbinary_graphics_font_UpdateMyFontInterface;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_time_GameTickTimeDelayHelper;
static import org_allbinary_time_GameTickTimeDelayHelperFactory;
static import org_allbinary_time_TimeDelayHelper;
static import org_allbinary_util_CircularIndexUtil;
static import org_allbinary_game_ag_layer_hud_basic_SetAndRemoveProcessor;
static import org_allbinary_game_ag_layer_hud_basic_NextUnremoveableProcessor;

class PlayerGameNotificationHud : org_allbinary_game_ag_layer_hud_basic_notification_GameNotificationHud.GameNotificationHud, org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface
{
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias GameAdStateFactory = org_allbinary_business_advertisement_GameAdStateFactory.GameAdStateFactory;
    alias Processor = org_allbinary_canvas_Processor.Processor;
    alias GameAdState = org_allbinary_game_GameAdState.GameAdState;
    alias GameNotification = org_allbinary_game_ag_layer_hud_basic_notification_GameNotification.GameNotification;
    alias GameNotificationHud = org_allbinary_game_ag_layer_hud_basic_notification_GameNotificationHud.GameNotificationHud;
    alias GameNotificationEventHandler = org_allbinary_game_layer_hud_event_GameNotificationEventHandler.GameNotificationEventHandler;
    alias CustomGPoint = org_allbinary_graphics_CustomGPoint.CustomGPoint;
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    alias UpdateMyFontInterface = org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias GameTickTimeDelayHelper = org_allbinary_time_GameTickTimeDelayHelper.GameTickTimeDelayHelper;
    alias GameTickTimeDelayHelperFactory = org_allbinary_time_GameTickTimeDelayHelperFactory.GameTickTimeDelayHelperFactory;
    alias TimeDelayHelper = org_allbinary_time_TimeDelayHelper.TimeDelayHelper;
    alias CircularIndexUtil = org_allbinary_util_CircularIndexUtil.CircularIndexUtil;
    alias SetAndRemoveProcessor = org_allbinary_game_ag_layer_hud_basic_SetAndRemoveProcessor.SetAndRemoveProcessor;
    alias NextUnremoveableProcessor = org_allbinary_game_ag_layer_hud_basic_NextUnremoveableProcessor.NextUnremoveableProcessor;
    private GameTickTimeDelayHelper gameTickTimeDelayHelper;
    private string EMPTY_STRING;
    private DisplayInfoSingleton displayInfo;
    private TimeDelayHelper timeDelayHelper;
    private CircularIndexUtil circularIndexUtil;
    private GameNotification gameNotification;
    private GameNotification permanentGameNotification;
    private Processor setAndRemoveProcessor;
    private Processor nextUnremoveableProcessor;
    private Processor processor;
    private string PERMANENT_GAME_NOTIFICATION = "Permanent Game Notification: ";
    private string lastString;
    private string string_;
    private CustomGPoint point;
    private int width;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PlayerGameNotificationHud()
{
    this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
    this.EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING;
    this.displayInfo = DisplayInfoSingleton.getInstance();
    this.timeDelayHelper = new TimeDelayHelper(0);
    this.gameNotification = new GameNotification();
    this.permanentGameNotification = new GameNotification();
    this.setAndRemoveProcessor = new SetAndRemoveProcessor(this);
    this.nextUnremoveableProcessor = new NextUnremoveableProcessor(this);
    this.processor = Processor.getInstance();
    this.lastString = StringUtil.getInstance().EMPTY_STRING;
    this.string_ = this.EMPTY_STRING;
    this.point = CustomGPoint.NULL_CUSTOM_POINT;
}
    static if (__traits(hasMember, org_allbinary_game_ag_layer_hud_basic_notification_GameNotificationHud.GameNotificationHud, "updateMeasurement") && __traits(getOverloads, org_allbinary_game_ag_layer_hud_basic_notification_GameNotificationHud.GameNotificationHud, "updateMeasurement").length > 0) alias updateMeasurement = org_allbinary_game_ag_layer_hud_basic_notification_GameNotificationHud.GameNotificationHud.updateMeasurement;
    static if (__traits(hasMember, org_allbinary_game_ag_layer_hud_basic_notification_GameNotificationHud.GameNotificationHud, "getPoint") && __traits(getOverloads, org_allbinary_game_ag_layer_hud_basic_notification_GameNotificationHud.GameNotificationHud, "getPoint").length > 0) alias getPoint = org_allbinary_game_ag_layer_hud_basic_notification_GameNotificationHud.GameNotificationHud.getPoint;
    static if (__traits(hasMember, org_allbinary_game_ag_layer_hud_basic_notification_GameNotificationHud.GameNotificationHud, "add") && __traits(getOverloads, org_allbinary_game_ag_layer_hud_basic_notification_GameNotificationHud.GameNotificationHud, "add").length > 0) alias add = org_allbinary_game_ag_layer_hud_basic_notification_GameNotificationHud.GameNotificationHud.add;
    static if (__traits(hasMember, org_allbinary_game_ag_layer_hud_basic_notification_GameNotificationHud.GameNotificationHud, "processTick") && __traits(getOverloads, org_allbinary_game_ag_layer_hud_basic_notification_GameNotificationHud.GameNotificationHud, "processTick").length > 0) alias processTick = org_allbinary_game_ag_layer_hud_basic_notification_GameNotificationHud.GameNotificationHud.processTick;
    static if (__traits(hasMember, org_allbinary_game_ag_layer_hud_basic_notification_GameNotificationHud.GameNotificationHud, "clear") && __traits(getOverloads, org_allbinary_game_ag_layer_hud_basic_notification_GameNotificationHud.GameNotificationHud, "clear").length > 0) alias clear = org_allbinary_game_ag_layer_hud_basic_notification_GameNotificationHud.GameNotificationHud.clear;
    static if (__traits(hasMember, org_allbinary_game_ag_layer_hud_basic_notification_GameNotificationHud.GameNotificationHud, "paint") && __traits(getOverloads, org_allbinary_game_ag_layer_hud_basic_notification_GameNotificationHud.GameNotificationHud, "paint").length > 0) alias paint = org_allbinary_game_ag_layer_hud_basic_notification_GameNotificationHud.GameNotificationHud.paint;
    

    this(int location, int direction, int bufferZone, BasicColor basicColor)
    {
        super(location, direction, bufferZone, basicColor);
        this.jfields_PlayerGameNotificationHud();
        this.circularIndexUtil = CircularIndexUtil.createInstance(0);
        GameNotificationEventHandler gameNotificationEventHandler = GameNotificationEventHandler.getInstance();
        gameNotificationEventHandler.removeAllListeners();
        gameNotificationEventHandler.addListenerInterface(this);
    }
    

    override void updateMeasurement(Graphics graphics)
    {
        try {
            super.updateMeasurement(graphics);
            Font font = graphics.getFont();
            this.width = font.stringWidth(this.string_);
            this.processor.process();
            this.processor = Processor.getInstance();
        } catch (JException e) {
            LogUtil logUtil = LogUtil.getInstance();
            CommonStrings commonStrings = CommonStrings.getInstance();
            logUtil.put(commonStrings.EXCEPTION, this, commonStrings.UPDATE, e);
        }
    }
    

    override GPoint getPoint(int x, int y)
    {
        this.point = CustomGPoint.getInstance3(0, 0);
        this.point.setX(x);
        this.point.setY(y);
        return this.point;
    }
    

    override void add(string string_, Integer seconds, BasicColor basicColor, Boolean permanent)
    {
        if (permanent.booleanValue()) {
            if (this.lastString != string_) {
                this.lastString = string_;
                this.logUtil.putF(jstr(new StringMaker().append(this.PERMANENT_GAME_NOTIFICATION).append(string_)), this, this.commonStrings.ADD);
            }
            this.permanentGameNotification.add(string_, seconds, basicColor);
            this.circularIndexUtil.setSize(this.permanentGameNotification.getSize());
        } else {
            this.gameNotification.add(string_, seconds, basicColor);
        }
    }
    

    override void processTick()
    {
        if (this.timeDelayHelper.isTime(this.gameTickTimeDelayHelper.startTime)) {
            GameAdState gameAdState = GameAdStateFactory.getInstance().getCurrentInstance();
            if (gameAdState.isShowingAtLocation(this.getLocation())) {
                this.offsetY = -54;
            } else {
                this.offsetY = 0;
            }
            if (this.gameNotification.getSize() > 0) {
                this.setAndRemove();
            } else if (this.permanentGameNotification.getSize() > 0) {
                this.setNextUnremoveable();
            } else {
                this.string_ = this.EMPTY_STRING;
            }
        }
    }
    

    private void setAndRemove()
    {
        this.string_ = jstringOf(this.gameNotification.stringList.removeAt(0));
        this.processor = this.setAndRemoveProcessor;
    }
    

    void setAndRemoveProcess()
    {
        this.setX((this.displayInfo.getLastWidth() - this.width) >> 1);
        this.point.setX(this.getX());
        this.point.setY(this.getY());
        Integer time = jcast!(Integer)(this.gameNotification.timeList.removeAt(0));
        int iTime = time.intValue() * 1000;
        if (iTime == 0) {
            iTime = 500;
        }
        this.timeDelayHelper.delay = iTime;
        this.setBasicColorP(jcast!(BasicColor)(this.gameNotification.colorList.removeAt(0)));
    }
    

    private void setNextUnremoveable()
    {
        int index = this.circularIndexUtil.getIndex();
        this.string_ = jstringOf(this.permanentGameNotification.stringList.objectArray[index]);
        this.processor = this.nextUnremoveableProcessor;
    }
    

    void setNextUnremoveableProcess()
    {
        int index = this.circularIndexUtil.getIndex();
        this.setX((this.displayInfo.getLastWidth() - this.width) >> 1);
        this.point.setX(this.getX());
        this.point.setY(this.getY());
        Integer time = jcast!(Integer)(this.permanentGameNotification.timeList.objectArray[index]);
        this.timeDelayHelper.delay = time.intValue() * 1000;
        this.setBasicColorP(jcast!(BasicColor)(this.permanentGameNotification.colorList.objectArray[index]));
        this.circularIndexUtil.next();
    }
    

    override void clear()
    {
        this.gameNotification.clear();
        this.permanentGameNotification.clear();
    }
    

    override void paint(Graphics graphics)
    {
        this.myFontProcessor.process(graphics);
        super.paintString(graphics, this.string_);
    }
}

