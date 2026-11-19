// Generated Code Do Not Modify
module org_allbinary_game_BasicGameInfoFactory;

import jall;

class BasicGameInfoFactory : JObjectBase
{
    int currentReleaseIndex;
    int currentDestroyIndex;
    int total;
    private static __gshared BasicGameInfoFactory jcell_SINGLETON;
    private static ref BasicGameInfoFactory SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new BasicGameInfoFactory();
}
    

    static BasicGameInfoFactory getInstance()
    {
        return BasicGameInfoFactory.SINGLETON;
    }
    

    this()
    {
    }
    

    void init_(int total)
    {
        this.currentReleaseIndex = 0;
        this.currentDestroyIndex = 0;
        this.total = total;
    }
    

    bool isPeaked()
    {
        if (this.currentDestroyIndex >= this.total) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    int howManyLeft()
    {
        return this.total - this.currentDestroyIndex;
    }
}

