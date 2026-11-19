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
module org_allbinary_game_input_PCKeyFactory;

import jall;
static import org_allbinary_math_PositionStrings;
static import org_allbinary_string_CommonPhoneStrings;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_game_input_PCGameKey;
static import org_allbinary_game_input_Input;

class PCKeyFactory : JObjectBase
{
    alias PositionStrings = org_allbinary_math_PositionStrings.PositionStrings;
    alias CommonPhoneStrings = org_allbinary_string_CommonPhoneStrings.CommonPhoneStrings;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias PCGameKey = org_allbinary_game_input_PCGameKey.PCGameKey;
    alias Input = org_allbinary_game_input_Input.Input;
    PCGameKey UNKNOWN;
    PCGameKey ENTER;
    PCGameKey _A;
    PCGameKey _B;
    PCGameKey _C;
    PCGameKey _D;
    PCGameKey _E;
    PCGameKey _F;
    PCGameKey _G;
    PCGameKey _H;
    PCGameKey _I;
    PCGameKey _J;
    PCGameKey _K;
    PCGameKey _L;
    PCGameKey _M;
    PCGameKey _N;
    PCGameKey _O;
    PCGameKey _P;
    PCGameKey _Q;
    PCGameKey _R;
    PCGameKey _S;
    PCGameKey _T;
    PCGameKey _U;
    PCGameKey _V;
    PCGameKey _W;
    PCGameKey _X;
    PCGameKey _Y;
    PCGameKey _Z;
    PCGameKey a;
    PCGameKey b;
    PCGameKey c;
    PCGameKey d;
    PCGameKey e;
    PCGameKey f;
    PCGameKey g;
    PCGameKey h;
    PCGameKey i;
    PCGameKey j;
    PCGameKey k;
    PCGameKey l;
    PCGameKey m;
    PCGameKey n;
    PCGameKey o;
    PCGameKey p;
    PCGameKey q;
    PCGameKey r;
    PCGameKey s;
    PCGameKey t;
    PCGameKey u;
    PCGameKey v;
    PCGameKey w;
    PCGameKey x;
    PCGameKey y;
    PCGameKey z;
    PCGameKey ZERO;
    PCGameKey ONE;
    PCGameKey TWO;
    PCGameKey THREE;
    PCGameKey FOUR;
    PCGameKey FIVE;
    PCGameKey SIX;
    PCGameKey SEVEN;
    PCGameKey EIGHT;
    PCGameKey NINE;
    PCGameKey DPAD_UP;
    PCGameKey DPAD_DOWN;
    PCGameKey DPAD_LEFT;
    PCGameKey DPAD_RIGHT;
    PCGameKey DPAD_UP2;
    PCGameKey DPAD_DOWN2;
    PCGameKey DPAD_LEFT2;
    PCGameKey DPAD_RIGHT2;
    PCGameKey COMMA;
    PCGameKey SPACE;
    PCGameKey DEL;
    PCGameKey STAR;
    PCGameKey QUESTION;
    PCGameKey PERIOD;
    PCGameKey ESCAPE;
    PCGameKey BACK_SPACE;
    private static __gshared PCKeyFactory jcell_SINGLETON;
    private static ref PCKeyFactory SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new PCKeyFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PCKeyFactory()
{
    this.UNKNOWN = new PCGameKey(254, "UNKNOWN");
    this.ENTER = new PCGameKey(13, "Enter");
    this._A = new PCGameKey(65, "A");
    this._B = new PCGameKey(66, "B");
    this._C = new PCGameKey(67, "C");
    this._D = new PCGameKey(68, "D");
    this._E = new PCGameKey(69, "E");
    this._F = new PCGameKey(70, "F");
    this._G = new PCGameKey(71, "G");
    this._H = new PCGameKey(72, "H");
    this._I = new PCGameKey(73, "I");
    this._J = new PCGameKey(74, "J");
    this._K = new PCGameKey(75, "K");
    this._L = new PCGameKey(76, "L");
    this._M = new PCGameKey(77, "M");
    this._N = new PCGameKey(78, "N");
    this._O = new PCGameKey(79, "O");
    this._P = new PCGameKey(80, "P");
    this._Q = new PCGameKey(81, "Q");
    this._R = new PCGameKey(82, "R");
    this._S = new PCGameKey(83, "S");
    this._T = new PCGameKey(84, "T");
    this._U = new PCGameKey(85, "U");
    this._V = new PCGameKey(86, "V");
    this._W = new PCGameKey(87, "W");
    this._X = new PCGameKey(88, "X");
    this._Y = new PCGameKey(89, "Y");
    this._Z = new PCGameKey(90, "Z");
    this.a = new PCGameKey(97, "a");
    this.b = new PCGameKey(98, "b");
    this.c = new PCGameKey(99, "c");
    this.d = new PCGameKey(100, "d");
    this.e = new PCGameKey(101, "e");
    this.f = new PCGameKey(102, "f");
    this.g = new PCGameKey(103, "g");
    this.h = new PCGameKey(104, "h");
    this.i = new PCGameKey(105, "i");
    this.j = new PCGameKey(106, "j");
    this.k = new PCGameKey(107, "k");
    this.l = new PCGameKey(108, "l");
    this.m = new PCGameKey(109, "m");
    this.n = new PCGameKey(110, "n");
    this.o = new PCGameKey(111, "o");
    this.p = new PCGameKey(112, "p");
    this.q = new PCGameKey(113, "q");
    this.r = new PCGameKey(114, "r");
    this.s = new PCGameKey(115, "s");
    this.t = new PCGameKey(116, "t");
    this.u = new PCGameKey(117, "u");
    this.v = new PCGameKey(118, "v");
    this.w = new PCGameKey(119, "w");
    this.x = new PCGameKey(120, PositionStrings.getInstance().X);
    this.y = new PCGameKey(121, PositionStrings.getInstance().Y);
    this.z = new PCGameKey(122, "z");
    this.ZERO = new PCGameKey(48, CommonPhoneStrings.getInstance().ZERO);
    this.ONE = new PCGameKey(49, CommonPhoneStrings.getInstance().ONE);
    this.TWO = new PCGameKey(50, CommonPhoneStrings.getInstance().TWO);
    this.THREE = new PCGameKey(51, CommonPhoneStrings.getInstance().THREE);
    this.FOUR = new PCGameKey(52, CommonPhoneStrings.getInstance().FOUR);
    this.FIVE = new PCGameKey(53, CommonPhoneStrings.getInstance().FIVE);
    this.SIX = new PCGameKey(54, CommonPhoneStrings.getInstance().SIX);
    this.SEVEN = new PCGameKey(55, CommonPhoneStrings.getInstance().SEVEN);
    this.EIGHT = new PCGameKey(56, CommonPhoneStrings.getInstance().EIGHT);
    this.NINE = new PCGameKey(57, CommonPhoneStrings.getInstance().NINE);
    this.DPAD_UP = new PCGameKey(38, CommonPhoneStrings.getInstance().UP);
    this.DPAD_DOWN = new PCGameKey(40, CommonPhoneStrings.getInstance().DOWN);
    this.DPAD_LEFT = new PCGameKey(37, CommonPhoneStrings.getInstance().LEFT);
    this.DPAD_RIGHT = new PCGameKey(39, CommonPhoneStrings.getInstance().RIGHT);
    this.DPAD_UP2 = this.DPAD_UP;
    this.DPAD_DOWN2 = this.DPAD_DOWN;
    this.DPAD_LEFT2 = this.DPAD_LEFT;
    this.DPAD_RIGHT2 = this.DPAD_RIGHT;
    this.COMMA = new PCGameKey(44, "COMMA");
    this.SPACE = new PCGameKey(32, "SPACE");
    this.DEL = new PCGameKey(46, "DEL");
    this.STAR = new PCGameKey(42, CommonPhoneStrings.getInstance().STAR);
    this.QUESTION = new PCGameKey(47, "?");
    this.PERIOD = new PCGameKey(46, CommonSeps.getInstance().PERIOD);
    this.ESCAPE = new PCGameKey(27, "Esc");
    this.BACK_SPACE = new PCGameKey(8, "Backspace");
}

this()
{
    this.jfields_PCKeyFactory();
}
    

    static PCKeyFactory getInstance()
    {
        return PCKeyFactory.SINGLETON;
    }
    

    bool isSubmission(Input input)
    {
        if (input is this.ENTER) {
            return true;
        }
        return false;
    }
    

    bool isDelete(Input input)
    {
        if (input is this.DEL) {
            return true;
        }
        return false;
    }
    

    bool isBackSpace(Input input)
    {
        if (input is this.BACK_SPACE) {
            return true;
        }
        return false;
    }
    

    bool isUp(Input input)
    {
        if (input is this.DPAD_UP || input is this.DPAD_UP2) {
            return true;
        }
        return false;
    }
    

    bool isDown(Input input)
    {
        if (input is this.DPAD_DOWN || input is this.DPAD_DOWN2) {
            return true;
        }
        return false;
    }
    

    bool isLeft(Input input)
    {
        if (input is this.DPAD_LEFT || input is this.DPAD_LEFT2) {
            return true;
        }
        return false;
    }
    

    bool isRight(Input input)
    {
        if (input is this.DPAD_RIGHT || input is this.DPAD_RIGHT2) {
            return true;
        }
        return false;
    }
    

    bool isEnter(Input input)
    {
        if (input is this.ENTER) {
            return true;
        }
        return false;
    }
}

