// Generated Code Do Not Modify
// package org.allbinary.android.input.motion.api1
#include "hbclass.ch"

CREATE CLASS GameInputMotionInfoAPI1 INHERIT GameInputMotionInfo
   METHOD initFields_GameInputMotionInfoAPI1()
   METHOD jinit_GameInputMotionInfoAPI1_0()
ENDCLASS

CREATE CLASS GameInputMotionInfoAPI1_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GameInputMotionInfoAPI1_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameInputMotionInfoAPI1_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameInputMotionInfoAPI1_jstatics
    ::f_instance := GameInputMotionInfoAPI1():jinit_GameInputMotionInfoAPI1_0()
   RETURN Self

METHOD initFields_GameInputMotionInfoAPI1() CLASS GameInputMotionInfoAPI1
   GameInputMotionInfoAPI1_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS GameInputMotionInfoAPI1_jstatics
        RETURN GameInputMotionInfoAPI1_jcls():f_instance

    
METHOD jinit_GameInputMotionInfoAPI1_0() CLASS GameInputMotionInfoAPI1
        ::GameInputMotionInfo:jinit_GameInputMotionInfo_2( 4, 1 )
        ::initFields_GameInputMotionInfoAPI1()
   RETURN Self



