#include "achievement_lib"

void main()
{
    object oPC = GetPCSpeaker();
    object oModule = GetModule();
    string sModule = GetTag(oModule);


    if(sModule == "Prelude"){
        // MP fix: award to every player, not just one
        object oAchPC = GetFirstPC();
        while(GetIsObjectValid(oAchPC)){
            PlotAchievement(oAchPC, 0);
            oAchPC = GetNextPC();
        }
    }
    if(sModule == "ENDMODULE1"){
        // MP fix: award to every player, not just one
        object oAchPC = GetFirstPC();
        while(GetIsObjectValid(oAchPC)){
            PlotAchievement(oAchPC, 1);
            oAchPC = GetNextPC();
        }
    }
    if(sModule == "ENDMODULE2"){
        // MP fix: award to every player, not just one
        object oAchPC = GetFirstPC();
        while(GetIsObjectValid(oAchPC)){
            PlotAchievement(oAchPC, 2);
            oAchPC = GetNextPC();
        }
        BabyAchievement(oPC, "Chap2");
    }

    if(sModule == "Chapter3"){
        // MP fix: award to every player, not just one
        object oAchPC = GetFirstPC();
        while(GetIsObjectValid(oAchPC)){
            PlotAchievement(oAchPC, 3);
            oAchPC = GetNextPC();
        }
    }

    if(sModule == "ENDMODULE3"){
        // MP fix: award to every player, not just one
        object oAchPC = GetFirstPC();
        while(GetIsObjectValid(oAchPC)){
            PlotAchievement(oAchPC, 4);
            oAchPC = GetNextPC();
        }
    }

    if(sModule == "x0_module3" && CheckMephistoFate() != ""){
        // MP fix: award to every player, not just one
        object oAchPC = GetFirstPC();
        while(GetIsObjectValid(oAchPC)){
            PlotAchievement(oAchPC, 6);
            oAchPC = GetNextPC();
        }
    }
}

