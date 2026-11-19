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
module org_allbinary_input_motion_gesture_MirrorMotionGestureEventUtil;

import jall;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_graphics_PointFactory;
static import org_allbinary_input_motion_gesture_observer_MotionEventCircularPool;
static import org_allbinary_input_motion_gesture_observer_MotionGestureEvent;

class MirrorMotionGestureEventUtil : JObjectBase
{
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias PointFactory = org_allbinary_graphics_PointFactory.PointFactory;
    alias MotionEventCircularPool = org_allbinary_input_motion_gesture_observer_MotionEventCircularPool.MotionEventCircularPool;
    alias MotionGestureEvent = org_allbinary_input_motion_gesture_observer_MotionGestureEvent.MotionGestureEvent;
    private MotionEventCircularPool motionEventCircularPool;
    private static __gshared MirrorMotionGestureEventUtil jcell_instance;
    private static ref MirrorMotionGestureEventUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new MirrorMotionGestureEventUtil();
}
    

    this()
    {
        this.motionEventCircularPool = MotionEventCircularPool.createPool(Integer.MAX_VALUE);
    }
    

    MotionGestureEvent mirrorVerticle(MotionGestureEvent motionGestureEvent, int halfWidth)
    {
        MotionGestureEvent event = this.motionEventCircularPool.getInstance(motionGestureEvent.getMotionGesture());
        int previousNewX = this.getNewX(motionGestureEvent.getPreviousPoint().getX(), halfWidth);
        int currentNewX = this.getNewX(motionGestureEvent.getCurrentPoint().getX(), halfWidth);
        PointFactory pointFactory = PointFactory.getInstance();
        GPoint mirroredPreviousPoint = pointFactory.createXY(previousNewX, motionGestureEvent.getPreviousPoint().getY());
        GPoint mirroredCurrentPoint = pointFactory.createXY(currentNewX, motionGestureEvent.getCurrentPoint().getY());
        event.setPreviousPoint(mirroredPreviousPoint);
        event.setCurrentPoint(mirroredCurrentPoint);
        return event;
    }
    

    int getNewX(int x, int halfWidth)
    {
        int newX;
        if (x > halfWidth) {
            newX = halfWidth - (x - halfWidth);
        } else {
            newX = halfWidth + (halfWidth - x);
        }
        return newX;
    }
    

    static MirrorMotionGestureEventUtil getInstance()
    {
        return MirrorMotionGestureEventUtil.instance;
    }
}

