// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS PCGameKey INHERIT Input
   METHOD initFields_PCGameKey()
   METHOD jinit_PCGameKey_2(l_keyCode, l_name)
   METHOD toString_0()
ENDCLASS

CREATE CLASS PCGameKey_jstatics
   METHOD jclinit()
   METHOD getString_1(l_keyCode)
ENDCLASS

FUNCTION PCGameKey_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PCGameKey_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PCGameKey_jstatics
   RETURN Self

METHOD initFields_PCGameKey() CLASS PCGameKey
   PCGameKey_jcls()
   RETURN Self

    
METHOD jinit_PCGameKey_2(l_keyCode, l_name) CLASS PCGameKey
   LOCAL l_id
        ::Input:jinit_Input_2( l_keyCode, l_name )
        ::initFields_PCGameKey()
        l_id := ::getId_0()
        IF ( l_id >= 0 )
            InputFactory_jcls():getInstance_0():add_2( l_id, Self )
        ENDIF
   RETURN Self

    
METHOD toString_0() CLASS PCGameKey
        RETURN ( e"PCGameKey: " + ::Input:toString_0() )

    
METHOD getString_1(l_keyCode) CLASS PCGameKey_jstatics
   LOCAL l_input
        l_input := InputFactory_jcls():getInstance_0():getInstanceById_1( l_keyCode )
        IF ( l_input != NIL )
            RETURN l_input:getName_0()
        ELSE
            RETURN StringUtil_jcls():getInstance_0():f_EMPTY_STRING
        ENDIF
    RETURN NIL



