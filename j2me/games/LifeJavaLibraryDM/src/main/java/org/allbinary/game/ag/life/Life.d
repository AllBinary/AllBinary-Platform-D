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
module org_allbinary_game_ag_life_Life;

import jall;
static import org_allbinary_game_ag_life_LifeInterface;

class Life : JObjectBase, org_allbinary_game_ag_life_LifeInterface.LifeInterface
{
    alias LifeInterface = org_allbinary_game_ag_life_LifeInterface.LifeInterface;
    private short lives;
    private short startLives;
    private short maxlives;
    private static __gshared Life jcell_NO_LIFE;
    static ref Life NO_LIFE() { jclinit(); return jcell_NO_LIFE; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NO_LIFE = Life.createLife();
}
    

    static Life createLife()
    {
        try {
            return new Life(cast(short) (0), cast(short) (0));
        } catch (JException e) {
            throw jthrowable(new JRuntimeException());
        }
        return null;
    }
    

    this(short lives, short maxlives)
    {
        this.maxlives = maxlives;
        if (lives > this.maxlives) {
            throw jthrowable(new JException("To Many Lives"));
        }
        this.lives = lives;
        this.startLives = lives;
    }
    

    short get()
    {
        return this.lives;
    }
    

    void set(short lives)
    {
        this.lives = lives;
    }
    

    void reset()
    {
        this.lives = this.startLives;
    }
    

    void add(short lives)
    {
        if (!this.reachedLimit()) {
            if (this.lives + lives <= cast(int) (this.getMaxlives())) {
                this.lives = cast(short) ((this.lives + lives));
            } else {
                this.lives = this.getMaxlives();
            }
        }
    }
    

    bool isAlive()
    {
        if (cast(int) (this.lives) <= 0) {
            return false;
        } else {
            return true;
        }
        return false;
    }
    

    short getMaxlives()
    {
        return this.maxlives;
    }
    

    private bool reachedLimit()
    {
        if (this.lives > this.maxlives || cast(int) (this.lives) < 0) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    void deaths(short lives)
    {
        if (!this.reachedLimit()) {
            if (this.lives - lives >= 0) {
                this.lives = cast(short) ((this.lives - lives));
            } else {
                this.lives = 0;
            }
        }
    }
    

    short getStartLives()
    {
        return this.startLives;
    }
    

    void setStartLives(short startLives)
    {
        this.startLives = startLives;
    }
}

