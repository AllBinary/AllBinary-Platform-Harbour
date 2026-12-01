// Generated Code Do Not Modify
// package org.allbinary.logic.java.character
#include "hbclass.ch"

CREATE CLASS CharArrayFactory INHERIT JObject
   VAR f_zeroCharArray
   METHOD initFields_CharArrayFactory()
   METHOD jinit_CharArrayFactory_0()
   METHOD getZeroCharArray_0()
ENDCLASS

CREATE CLASS CharArrayFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION CharArrayFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CharArrayFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CharArrayFactory_jstatics
    ::f_instance := CharArrayFactory():jinit_CharArrayFactory_0()
   RETURN Self

METHOD initFields_CharArrayFactory() CLASS CharArrayFactory
   CharArrayFactory_jcls()
    ::f_zeroCharArray := JR_NewArray( 0, 0 )
   RETURN Self

METHOD jinit_CharArrayFactory_0() CLASS CharArrayFactory
   ::JObject:jinit_JObject_0()
   ::initFields_CharArrayFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS CharArrayFactory_jstatics
        RETURN CharArrayFactory_jcls():f_instance

    
METHOD getZeroCharArray_0() CLASS CharArrayFactory
        RETURN Self:f_zeroCharArray



