/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
module org_allbinary_game_layer_unit_UnitWaypointStrings;

import jall;
static import org_allbinary_string_CommonLabels;

class UnitWaypointStrings : JObjectBase
{
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    string PATHING = "Pathing";
    string WANDERING = "Order?";
    string THINKING = "Thinking";
    string THINKING_ABOUT_TARGET = "Hmmm";
    string TARGET = "Target";
    string KILL = "Kill!";
    string STOP = "Stop";
    string WAYPOINT_DESTROYED_SHORT = "Uh Oh";
    string WAYPOINT_DESTROYED = "Waypoint Destroyed";
    string ALL_VISITED_SHORT = "Arrived";
    string ALL_VISITED = "All Visited";
    string ALREADY_THERE_SHORT = "Again?";
    string ALREADY_THERE = "Already There";
    string NEXT_PATH_NODE;
    string _ALL_VISITED_SHORT = " Arrived";
    string _ALREADY_THERE_SHORT = " Again?";
    string VISITED_MOST_OF_THE_PATH = " visited most of the path";
    string RETURNING_AS_WAYPOINT_PATH_LIST = " returning as waypointPathsList was runningWaypointPathList";
    private static __gshared UnitWaypointStrings jcell_instance;
    private static ref UnitWaypointStrings instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new UnitWaypointStrings();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_UnitWaypointStrings()
{
    this.NEXT_PATH_NODE = CommonLabels.getInstance().NEXT ~ " Path Node";
}

this()
{
    this.jfields_UnitWaypointStrings();
}
    

    static UnitWaypointStrings getInstance()
    {
        return UnitWaypointStrings.instance;
    }
}

