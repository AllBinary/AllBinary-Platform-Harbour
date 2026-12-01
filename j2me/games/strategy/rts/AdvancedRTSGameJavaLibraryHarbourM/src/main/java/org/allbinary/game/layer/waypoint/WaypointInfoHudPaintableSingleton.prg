// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint
#include "hbclass.ch"

CREATE CLASS WaypointInfoHudPaintableSingleton INHERIT JObject
   MESSAGE initFields_WaypointInfoHudPaintableSingleton METHOD jm1()
   MESSAGE jinit_WaypointInfoHudPaintableSingleton_0 METHOD jm2()
ENDCLASS

CREATE CLASS WaypointInfoHudPaintableSingleton_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION WaypointInfoHudPaintableSingleton_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WaypointInfoHudPaintableSingleton_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WaypointInfoHudPaintableSingleton_jstatics
    ::f_instance := WaypointInfoHudPaintable():jinit_WaypointInfoHudPaintable_0()
   RETURN Self

METHOD jm1() CLASS WaypointInfoHudPaintableSingleton
   WaypointInfoHudPaintableSingleton_jcls()
   RETURN Self

METHOD jm2() CLASS WaypointInfoHudPaintableSingleton
   ::JObject:jinit_JObject_0()
   ::initFields_WaypointInfoHudPaintableSingleton()
   RETURN Self

    
METHOD getInstance_0() CLASS WaypointInfoHudPaintableSingleton_jstatics
        RETURN WaypointInfoHudPaintableSingleton_jcls():f_instance



