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
module org_allbinary_ag_game_vector_HealthVectorData;

import jall;

class HealthVectorData : JObjectBase
{
    private static __gshared int[][][] jcell_points;
    static ref int[][][] points() { jclinit(); return jcell_points; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_points = cast(int[][][])[cast(int[][])[cast(int[])[2, 1], cast(int[])[3, 2], cast(int[])[3, 2], cast(int[])[4, 1], cast(int[])[4, 1], cast(int[])[5, 1], cast(int[])[5, 1], cast(int[])[6, 2], cast(int[])[6, 2], cast(int[])[6, 3], cast(int[])[6, 3], cast(int[])[3, 6], cast(int[])[3, 6], cast(int[])[0, 3], cast(int[])[0, 3], cast(int[])[0, 2], cast(int[])[0, 2], cast(int[])[1, 1], cast(int[])[1, 1], cast(int[])[2, 1], cast(int[])[1000, 1000]]];
}
}

