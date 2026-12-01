// Generated Code Do Not Modify
// package org.allbinary.logic.java.bool
#include "hbclass.ch"

CREATE CLASS BooleanFactory INHERIT JObject
   VAR f_TRUE
   VAR f_FALSE
   VAR f_TRUE_STRING
   VAR f_FALSE_STRING
   VAR f_YES
   VAR f_NO
   METHOD initFields_BooleanFactory()
   METHOD jinit_BooleanFactory_0()
   METHOD toStringb_1(l_bool)
ENDCLASS

CREATE CLASS BooleanFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION BooleanFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BooleanFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BooleanFactory_jstatics
    ::f_instance := BooleanFactory():jinit_BooleanFactory_0()
   RETURN Self

METHOD initFields_BooleanFactory() CLASS BooleanFactory
   BooleanFactory_jcls()
    ::f_TRUE := .T.
    ::f_FALSE := .F.
    ::f_TRUE_STRING := Self:f_TRUE:toString_0()
    ::f_FALSE_STRING := Self:f_FALSE:toString_0()
    ::f_YES := e"yes"
    ::f_NO := e"no"
   RETURN Self

METHOD jinit_BooleanFactory_0() CLASS BooleanFactory
   ::JObject:jinit_JObject_0()
   ::initFields_BooleanFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS BooleanFactory_jstatics
        RETURN BooleanFactory_jcls():f_instance

    
METHOD toStringb_1(l_bool) CLASS BooleanFactory
        IF l_bool
            RETURN Self:f_TRUE_STRING
        ELSE
            RETURN Self:f_FALSE_STRING
        ENDIF
    RETURN NIL



