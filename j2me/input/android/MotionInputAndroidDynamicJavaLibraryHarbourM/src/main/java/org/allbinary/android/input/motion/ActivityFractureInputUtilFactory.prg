// Generated Code Do Not Modify
// package org.allbinary.android.input.motion
#include "hbclass.ch"

CREATE CLASS ActivityFractureInputUtilFactory INHERIT JObject
   MESSAGE initFields_ActivityFractureInputUtilFactory METHOD jm1()
   MESSAGE jinit_ActivityFractureInputUtilFactory_0 METHOD jm2()
ENDCLASS

CREATE CLASS ActivityFractureInputUtilFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ActivityFractureInputUtilFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ActivityFractureInputUtilFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ActivityFractureInputUtilFactory_jstatics
   RETURN Self

METHOD jm1() CLASS ActivityFractureInputUtilFactory
   ActivityFractureInputUtilFactory_jcls()
   RETURN Self

METHOD jm2() CLASS ActivityFractureInputUtilFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ActivityFractureInputUtilFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS ActivityFractureInputUtilFactory_jstatics
   LOCAL l_SDK_VERSION
        l_SDK_VERSION := AndroidInfoFactory_jcls():getInstance_0():getVersion_0()
        IF ( l_SDK_VERSION <= 4 )
            RETURN ActivityFractureUtilAPI1_jcls():getInstance_0()
        ELSEIF ( l_SDK_VERSION <= 15 )
            RETURN ActivityFractureUtilAPI5_jcls():getInstance_0()
        ELSEIF ( l_SDK_VERSION <= 16 )
            RETURN ActivityFractureUtilAPI16_jcls():getInstance_0()
        ELSE
            RETURN ActivityFractureUtilAPI19_jcls():getInstance_0()
        ENDIF
    RETURN NIL



