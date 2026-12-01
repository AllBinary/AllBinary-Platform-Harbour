// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS BaseTouchInput INHERIT JObject
   VAR f_commonStrings
   VAR f_basicArrayListUtil
   METHOD initFields_BaseTouchInput()
   METHOD jinit_BaseTouchInput_0()
   METHOD getList_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS BaseTouchInput_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BaseTouchInput_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BaseTouchInput_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BaseTouchInput_jstatics
   RETURN Self

METHOD initFields_BaseTouchInput() CLASS BaseTouchInput
   BaseTouchInput_jcls()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_basicArrayListUtil := BasicArrayListUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_BaseTouchInput_0() CLASS BaseTouchInput
   ::JObject:jinit_JObject_0()
   ::initFields_BaseTouchInput()
   RETURN Self

    
METHOD getList_0() CLASS BaseTouchInput
        RETURN Self:f_basicArrayListUtil:getImmutableInstance_0()

    
METHOD toString_0() CLASS BaseTouchInput
        RETURN JR_GetClass( Self ):getName_0()



