// Generated Code Do Not Modify
// package org.allbinary.game.ag.layer.pickup.health
#include "hbclass.ch"

CREATE CLASS HealthResources INHERIT JObject
   VAR f_RESOURCE
   METHOD initFields_HealthResources()
   METHOD jinit_HealthResources_0()
ENDCLASS

CREATE CLASS HealthResources_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION HealthResources_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HealthResources_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HealthResources_jstatics
    ::f_SINGLETON := HealthResources():jinit_HealthResources_0()
   RETURN Self

METHOD initFields_HealthResources() CLASS HealthResources
   HealthResources_jcls()
    ::f_RESOURCE := e"health_drop_20_by_20.png"
   RETURN Self

    
METHOD jinit_HealthResources_0() CLASS HealthResources
   ::JObject:jinit_JObject_0()
   ::initFields_HealthResources()
   RETURN Self

    
METHOD getInstance_0() CLASS HealthResources_jstatics
        RETURN HealthResources_jcls():f_SINGLETON



