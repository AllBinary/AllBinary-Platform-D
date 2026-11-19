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
module org_allbinary_game_ag_vector_MineVectorData;

import jall;

class MineVectorData : JObjectBase
{
    private static __gshared int[][][] jcell_points;
    static ref int[][][] points() { jclinit(); return jcell_points; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_points = cast(int[][][])[cast(int[][])[cast(int[])[10, 5], cast(int[])[2, 6], cast(int[])[1000, 1000], cast(int[])[2, 2], cast(int[])[10, 9], cast(int[])[1000, 1000], cast(int[])[10, 2], cast(int[])[2, 9], cast(int[])[1000, 1000], cast(int[])[2, 5], cast(int[])[10, 6], cast(int[])[1000, 1000], cast(int[])[7, 9], cast(int[])[5, 2], cast(int[])[1000, 1000], cast(int[])[7, 2], cast(int[])[5, 9], cast(int[])[1000, 1000]]];
}
    

    this()
    {
    }
}

