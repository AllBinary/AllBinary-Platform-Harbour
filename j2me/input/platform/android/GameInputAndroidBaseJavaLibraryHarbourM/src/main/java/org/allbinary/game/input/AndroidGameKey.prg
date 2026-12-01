// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS AndroidGameKey INHERIT Input
   METHOD initFields_AndroidGameKey()
   METHOD jinit_AndroidGameKey_2(l_keyCode, l_name)
   METHOD toString_0()
ENDCLASS

CREATE CLASS AndroidGameKey_jstatics
   METHOD jclinit()
   METHOD getString_1(l_keyCode)
ENDCLASS

FUNCTION AndroidGameKey_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AndroidGameKey_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AndroidGameKey_jstatics
   RETURN Self

METHOD initFields_AndroidGameKey() CLASS AndroidGameKey
   AndroidGameKey_jcls()
   RETURN Self

    
METHOD jinit_AndroidGameKey_2(l_keyCode, l_name) CLASS AndroidGameKey
   LOCAL l_inputFactory
        ::Input:jinit_Input_2( l_keyCode, l_name )
        ::initFields_AndroidGameKey()
        l_inputFactory := InputFactory_jcls():getInstance_0()
        l_inputFactory:f_inputIntegerArray[ ::getId_0() + 1 ] := Self
   RETURN Self

    
METHOD toString_0() CLASS AndroidGameKey
        RETURN ( e"AndroidGameKey: " + ::Input:toString_0() )

    
METHOD getString_1(l_keyCode) CLASS AndroidGameKey_jstatics
   LOCAL l_input
        l_input := InputFactory_jcls():getInstance_0():getInstanceById_1( l_keyCode )
        IF ( l_input != NIL )
            RETURN l_input:getName_0()
        ELSE
            RETURN StringUtil_jcls():getInstance_0():f_EMPTY_STRING
        ENDIF
    RETURN NIL



