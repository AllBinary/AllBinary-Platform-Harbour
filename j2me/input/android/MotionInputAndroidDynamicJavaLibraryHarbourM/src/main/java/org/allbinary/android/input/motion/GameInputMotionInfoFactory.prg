// Generated Code Do Not Modify
// package org.allbinary.android.input.motion
#include "hbclass.ch"

CREATE CLASS GameInputMotionInfoFactory INHERIT JObject
   MESSAGE initFields_GameInputMotionInfoFactory METHOD jm1()
   METHOD jinit_GameInputMotionInfoFactory_0()
ENDCLASS

CREATE CLASS GameInputMotionInfoFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GameInputMotionInfoFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameInputMotionInfoFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameInputMotionInfoFactory_jstatics
   RETURN Self

METHOD jm1() CLASS GameInputMotionInfoFactory
   GameInputMotionInfoFactory_jcls()
   RETURN Self

METHOD jinit_GameInputMotionInfoFactory_0() CLASS GameInputMotionInfoFactory
   ::JObject:jinit_JObject_0()
   ::initFields_GameInputMotionInfoFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS GameInputMotionInfoFactory_jstatics
   LOCAL l_SDK_VERSION
        l_SDK_VERSION := AndroidInfoFactory_jcls():getInstance_0():getVersion_0()
        IF ( l_SDK_VERSION <= 4 )
            RETURN GameInputMotionInfoAPI1_jcls():getInstance_0()
        ELSE
            RETURN GameInputMotionInfoAPI5_jcls():getInstance_0()
        ENDIF
    RETURN NIL



