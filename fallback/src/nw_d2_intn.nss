//::///////////////////////////////////////////////
//:: Check Intelligence Normal
//:: NW_D2_INTN
//:: Copyright (c) 2001 Bioware Corp.
//:://////////////////////////////////////////////
/*
    Check if the character has normal intelligence.

    Co-op Achievement Fixes: unchanged result; also runs
    CoopAch_Check() to award campaign story achievements to every
    player (see coopach_inc).
*/
//:://////////////////////////////////////////////
//:: Created By: Preston Watamaniuk
//:: Created On: Sept 18, 2001
//:://////////////////////////////////////////////

#include "NW_I0_PLOT"
#include "coopach_inc"

int StartingConditional()
{
    CoopAch_Check();
    return CheckIntelligenceNormal();
}
