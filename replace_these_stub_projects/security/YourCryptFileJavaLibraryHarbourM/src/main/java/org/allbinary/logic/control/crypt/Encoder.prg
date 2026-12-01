// Generated Code Do Not Modify
// package org.allbinary.logic.control.crypt
#include "hbclass.ch"

CREATE CLASS Encoder INHERIT JObject
   METHOD initFields_Encoder()
   METHOD jinit_Encoder_0()
ENDCLASS

CREATE CLASS Encoder_jstatics
   METHOD jclinit()
   METHOD encode_1(l_value)
   METHOD decode_1(l_value)
ENDCLASS

FUNCTION Encoder_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Encoder_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Encoder_jstatics
   RETURN Self

METHOD initFields_Encoder() CLASS Encoder
   Encoder_jcls()
   RETURN Self

    
METHOD jinit_Encoder_0() CLASS Encoder
   ::JObject:jinit_JObject_0()
   ::initFields_Encoder()
   RETURN Self

    
METHOD encode_1(l_value) CLASS Encoder_jstatics
        RETURN NIL

    
METHOD decode_1(l_value) CLASS Encoder_jstatics
        RETURN NIL



