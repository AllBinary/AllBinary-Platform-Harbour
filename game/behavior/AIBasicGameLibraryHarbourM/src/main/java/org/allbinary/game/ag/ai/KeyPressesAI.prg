// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai
#include "hbclass.ch"

CREATE CLASS KeyPressesAI INHERIT BasicAI
   VAR f_on INIT .F.
   VAR f_keys
   METHOD initFields_KeyPressesAI()
   METHOD jinit_KeyPressesAI_3(l_hashtable, l_ownerLayerInterface, l_gameInput)
   METHOD processAI_1(l_allBinaryLayerManager)
   METHOD toggle_0()
   METHOD disable_0()
   METHOD enable_0()
   METHOD setOn_1(l_on)
   METHOD isOn_0()
ENDCLASS

CREATE CLASS KeyPressesAI_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION KeyPressesAI_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := KeyPressesAI_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS KeyPressesAI_jstatics
   RETURN Self

METHOD initFields_KeyPressesAI() CLASS KeyPressesAI
   KeyPressesAI_jcls()
    ::f_on := .T.
   RETURN Self

    
METHOD jinit_KeyPressesAI_3(l_hashtable, l_ownerLayerInterface, l_gameInput) CLASS KeyPressesAI
   LOCAL l_objectArray, l_size, l_index, jvforN71138
        ::BasicAI:jinit_BasicAI_2( l_ownerLayerInterface, l_gameInput )
        ::initFields_KeyPressesAI()
        Self:f_keys := JR_NewArray( l_hashtable:size_0(), NIL )
        l_objectArray := HashtableUtil_jcls():getInstance_0():getKeysAsArray_1( l_hashtable )
        l_size := Len( l_objectArray )
        l_index := 0
        jvforN71138 := .T.
        DO WHILE IIF( jvforN71138, ( jvforN71138 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            Self:f_keys[ l_index + 1 ] := l_hashtable:get_1( l_objectArray[ l_index + 1 ] )
        ENDDO
   RETURN Self

    
METHOD processAI_1(l_allBinaryLayerManager) CLASS KeyPressesAI
   LOCAL l_index, jvforN71422
        IF Self:f_on
            l_index := 0
            jvforN71422 := .T.
            DO WHILE IIF( jvforN71422, ( jvforN71422 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( Self:f_keys ) ) )
                ::BasicAI:processKeyAI_1( Self:f_keys[ l_index + 1 ]:intValue_0() )
            ENDDO
        ENDIF
    RETURN NIL

    
METHOD toggle_0() CLASS KeyPressesAI
        IF ::isOn_0()
            ::setOn_1( .F. )
        ELSE
            ::setOn_1( .T. )
        ENDIF
    RETURN NIL

    
METHOD disable_0() CLASS KeyPressesAI
        ::setOn_1( .F. )
    RETURN NIL

    
METHOD enable_0() CLASS KeyPressesAI
        ::setOn_1( .T. )
    RETURN NIL

    
METHOD setOn_1(l_on) CLASS KeyPressesAI
        Self:f_on := l_on
    RETURN NIL

    
METHOD isOn_0() CLASS KeyPressesAI
        RETURN Self:f_on



