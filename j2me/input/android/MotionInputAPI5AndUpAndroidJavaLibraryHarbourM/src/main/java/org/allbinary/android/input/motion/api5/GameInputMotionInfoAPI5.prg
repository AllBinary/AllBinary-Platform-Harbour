// Generated Code Do Not Modify
// package org.allbinary.android.input.motion.api5
#include "hbclass.ch"

CREATE CLASS GameInputMotionInfoAPI5 INHERIT GameInputMotionInfo
   METHOD initFields_GameInputMotionInfoAPI5()
   METHOD jinit_GameInputMotionInfoAPI5_0()
ENDCLASS

CREATE CLASS GameInputMotionInfoAPI5_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GameInputMotionInfoAPI5_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameInputMotionInfoAPI5_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameInputMotionInfoAPI5_jstatics
    ::f_instance := GameInputMotionInfoAPI5():jinit_GameInputMotionInfoAPI5_0()
   RETURN Self

METHOD initFields_GameInputMotionInfoAPI5() CLASS GameInputMotionInfoAPI5
   GameInputMotionInfoAPI5_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS GameInputMotionInfoAPI5_jstatics
        RETURN GameInputMotionInfoAPI5_jcls():f_instance

    
METHOD jinit_GameInputMotionInfoAPI5_0() CLASS GameInputMotionInfoAPI5
        ::GameInputMotionInfo:jinit_GameInputMotionInfo_2( Integer_jcls():f_MAX_VALUE, 10 )
        ::initFields_GameInputMotionInfoAPI5()
   RETURN Self



