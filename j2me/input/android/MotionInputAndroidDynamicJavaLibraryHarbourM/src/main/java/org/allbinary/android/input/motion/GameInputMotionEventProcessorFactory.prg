// Generated Code Do Not Modify
// package org.allbinary.android.input.motion
#include "hbclass.ch"

CREATE CLASS GameInputMotionEventProcessorFactory INHERIT JObject
   MESSAGE initFields_GameInputMotionEventP_0e9ed786d5 METHOD jm1()
   MESSAGE jinit_GameInputMotionEventProcessorFactory_0 METHOD jm2()
ENDCLASS

CREATE CLASS GameInputMotionEventProcessorFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GameInputMotionEventProcessorFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameInputMotionEventProcessorFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameInputMotionEventProcessorFactory_jstatics
   RETURN Self

METHOD jm1() CLASS GameInputMotionEventProcessorFactory
   GameInputMotionEventProcessorFactory_jcls()
   RETURN Self

METHOD jm2() CLASS GameInputMotionEventProcessorFactory
   ::JObject:jinit_JObject_0()
   ::initFields_GameInputMotionEventP_0e9ed786d5()
   RETURN Self

    
METHOD getInstance_0() CLASS GameInputMotionEventProcessorFactory_jstatics
   LOCAL l_SDK_VERSION
        l_SDK_VERSION := AndroidInfoFactory_jcls():getInstance_0():getVersion_0()
        IF ( l_SDK_VERSION <= 4 )
            RETURN GameInputMotionEventProcessorAPI1_jcls():getInstance_0()
        ELSE
            RETURN GameInputMotionEventProcessorAPI5_jcls():getInstance_0()
        ENDIF
    RETURN NIL



