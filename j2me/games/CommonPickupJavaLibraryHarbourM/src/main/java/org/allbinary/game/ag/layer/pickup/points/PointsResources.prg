// Generated Code Do Not Modify
// package org.allbinary.game.ag.layer.pickup.points
#include "hbclass.ch"

CREATE CLASS PointsResources INHERIT JObject
   VAR f_RESOURCE
   VAR f_RESOURCE_2
   VAR f_RESOURCE_3
   VAR f_RESOURCE_4
   METHOD initFields_PointsResources()
   METHOD jinit_PointsResources_0()
ENDCLASS

CREATE CLASS PointsResources_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PointsResources_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PointsResources_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PointsResources_jstatics
    ::f_SINGLETON := PointsResources():jinit_PointsResources_0()
   RETURN Self

METHOD initFields_PointsResources() CLASS PointsResources
   PointsResources_jcls()
    ::f_RESOURCE := e"points_drop_20_by_20.png"
    ::f_RESOURCE_2 := e"points_2_drop_20_by_20.png"
    ::f_RESOURCE_3 := e"points_3_drop_20_by_20.png"
    ::f_RESOURCE_4 := e"points_4_drop_20_by_20.png"
   RETURN Self

    
METHOD jinit_PointsResources_0() CLASS PointsResources
   ::JObject:jinit_JObject_0()
   ::initFields_PointsResources()
   RETURN Self

    
METHOD getInstance_0() CLASS PointsResources_jstatics
        RETURN PointsResources_jcls():f_SINGLETON



