// Generated Code Do Not Modify
// package org.allbinary.android.input.motion
#include "hbclass.ch"

CREATE CLASS GameInputMotionInfo INHERIT JObject
   VAR f_MAX_API INIT 0
   VAR f_MAX_POINTERS INIT 0
   METHOD initFields_GameInputMotionInfo()
   METHOD jinit_GameInputMotionInfo_2(l_maxApi, l_maxPointers)
ENDCLASS

CREATE CLASS GameInputMotionInfo_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameInputMotionInfo_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameInputMotionInfo_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameInputMotionInfo_jstatics
   RETURN Self

METHOD initFields_GameInputMotionInfo() CLASS GameInputMotionInfo
   GameInputMotionInfo_jcls()
   RETURN Self

    
METHOD jinit_GameInputMotionInfo_2(l_maxApi, l_maxPointers) CLASS GameInputMotionInfo
   ::JObject:jinit_JObject_0()
   ::initFields_GameInputMotionInfo()
        Self:f_MAX_API := l_maxApi
        Self:f_MAX_POINTERS := l_maxPointers
   RETURN Self



