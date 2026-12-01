// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS ActivityFractureControllerUtilFactory INHERIT JObject
   MESSAGE initFields_ActivityFractureContr_775540f84a METHOD jm1()
   MESSAGE jinit_ActivityFractureController_29298804a2 METHOD jm2()
ENDCLASS

CREATE CLASS ActivityFractureControllerUtilFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ActivityFractureControllerUtilFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ActivityFractureControllerUtilFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ActivityFractureControllerUtilFactory_jstatics
   RETURN Self

METHOD jm1() CLASS ActivityFractureControllerUtilFactory
   ActivityFractureControllerUtilFactory_jcls()
   RETURN Self

METHOD jm2() CLASS ActivityFractureControllerUtilFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ActivityFractureContr_775540f84a()
   RETURN Self

    
METHOD getInstance_0() CLASS ActivityFractureControllerUtilFactory_jstatics
   LOCAL l_SDK_VERSION
        l_SDK_VERSION := AndroidInfoFactory_jcls():getInstance_0():getVersion_0()
        IF ( l_SDK_VERSION <= 8 )
            RETURN AndroidAPI1KeyFactory_jcls():getInstance_0()
        ELSEIF ( l_SDK_VERSION <= 11 )
            RETURN AndroidAPI9KeyFactory_jcls():getInstance_0()
        ELSE
            RETURN AndroidAPI12KeyFactory_jcls():getAPI12Instance_0()
        ENDIF
    RETURN NIL



