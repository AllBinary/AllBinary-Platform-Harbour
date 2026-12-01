// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS J2MEGameKey INHERIT Input
   METHOD initFields_J2MEGameKey()
   METHOD jinit_J2MEGameKey_2(l_key, l_keyName)
   METHOD toString_0()
ENDCLASS

CREATE CLASS J2MEGameKey_jstatics
   METHOD jclinit()
   METHOD getString_1(l_keyCode)
ENDCLASS

FUNCTION J2MEGameKey_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := J2MEGameKey_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS J2MEGameKey_jstatics
   RETURN Self

METHOD initFields_J2MEGameKey() CLASS J2MEGameKey
   J2MEGameKey_jcls()
   RETURN Self

    
METHOD jinit_J2MEGameKey_2(l_key, l_keyName) CLASS J2MEGameKey
   LOCAL l_id, l_inputFactory
        ::Input:jinit_Input_2( l_key, l_keyName )
        ::initFields_J2MEGameKey()
        l_id := ::getId_0()
        IF ( l_id >= 0 )
            l_inputFactory := InputFactory_jcls():getInstance_0()
            l_inputFactory:add_2( l_id, Self )
        ENDIF
   RETURN Self

    
METHOD toString_0() CLASS J2MEGameKey
        RETURN StringMaker():jinit_StringMaker_0():append_1( e"J2MEGameKey: " ):append_1( ::Input:toString_0() ):toString_0()

    
METHOD getString_1(l_keyCode) CLASS J2MEGameKey_jstatics
   LOCAL l_input
        l_input := InputFactory_jcls():getInstance_0():getInstanceById_1( l_keyCode )
        IF ( l_input != NIL )
            RETURN l_input:getName_0()
        ELSE
            RETURN StringUtil_jcls():getInstance_0():f_EMPTY_STRING
        ENDIF
    RETURN NIL



