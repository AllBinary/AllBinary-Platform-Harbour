// Generated Code Do Not Modify
// package org.allbinary.game.layer.capital.event
#include "hbclass.ch"

CREATE CLASS CapitalEvent INHERIT AllBinaryEventObject
   VAR f_value INIT 0
   METHOD initFields_CapitalEvent()
   METHOD jinit_CapitalEvent_1(l_anyType)
   METHOD toString_0()
   METHOD getValue_0()
   METHOD setValue_1(l_value)
ENDCLASS

CREATE CLASS CapitalEvent_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CapitalEvent_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CapitalEvent_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CapitalEvent_jstatics
   RETURN Self

METHOD initFields_CapitalEvent() CLASS CapitalEvent
   CapitalEvent_jcls()
   RETURN Self

    
METHOD jinit_CapitalEvent_1(l_anyType) CLASS CapitalEvent
        ::AllBinaryEventObject:jinit_AllBinaryEventObject_1( l_anyType )
        ::initFields_CapitalEvent()
   RETURN Self

    
METHOD toString_0() CLASS CapitalEvent
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"CapitalEvent: Value: \n" )
        l_stringBuffer:appendint_1( ::getValue_0() )
        RETURN l_stringBuffer:toString_0()

    
METHOD getValue_0() CLASS CapitalEvent
        RETURN Self:f_value

    
METHOD setValue_1(l_value) CLASS CapitalEvent
        Self:f_value := l_value
    RETURN NIL



