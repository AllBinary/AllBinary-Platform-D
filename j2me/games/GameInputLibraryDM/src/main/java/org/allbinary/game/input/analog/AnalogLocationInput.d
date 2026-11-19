// Generated Code Do Not Modify
module org_allbinary_game_input_analog_AnalogLocationInput;

import jall;
static import org_allbinary_graphics_CustomGPoint;

class AnalogLocationInput : JObjectBase
{
    alias CustomGPoint = org_allbinary_graphics_CustomGPoint.CustomGPoint;
    private int playerId;
    private CustomGPoint customGPoint;
    private int rz;
    private int rightTrigger;
    private int leftTrigger;
    private static __gshared AnalogLocationInput jcell_NULL_ANALOG_LOCATION_INPUT;
    static ref AnalogLocationInput NULL_ANALOG_LOCATION_INPUT() { jclinit(); return jcell_NULL_ANALOG_LOCATION_INPUT; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_ANALOG_LOCATION_INPUT = new AnalogLocationInput(-1);
}
    

    this(int playerId)
    {
        this.playerId = playerId;
        this.customGPoint = new CustomGPoint(0, 0, 0);
    }
    

    int getPlayerId()
    {
        return this.playerId;
    }
    

    CustomGPoint getCustomGPoint()
    {
        return this.customGPoint;
    }
    

    int getRz()
    {
        return this.rz;
    }
    

    void setRz(int rz)
    {
        this.rz = rz;
    }
    

    int getRightTrigger()
    {
        return this.rightTrigger;
    }
    

    void setRightTrigger(int rightTrigger)
    {
        this.rightTrigger = rightTrigger;
    }
    

    int getLeftTrigger()
    {
        return this.leftTrigger;
    }
    

    void setLeftTrigger(int leftTrigger)
    {
        this.leftTrigger = leftTrigger;
    }
}

