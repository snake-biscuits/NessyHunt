// ------------------------------------------------------------------- //
// NessyHunt (c) by Jared "bikkie" Ketterer [b!scuit#3659]
//
// NessyHunt is licensed under a
// Creative Commons Attribution-ShareAlike 4.0 International License.
//
// You should have received a copy of the license along with this
// work. If not, see <http://creativecommons.org/licenses/by-sa/4.0/>.
// ------------------------------------------------------------------- //

///////////
// NOTES //
///////////

/* TODOS:
collect charges
 - detect nessy
 - give player visual feedback (sounds, text, nessy disappears)
 - keep track of charge index (compatability with cloak)
generate additional nessies
 - hardcoded locations
nessies found tracker in HUD
*/

// https://developer.valvesoftware.com/wiki/VScript
// https://developer.valvesoftware.com/wiki/VScript_Fundamentals
// https://developer.valvesoftware.com/wiki/List_of_Counter-Strike:_Global_Offensive_Script_Functions

/* Known prop_physics models
models/angel_city/sign_cleaning_wetfloor_01.mdl
models/clutter/copper_dishware_medium_03.mdl
models/containers/barrel.mdl
models/containers/barrel_explosive.mdl
models/containers/box_large_cardboard.mdl
models/containers/box_large_plastic.mdl
models/containers/box_med_cardboard_02.mdl
models/containers/box_med_cardboard_03.mdl
models/containers/box_metal.mdl
models/containers/box_mini_cardboard.mdl
models/containers/box_mini_plastic.mdl
models/containers/box_small_cardboard.mdl
models/containers/can_blue_soda.mdl
models/containers/can_red_soda.mdl
models/containers/crate_blue_plastic.mdl
models/containers/crate_orange_plastic.mdl
models/containers/gas_tank.mdl
models/containers/pelican_case_large.mdl
models/containers/pelican_case_large_drabGreen.mdl
models/containers/styrofoam_box_dirty.mdl
models/containers/styrofoam_box_long_dirty.mdl
models/containers/styrofoam_box_short_dirty.mdl
models/containers/styrofoam_lid_dirty.mdl
models/domestic/bottle_sake_yellow_short_rt.mdl
models/domestic/pizza_box.mdl
models/furniture/kitchen_set03_chair01.mdl
models/furniture/office_laptop.mdl
models/hardware/paint_container_metal.mdl
models/hardware/paint_container_plastic.mdl
models/hardware/paint_spraycan_closed.mdl
models/industrial/hammer_mallet.mdl
models/industrial/traffic_barrel_01.mdl
models/industrial/traffic_barrel_02.mdl
models/industrial/traffic_barrel_03.mdl
models/industrial/tripod_cone_v1_high_on.mdl
models/industrial/tripod_cone_v1_low_on.mdl
models/industrial/tripod_cone_v1_medium_on.mdl
models/rubble/cinderBlock01_broken01.mdl
models/rubble/concrete_chunk_small_01.mdl
models/rubble/concrete_piece_sm2.mdl
models/rubble/concrete_piece_sm4.mdl
*/


//////////////////////
// CLIENT || SERVER //
//////////////////////

// adapted from taskinoz/Super-Hot/[...]/super_hot.nut: startwaiting
entity function getPilotSP() {
    wait 2
    entity pilot = GetPlayerByIndex(0)
    if (IsValid(pilot)) {
        return pilot
    }
    else printt("Failed to get pilot: " + pilot)
    WaitFrame()
}


////////////
// CLIENT //
////////////


void function clientInit() {
    nessy_tactical NessyTactical()
}


class NessyTactical {
    // develop a scripts/weapon mp_prop_transform ?
    constructor() {
        SendToConsole("sv_cheats 1")
        player = GetPlayerByIndex(0)
    }

    // De-spawn the nessy model & award the pilot a tactical charge
    void function getNessy() {
        // verify nessy model can be collected (model hit)
        // mark model as collected
        // confirm collection to player (effects, visual update etc.)
        // store 1 NessyTactical charge
    }

    void function activate() {
        // TODO: activate with tactical
        // if (tactical.bNessyChargeAvailable) { return null }
        player.setModel("models/domestic/nessy_doll.mdl")
        // TODO: disable animations?
        SendToConsole("thirdperson")
    }
}



////////////
// SERVER //
////////////


void function serverInit() {
    // is this called OnMapSpawn?
    Handler handler
    thread handler.listen()
}


// Singleplayer Listen Server.  Handles serverside events
class Handler {
    player = null;

    constructor(map_name) {
        player = getPilotSP()
    }

    void listen() {
      // ...
    }
}
