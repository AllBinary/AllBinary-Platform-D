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
module org_allbinary_business_advertisement_BottomLimiter;

import jall;
static import org_allbinary_game_GameAdState;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;
static import org_allbinary_business_advertisement_GameAdStateFactory;

class BottomLimiter : JObjectBase
{
    alias GameAdState = org_allbinary_game_GameAdState.GameAdState;
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    alias GameAdStateFactory = org_allbinary_business_advertisement_GameAdStateFactory.GameAdStateFactory;
    private int bottom;
    private int deltaY;
    private int lower;
    private int higher;
    private static __gshared BottomLimiter jcell_instance;
    private static ref BottomLimiter instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new BottomLimiter();
}
    

    static BottomLimiter getInstance()
    {
        return BottomLimiter.instance;
    }
    

    this()
    {
    }
    

    void init_(int lower, int higher)
    {
        this.lower = lower;
        this.higher = higher;
    }
    

    void update()
    {
        DisplayInfoSingleton displayInfo = DisplayInfoSingleton.getInstance();
        GameAdState gameAdState = GameAdStateFactory.getInstance().getCurrentInstance();
        if (gameAdState.isShowingAt()) {
            this.deltaY = this.higher;
        } else {
            this.deltaY = this.lower;
        }
        this.bottom = displayInfo.getLastHeight() - this.deltaY;
    }
    

    int getDeltaY()
    {
        return this.deltaY;
    }
    

    int getBottom()
    {
        return this.bottom;
    }
}

