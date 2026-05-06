globals
trigger gg_trg_Untitled_Trigger_001=null
unit gg_unit_Hpal_0001=null
unit gg_unit_hsor_0003=null
endglobals
function InitGlobals takes nothing returns nothing
endfunction
function CreateUnitsForPlayer0 takes nothing returns nothing
local player p=Player(0)
local unit u
local integer unitID
local trigger t
local real life
set u=CreateUnit(p,0x48626C6D,-382.6,166.2,228.600)
set gg_unit_Hpal_0001=CreateUnit(p,0x4870616C,88.1,55.6,71.930)
set gg_unit_hsor_0003=CreateUnit(p,0x68736F72,89.5,-169.8,333.193)
set u=CreateUnit(p,0x68736F72,15.9,-195.5,152.638)
set u=CreateUnit(p,0x68736F72,-74.1,-246.9,104.681)
set u=CreateUnit(p,0x68736F72,-161.4,-327.0,248.529)
set u=CreateUnit(p,0x68736F72,-128.5,-379.1,291.388)
set u=CreateUnit(p,0x68726966,280.8,-220.6,141.288)
set u=CreateUnit(p,0x68726966,285.3,-289.0,32.993)
set u=CreateUnit(p,0x486D6B67,426.7,424.8,184.433)
set u=CreateUnit(p,0x68303030,171.9,-49.1,297.508)
set u=CreateUnit(p,0x68303030,162.1,-191.9,173.062)
set u=CreateUnit(p,0x68303030,421.2,-211.9,278.336)
set u=CreateUnit(p,0x68303030,238.7,-83.9,85.015)
set u=CreateUnit(p,0x68303030,-181.8,-159.7,216.196)
set u=CreateUnit(p,0x68303030,-160.3,-432.3,73.138)
set u=CreateUnit(p,0x68303030,65.4,-429.5,156.780)
set u=CreateUnit(p,0x68303030,48.7,-107.2,26.467)
set u=CreateUnit(p,0x68303030,-340.2,-32.3,276.677)
set u=CreateUnit(p,0x68303030,-511.4,-293.7,282.962)
set u=CreateUnit(p,0x68303030,-370.8,-476.3,212.163)
set u=CreateUnit(p,0x68303030,-680.2,-200.3,74.479)
set u=CreateUnit(p,0x68303030,-561.3,-522.6,51.110)
set u=null
endfunction
function CreatePlayerBuildings takes nothing returns nothing
endfunction
function CreatePlayerUnits takes nothing returns nothing
call CreateUnitsForPlayer0()
endfunction
function CreateAllUnits takes nothing returns nothing
call CreatePlayerBuildings()
call CreatePlayerUnits()
endfunction
function Trig_Untitled_Trigger_001_Actions takes nothing returns nothing
call KillUnit(gg_unit_hsor_0003)
call KillUnit(gg_unit_Hpal_0001)
endfunction
function InitTrig_Untitled_Trigger_001 takes nothing returns nothing
set gg_trg_Untitled_Trigger_001=CreateTrigger()
call TriggerAddAction(gg_trg_Untitled_Trigger_001,function Trig_Untitled_Trigger_001_Actions)
endfunction
function InitCustomTriggers takes nothing returns nothing
call InitTrig_Untitled_Trigger_001()
endfunction
function RunInitializationTriggers takes nothing returns nothing
call ConditionalTriggerExecute(gg_trg_Untitled_Trigger_001)
endfunction
function InitCustomPlayerSlots takes nothing returns nothing
call SetPlayerStartLocation(Player(0),0)
call SetPlayerColor(Player(0),ConvertPlayerColor(0))
call SetPlayerRacePreference(Player(0),RACE_PREF_HUMAN)
call SetPlayerRaceSelectable(Player(0),true)
call SetPlayerController(Player(0),MAP_CONTROL_USER)
endfunction
function InitCustomTeams takes nothing returns nothing
call SetPlayerTeam(Player(0),0)
endfunction
function main takes nothing returns nothing
call SetCameraBounds(-3328.0+GetCameraMargin(CAMERA_MARGIN_LEFT),-3584.0+GetCameraMargin(CAMERA_MARGIN_BOTTOM),3328.0-GetCameraMargin(CAMERA_MARGIN_RIGHT),3072.0-GetCameraMargin(CAMERA_MARGIN_TOP),-3328.0+GetCameraMargin(CAMERA_MARGIN_LEFT),3072.0-GetCameraMargin(CAMERA_MARGIN_TOP),3328.0-GetCameraMargin(CAMERA_MARGIN_RIGHT),-3584.0+GetCameraMargin(CAMERA_MARGIN_BOTTOM))
call SetDayNightModels("Environment\\DNC\\DNCLordaeron\\DNCLordaeronTerrain\\DNCLordaeronTerrain.mdl","Environment\\DNC\\DNCLordaeron\\DNCLordaeronUnit\\DNCLordaeronUnit.mdl")
call NewSoundEnvironment("Default")
call SetAmbientDaySound("LordaeronSummerDay")
call SetAmbientNightSound("LordaeronSummerNight")
call SetMapMusic("Music",true,0)
call CreateAllUnits()
call InitBlizzard()
call InitGlobals()
call InitCustomTriggers()
call RunInitializationTriggers()
endfunction
function config takes nothing returns nothing
call SetMapName("TRIGSTR_008")
call SetMapDescription("")
call SetPlayers(1)
call SetTeams(1)
call SetGamePlacement(MAP_PLACEMENT_USE_MAP_SETTINGS)
call DefineStartLocation(0,-384.0,128.0)
call InitCustomPlayerSlots()
call SetPlayerSlotAvailable(Player(0),MAP_CONTROL_USER)
call InitGenericPlayerSlots()
endfunction