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
module org_allbinary_bounds_LayerBounds;

import jall;
static import org_allbinary_bounds_event_BoundsChangeEvent;
static import org_allbinary_bounds_event_BoundsChangeEventListener;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_logic_communication_log_ForcedLogUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_logic_util_event_EventStrings;
static import org_allbinary_bounds_BoundsVisitorInterface;

class LayerBounds : JObjectBase, org_allbinary_bounds_event_BoundsChangeEventListener.BoundsChangeEventListener
{
    alias BoundsChangeEvent = org_allbinary_bounds_event_BoundsChangeEvent.BoundsChangeEvent;
    alias BoundsChangeEventListener = org_allbinary_bounds_event_BoundsChangeEventListener.BoundsChangeEventListener;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias ForcedLogUtil = org_allbinary_logic_communication_log_ForcedLogUtil.ForcedLogUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias EventStrings = org_allbinary_logic_util_event_EventStrings.EventStrings;
    alias BoundsVisitorInterface = org_allbinary_bounds_BoundsVisitorInterface.BoundsVisitorInterface;
    LogUtil logUtil;
    Rectangle rectangle;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_LayerBounds()
{
    this.logUtil = LogUtil.getInstance();
}
    

    this(Rectangle rectangle)
    {
        this.jfields_LayerBounds();
        this.rectangle = rectangle;
    }
    

    Rectangle getRectangleP()
    {
        return this.rectangle;
    }
    

    void visit(BoundsVisitorInterface boundsVisitorInterface)
    {
    }
    

    void onEvent(AllBinaryEventObject eventObject)
    {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
    }
    

    void onBoundsChangeEvent(BoundsChangeEvent boundsChangeEvent)
    {
        this.rectangle = boundsChangeEvent.getRectangle();
    }
}

