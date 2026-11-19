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
module org_allbinary_input_motion_gesture_MotionGestureRecognizer;

import jall;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_graphics_Line;
static import org_allbinary_graphics_PointFactory;
static import org_allbinary_input_motion_gesture_configuration_MotionGestureConfiguration;
static import org_allbinary_input_motion_gesture_configuration_MotionGestureConfigurationFactory;
static import org_allbinary_input_motion_gesture_observer_BasicMotionGesturesHandler;
static import org_allbinary_input_motion_gesture_observer_MotionEventCircularPool;
static import org_allbinary_input_motion_gesture_observer_MotionGestureEvent;
static import org_allbinary_input_motion_gesture_observer_MovedMotionGesturesHandler;
static import org_allbinary_input_motion_gesture_observer_ScrolledMotionGesturesHandler;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_math_J2SEMath;
static import org_allbinary_logic_util_event_handler_BasicEventHandler;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_input_motion_gesture_TouchMotionGestureFactory;
static import org_allbinary_input_motion_gesture_MotionGestureInput;

class MotionGestureRecognizer : JObjectBase
{
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias Line = org_allbinary_graphics_Line.Line;
    alias PointFactory = org_allbinary_graphics_PointFactory.PointFactory;
    alias MotionGestureConfiguration = org_allbinary_input_motion_gesture_configuration_MotionGestureConfiguration.MotionGestureConfiguration;
    alias MotionGestureConfigurationFactory = org_allbinary_input_motion_gesture_configuration_MotionGestureConfigurationFactory.MotionGestureConfigurationFactory;
    alias BasicMotionGesturesHandler = org_allbinary_input_motion_gesture_observer_BasicMotionGesturesHandler.BasicMotionGesturesHandler;
    alias MotionEventCircularPool = org_allbinary_input_motion_gesture_observer_MotionEventCircularPool.MotionEventCircularPool;
    alias MotionGestureEvent = org_allbinary_input_motion_gesture_observer_MotionGestureEvent.MotionGestureEvent;
    alias MovedMotionGesturesHandler = org_allbinary_input_motion_gesture_observer_MovedMotionGesturesHandler.MovedMotionGesturesHandler;
    alias ScrolledMotionGesturesHandler = org_allbinary_input_motion_gesture_observer_ScrolledMotionGesturesHandler.ScrolledMotionGesturesHandler;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias J2SEMath = org_allbinary_logic_math_J2SEMath.J2SEMath;
    alias BasicEventHandler = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias TouchMotionGestureFactory = org_allbinary_input_motion_gesture_TouchMotionGestureFactory.TouchMotionGestureFactory;
    alias MotionGestureInput = org_allbinary_input_motion_gesture_MotionGestureInput.MotionGestureInput;
    LogUtil logUtil;
    private J2SEMath j2seMath;
    private GPoint origin;
    private GPoint previous;
    private GPoint intermediate;
    private Line line;
    private BasicMotionGesturesHandler motionGesturesHandler;
    private BasicEventHandler movedMotionGesturesHandler;
    private BasicEventHandler scrolledMotionGesturesHandler;
    private MotionEventCircularPool motionEventCircularPool;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_MotionGestureRecognizer()
{
    this.logUtil = LogUtil.getInstance();
    this.j2seMath = J2SEMath.getInstance();
    this.origin = PointFactory.getInstance().ZERO_ZERO;
    this.previous = this.origin;
    this.intermediate = this.origin;
    this.line = new Line(this.origin, this.origin);
}
    

    this(int id)
    {
        this.jfields_MotionGestureRecognizer();
        this.motionEventCircularPool = MotionEventCircularPool.createPool(id);
        BasicEventHandler motionGesturesHandler = new BasicEventHandler();
        BasicEventHandler movedMotionGesturesHandler = motionGesturesHandler;
        BasicEventHandler scrolledMotionGesturesHandler = motionGesturesHandler;
        try {
            motionGesturesHandler = BasicMotionGesturesHandler.getInstance();
            movedMotionGesturesHandler = MovedMotionGesturesHandler.getInstance();
            scrolledMotionGesturesHandler = ScrolledMotionGesturesHandler.getInstance();
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
        }
        this.motionGesturesHandler = jcast!(BasicMotionGesturesHandler)(motionGesturesHandler);
        this.movedMotionGesturesHandler = movedMotionGesturesHandler;
        this.scrolledMotionGesturesHandler = scrolledMotionGesturesHandler;
    }
    

    bool processPressedMotionEvent(GPoint current, int deviceId, int button)
    {
        this.intermediate = this.origin;
        this.previous = this.origin;
        MotionGestureEvent event = this.motionEventCircularPool.getInstance(TouchMotionGestureFactory.getInstance().PRESSED);
        event.setPreviousPoint(this.previous);
        event.setCurrentPoint(current);
        this.motionGesturesHandler.fireEvent(event);
        return true;
    }
    

