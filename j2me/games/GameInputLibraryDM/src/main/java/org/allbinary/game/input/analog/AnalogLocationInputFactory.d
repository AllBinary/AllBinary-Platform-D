// Generated Code Do Not Modify
module org_allbinary_game_input_analog_AnalogLocationInputFactory;

import jall;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_game_input_analog_AnalogLocationInput;

class AnalogLocationInputFactory : JObjectBase
{
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias AnalogLocationInput = org_allbinary_game_input_analog_AnalogLocationInput.AnalogLocationInput;
    private BasicArrayList list;
    private static __gshared AnalogLocationInputFactory jcell_instance;
    private static ref AnalogLocationInputFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new AnalogLocationInputFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_AnalogLocationInputFactory()
{
    this.list = new BasicArrayListD();
}
    

    static AnalogLocationInputFactory getInstance()
    {
        return AnalogLocationInputFactory.instance;
    }
    

    this()
    {
        this.jfields_AnalogLocationInputFactory();
    }
    

    void addPlayer(int playerInputId)
    {
        AnalogLocationInput analogLocationInput = AnalogLocationInput.NULL_ANALOG_LOCATION_INPUT;
        if (playerInputId < this.list.size()) {
            analogLocationInput = jcast!(AnalogLocationInput)(this.list.get(playerInputId));
        }
        if (analogLocationInput is AnalogLocationInput.NULL_ANALOG_LOCATION_INPUT) {
            analogLocationInput = new AnalogLocationInput(playerInputId);
            this.list.add(analogLocationInput);
        }
    }
    

    AnalogLocationInput getInstanceForPlayer(int playerInputId)
    {
        return jcast!(AnalogLocationInput)(this.list.get(playerInputId));
    }
    

    BasicArrayList getList()
    {
        return this.list;
    }
}

