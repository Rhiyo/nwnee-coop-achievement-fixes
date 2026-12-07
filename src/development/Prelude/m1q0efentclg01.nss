#include "achievement_lib"
void main()
{

    object oPC = GetPCSpeaker();
    // MP fix: award to every player, not just one
    object oAchPC = GetFirstPC();
    while(GetIsObjectValid(oAchPC)){
        PlotAchievement(oAchPC, 0);
        oAchPC = GetNextPC();
    }
    SetLocalInt(GetModule(),"NW_G_M1Q0End",TRUE);

}
