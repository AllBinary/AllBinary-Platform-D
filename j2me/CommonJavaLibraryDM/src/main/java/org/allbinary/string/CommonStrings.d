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
module org_allbinary_string_CommonStrings;

import jall;

class CommonStrings : JObjectBase
{
    string EMPTY = "Empty";
    string CREATE_IMAGE = "createImage";
    string PLEASE_WAIT = "Please Wait";
    string PLEASE_WAIT_FOR_SERVER = "Please Wait Getting Data From Server...";
    string PERIODS = "...";
    string LOADING = "Loading...";
    string CONSTRUCTOR = "Constructor";
    string START = "Start";
    string END = "End";
    string EXCEPTION = "Exception";
    string EXCEPTION_LABEL = "Exception: ";
    string CLEANUP = "cleanup";
    string INIT = "init";
    string CLOSE = "close";
    string UP = "up";
    string DOWN = "down";
    string LEFT = "left";
    string RIGHT = "right";
    string[] DIRECTION_NAME;
    string CREATE = "Create";
    string REMOVE = "Remove";
    string UPDATE = "Update";
    string DELETE = "Delete";
    string delete_ = "delete";
    string LOAD = "load";
    string SAVE = "save";
    string ADD = "Add";
    string DROP = "Drop";
    string INSERT = "Insert";
    string VISIT = "visit";
    string START_METHOD_NAME;
    string END_METHOD_NAME = "end";
    string GET = "get";
    string PROCESS = "process";
    string GET_INSTANCE = "getInstance";
    string GET_LIST = "getList";
    string RUN = "run";
    string START_RUNNABLE = "Start Runnable";
    string RUNNING = "Running";
    string END_RUNNABLE = "End Runnable";
    string DISABLE = "disable";
    string ENABLE = "enable";
    string SUCCESS = "Command Success";
    string FAILURE = "Command Failed";
    string NOT_IMPLEMENTED = "Not Implemented";
    string UNKNOWN = "Unknown";
    string ON_EVENT = "onEvent";
    string IS_VALID = "isValid";
    string TOSTRING = "toString";
    string ADD_LISTENER = "addListener";
    string REMOVE_LISTENER = "removeListener";
    string SIZE = "size";
    private static __gshared CommonStrings jcell_instance;
    private static ref CommonStrings instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new CommonStrings();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CommonStrings()
{
    this.DIRECTION_NAME = jtyped(cast(string[])[this.DOWN, this.LEFT, this.RIGHT, this.UP]);
    this.START_METHOD_NAME = this.START;
}

this()
{
    this.jfields_CommonStrings();
}
    

    static CommonStrings getInstance()
    {
        return CommonStrings.instance;
    }
}

