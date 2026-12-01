// Generated Code Do Not Modify
// package org.allbinary.game.ag.layer.hud.basic
#include "hbclass.ch"

CREATE CLASS HudResources INHERIT JObject
   VAR f_RESOURCE_LIFE
   VAR f_RESOURCE_HEALTH
   METHOD initFields_HudResources()
   METHOD jinit_HudResources_0()
ENDCLASS

CREATE CLASS HudResources_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION HudResources_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HudResources_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HudResources_jstatics
    ::f_instance := HudResources():jinit_HudResources_0()
   RETURN Self

METHOD initFields_HudResources() CLASS HudResources
   HudResources_jcls()
    ::f_RESOURCE_LIFE := e"/hud_life_10_by_10.png"
    ::f_RESOURCE_HEALTH := e"/hud_health_10_by_10.png"
   RETURN Self

    
METHOD getInstance_0() CLASS HudResources_jstatics
        RETURN HudResources_jcls():f_instance

    
METHOD jinit_HudResources_0() CLASS HudResources
   ::JObject:jinit_JObject_0()
   ::initFields_HudResources()
   RETURN Self



