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
module org_allbinary_input_motion_gesture_configuration_MotionGestureConfiguration;

import jall;
static import org_allbinary_game_input_CompleteMotionGestureInputEvent;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_input_motion_gesture_MotionGestureToMotionGestureActionAssociation;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;

class MotionGestureConfiguration : JObjectBase
{
    alias CompleteMotionGestureInputEvent = org_allbinary_game_input_CompleteMotionGestureInputEvent.CompleteMotionGestureInputEvent;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias MotionGestureToMotionGestureActionAssociation = org_allbinary_input_motion_gesture_MotionGestureToMotionGestureActionAssociation.MotionGestureToMotionGestureActionAssociation;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    private bool diagonalMotionGestureAllowed = true;
    private int diagonalTolerance = 7;
    private int minimumMotionGesture = 9;
    private string button;
    private BasicColor color;
    private bool executingActions = true;
    private int mouseButtonMask = 0;
    private BasicArrayList activeCommands;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_MotionGestureConfiguration()
{
    this.button = StringUtil.getInstance().EMPTY_STRING;
    this.color = BasicColorFactory.getInstance().BLUE;
    this.activeCommands = new BasicArrayListD();
}
    

    this()
    {
        this.jfields_MotionGestureConfiguration();
    }
    

    void addMotionGestureAction(BasicArrayList list, CompleteMotionGestureInputEvent commandAction)
    {
        this.activeCommands.add(new MotionGestureToMotionGestureActionAssociation(list, commandAction));
    }
    

    void clearMotionGestureAction()
    {
        this.activeCommands.clear();
    }
    

    BasicArrayList getAssociateCommandActionsList()
    {
        return this.activeCommands;
    }
    

    bool isDiagonalMotionGestureAllowed()
    {
        return this.diagonalMotionGestureAllowed;
    }
    

    bool isExecutingActionsAllowed()
    {
        return this.executingActions;
    }
    

    void setExecutingActionsAllowed(bool executingActionAllowed)
    {
        this.executingActions = executingActionAllowed;
    }
    

    void setDiagonalMotionGestureAllowed(bool diagonalMotionGestureAllowed)
    {
        this.diagonalMotionGestureAllowed = diagonalMotionGestureAllowed;
    }
    

    int getDiagonalTolerance()
    {
        return this.diagonalTolerance;
    }
    

    void setDiagonalTolerance(int diagonalTolerance)
    {
        this.diagonalTolerance = diagonalTolerance;
    }
    

    int getMinimumMotionGesture()
    {
        return this.minimumMotionGesture;
    }
    

    void setMinimumMotionGesture(int minimumMotionGesture)
    {
        this.minimumMotionGesture = minimumMotionGesture;
    }
    

    string getButton()
    {
        return this.button;
    }
    

    void setButton(string button)
    {
        this.button = button;
    }
    

    BasicColor getColor()
    {
        return this.color;
    }
    

    void setColor(BasicColor color)
    {
        this.color = color;
    }
    

    int getMouseButtonMask()
    {
        return this.mouseButtonMask;
    }
    

    void setMouseButtonMask(int mouseButtonMask)
    {
        this.mouseButtonMask = mouseButtonMask;
    }
}

