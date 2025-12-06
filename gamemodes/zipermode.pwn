#define SAMP_03
#include <open.mp>

public OnGameModeInit()
{
    print("ZiperMode Gamemode by Ziper");
    return 1;
}

public OnPlayerConnect(playerid)
{
    SendClientMessage(playerid, 0xFFC14FFF, "Welcome to ZiperMode!");
	SendClientMessage(playerid, 0xFFC14FFF, "Buy me a coffee at mariostojcevski.com");
    SetPlayerSkin(playerid, 23);

    new x, y, z;
    x = float(random(4000.0)) - 2000.0;
    y = float(random(4000.0)) - 2000.0;
    z = 10.0;

    SetPlayerPos(playerid, x, y, z);
    return 1;
}

public OnPlayerSpawn(playerid)
{
    SetPlayerHealth(playerid, 1.0);
    SendClientMessage(playerid, 0x4FDCFFFF, "You have spawned! Use /startweapon");
    return 1;
}

public OnPlayerCommandText(playerid, cmdtext[])
{
    if(!strcmp(cmdtext, "/startweapon", true))
    {
        GivePlayerWeapon(playerid, 22, 25);
        SendClientMessage(playerid, 0x00FF00FF, "You received a pistol with 25 bullets!");
        return 1;
    }
    return 0;
}

public OnPlayerDeath(playerid, killerid)
{
    SendClientMessage(playerid, 0xFF0000FF, "You died! Respawning...");
    SetPlayerHealth(playerid, 100.0);
    SpawnPlayer(playerid);
    return 1;
}

public OnPlayerRequestClass(playerid, classid)
{
	SetPlayerPos(playerid, 217.8511, -98.4865, 1005.2578);
	SetPlayerFacingAngle(playerid, 113.8861);
	SetPlayerInterior(playerid, 15);
	SetPlayerCameraPos(playerid, 215.2182, -99.5546, 1006.4);
	SetPlayerCameraLookAt(playerid, 217.8511, -98.4865, 1005.2578);
	ApplyAnimation(playerid, "benchpress", "gym_bp_celebrate", 4.1, true, false, false, false, 0, SYNC_NONE);
	return 1;
}