    bool processReleasedMotionEvent(GPoint current, int deviceId, int button)
    {
        MotionGestureEvent event = this.motionEventCircularPool.getInstance(TouchMotionGestureFactory.getInstance().RELEASED);
        event.setPreviousPoint(this.previous);
        event.setCurrentPoint(current);
        this.motionGesturesHandler.fireEvent(event);
        return true;
    }
    

    void processDraggedMotionEvent(GPoint current, int deviceId, int buttonMask)
    {
        if (this.previous is this.origin || this.intermediate is this.origin) {
            this.previous = current;
            this.intermediate = current;
            return;
        }
        this.line.setP1(this.previous);
        this.line.setP2(current);
        int minimumMotionGesture = MotionGestureConfigurationFactory.getInstance().getMinimumMotionGesture();
        if (this.j2seMath.abs(cast(float) (this.line.getDeltaX())) < cast(float) (minimumMotionGesture) && this.j2seMath.abs(cast(float) (this.line.getDeltaY())) < cast(float) (minimumMotionGesture)) {
            this.intermediate = current;
            return;
        }
        double gradient = this.line.getGradient();
        double absGradient = cast(double) (this.j2seMath.abs(cast(float) (gradient)));
        MotionGestureConfiguration conf = MotionGestureConfigurationFactory.getInstance();
        TouchMotionGestureFactory touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
        MotionGestureInput newMotionGesture = touchMotionGestureFactory.NO_MOTION;
        double diagonalToleranceHigher = 12.0;
        double diagonalToleranceLower = 12.0;
        if (conf.isDiagonalMotionGestureAllowed()) {
            diagonalToleranceHigher = cast(double) ((90 - conf.getDiagonalTolerance()));
            diagonalToleranceLower = cast(double) (conf.getDiagonalTolerance());
        }
        if (absGradient > Math.tan(Math.toRadians(diagonalToleranceHigher))) {
            if (this.line.getDeltaY() > 0.0) {
                newMotionGesture = touchMotionGestureFactory.UP;
            } else {
                newMotionGesture = touchMotionGestureFactory.DOWN;
            }
        } else {
            if (absGradient < Math.tan(Math.toRadians(diagonalToleranceLower))) {
                if (this.line.getDeltaX() > 0.0) {
                    newMotionGesture = touchMotionGestureFactory.LEFT;
                } else {
                    newMotionGesture = touchMotionGestureFactory.RIGHT;
                }
            } else {
                if (gradient > 0.0) {
                    if (this.line.getDeltaX() > 0.0) {
                        newMotionGesture = touchMotionGestureFactory.DIAGONAL_UP_LEFT;
                    } else {
                        newMotionGesture = touchMotionGestureFactory.DIAGONAL_DOWN_RIGHT;
                    }
                } else {
                    if (this.line.getDeltaX() > 0.0) {
                        newMotionGesture = touchMotionGestureFactory.DIAGONAL_DOWN_LEFT;
                    } else {
                        newMotionGesture = touchMotionGestureFactory.DIAGONAL_UP_RIGHT;
                    }
                }
            }
        }
        this.previous = current;
        this.intermediate = current;
        MotionGestureEvent event = this.motionEventCircularPool.getInstance(newMotionGesture);
        event.setPreviousPoint(this.previous);
        event.setCurrentPoint(current);
        this.motionGesturesHandler.fireEvent(event);
        return;
    }
    

    bool processMovedMotionEvent(GPoint current, int deviceId, int button)
    {
        MotionGestureEvent event = this.motionEventCircularPool.getInstance(TouchMotionGestureFactory.getInstance().NO_MOTION);
        event.setPreviousPoint(this.previous);
        event.setCurrentPoint(current);
        this.movedMotionGesturesHandler.fireEvent(event);
        return true;
    }
    

    bool processScrolledMotionEvent(GPoint current, int deviceId, int button)
    {
        TouchMotionGestureFactory touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
        MotionGestureInput newMotionGesture = touchMotionGestureFactory.NO_MOTION;
        if (button > 0) {
            newMotionGesture = touchMotionGestureFactory.SCROLL_UP;
        } else if (button < 0) {
            newMotionGesture = touchMotionGestureFactory.SCROLL_DOWN;
        }
        MotionGestureEvent event = this.motionEventCircularPool.getInstance(newMotionGesture);
        event.setPreviousPoint(this.previous);
        event.setCurrentPoint(current);
        this.scrolledMotionGesturesHandler.fireEvent(event);
        return true;
    }
    

    BasicMotionGesturesHandler getMotionGesturesHandler()
    {
        return this.motionGesturesHandler;
    }
}

