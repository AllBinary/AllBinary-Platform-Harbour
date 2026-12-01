// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS Input INHERIT JObject
   VAR f_id INIT 0
   VAR f_name
   METHOD initFields_Input()
   METHOD jinit_Input_2(l_id, l_name)
   METHOD getId_0()
   METHOD setId_1(l_key)
   METHOD getName_0()
   METHOD setName_1(l_keyName)
   METHOD toString_0()
ENDCLASS

CREATE CLASS Input_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Input_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Input_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Input_jstatics
   RETURN Self

METHOD initFields_Input() CLASS Input
   Input_jcls()
    ::f_name := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
   RETURN Self

    
METHOD jinit_Input_2(l_id, l_name) CLASS Input
   ::JObject:jinit_JObject_0()
   ::initFields_Input()
        ::setId_1( l_id )
        ::setName_1( l_name )
   RETURN Self

    
METHOD getId_0() CLASS Input
        RETURN Self:f_id

    
METHOD setId_1(l_key) CLASS Input
        Self:f_id := l_key
    RETURN NIL

    
METHOD getName_0() CLASS Input
        RETURN Self:f_name

    
METHOD setName_1(l_keyName) CLASS Input
        Self:f_name := l_keyName
    RETURN NIL

    
METHOD toString_0() CLASS Input
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"Name: " )
        l_stringBuffer:append_1( ::getName_0() )
        l_stringBuffer:append_1( e" Id: " )
        l_stringBuffer:appendint_1( ::getId_0() )
        RETURN l_stringBuffer:toString_0()



