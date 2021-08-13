// ------------------------------------------------------------------- //
// NessyHunt (c) by Jared "bikkie" Ketterer [b!scuit#3659]
//
// NessyHunt is licensed under a
// Creative Commons Attribution-ShareAlike 4.0 International License.
//
// You should have received a copy of the license along with this
// work. If not, see <http://creativecommons.org/licenses/by-sa/4.0/>.
// ------------------------------------------------------------------- //

////////////
// CLIENT //
////////////

void function clientInit() {
    thread nessy_tactical.init() 
}

/* TODOS:
collect charges
 - detect nessy
 - give player visual feedback (sounds, text, nessy disappears)
 - keep track of charge index (compatability with cloak)
generate additional nessies
 - hardcoded locations
nessies found tracker in HUD
*/

class NessyTactical {
    void function init() {
        // ...
    }

    // De-spawn the nessy model & award the pilot a tactical charge
    void function getNessy() {
        // verify nessy model can be collected (model hit)
        // mark model as collected
        // confirm collection to player (effects, visual update etc.)
        // store 1 NessyTactical charge
    }

    void function activate() {
        // if (!tactical.bNessyChargeAvailable) { return null }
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


// Singleplayer Listen Server.  Handles serverside events
class Handler {
    /* members */
    player = null;

    /* methods */
    constructor(map_name) {
        player = getPilotSP()
        // ...
    }

    void listen() {
      // ...
    }
}
