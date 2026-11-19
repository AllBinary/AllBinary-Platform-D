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
module org_allbinary_game_layer_hud_event_GameNotificationEvent;

import jall;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_util_event_AllBinaryEventObject;

class GameNotificationEvent : org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject
{
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    private string string_;
    private Integer seconds;
    private BasicColor basicColor;
    private Boolean removeable;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GameNotificationEvent()
{
    this.string_ = StringUtil.getInstance().EMPTY_STRING;
    this.basicColor = BasicColorFactory.getInstance().BLACK;
}
    

    this(JObject anyType, string string_, Integer seconds, BasicColor basicColor, Boolean permanent)
    {
        super(anyType);
        this.jfields_GameNotificationEvent();
        this.setString(string_);
        this.seconds = seconds;
        this.setBasicColorP(basicColor);
        this.removeable = permanent;
    }
    

    string getString()
    {
        return this.string_;
    }
    

    Integer getSeconds()
    {
        return this.seconds;
    }
    

    BasicColor getBasicColorP()
    {
        return this.basicColor;
    }
    

    Boolean getPermanent()
    {
        return this.removeable;
    }
    

    void setString(string string_)
    {
        this.string_ = string_;
    }
    

    void setBasicColorP(BasicColor basicColor)
    {
        this.basicColor = basicColor;
    }
}

