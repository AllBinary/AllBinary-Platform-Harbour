// Generated Code Do Not Modify
// package org.allbinary.media.audio
#include "hbclass.ch"

CREATE CLASS TimeBaseInterface INHERIT JObject
   METHOD jinit_TimeBaseInterface_0()
   METHOD getTimeBase_0()
   METHOD setTimeBase_1(l_timeBase)
ENDCLASS

CREATE CLASS TimeBaseInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TimeBaseInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TimeBaseInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TimeBaseInterface_jstatics
   RETURN Self

METHOD jinit_TimeBaseInterface_0() CLASS TimeBaseInterface
   RETURN Self

    
METHOD getTimeBase_0() CLASS TimeBaseInterface
   Break( JR_AbstractMethod( "getTimeBase" ) )
   RETURN NIL

    
METHOD setTimeBase_1(l_timeBase) CLASS TimeBaseInterface
   Break( JR_AbstractMethod( "setTimeBase" ) )
   RETURN NIL



