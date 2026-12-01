// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS J2MEKeyFactory INHERIT JObject
   VAR f_gameKeyFactory
   METHOD initFields_J2MEKeyFactory()
   METHOD jinit_J2MEKeyFactory_0()
   METHOD init_0()
   METHOD isSubmission_1(l_input)
   METHOD isDelete_1(l_input)
   METHOD isBackSpace_1(l_input)
   METHOD isUp_1(l_input)
   METHOD isDown_1(l_input)
   METHOD isLeft_1(l_input)
   METHOD isRight_1(l_input)
   METHOD isEnter_1(l_input)
ENDCLASS

CREATE CLASS J2MEKeyFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION J2MEKeyFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := J2MEKeyFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS J2MEKeyFactory_jstatics
    ::f_instance := J2MEKeyFactory():jinit_J2MEKeyFactory_0()
   RETURN Self

METHOD initFields_J2MEKeyFactory() CLASS J2MEKeyFactory
   J2MEKeyFactory_jcls()
    ::f_gameKeyFactory := GameKeyFactory_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS J2MEKeyFactory_jstatics
        RETURN J2MEKeyFactory_jcls():f_instance

    
METHOD jinit_J2MEKeyFactory_0() CLASS J2MEKeyFactory
   ::JObject:jinit_JObject_0()
   ::initFields_J2MEKeyFactory()
   RETURN Self

    
METHOD init_0() CLASS J2MEKeyFactory
   LOCAL l_gameKeyArray, l_inputFactory, l_index
        l_gameKeyArray := { Self:f_gameKeyFactory:f_DOWN, Self:f_gameKeyFactory:f_FIRE, Self:f_gameKeyFactory:f_GAME_A, Self:f_gameKeyFactory:f_GAME_B, Self:f_gameKeyFactory:f_GAME_C, Self:f_gameKeyFactory:f_GAME_D, Self:f_gameKeyFactory:f_KEY_NUM0, Self:f_gameKeyFactory:f_KEY_NUM1, Self:f_gameKeyFactory:f_KEY_NUM2, Self:f_gameKeyFactory:f_KEY_NUM3, Self:f_gameKeyFactory:f_KEY_NUM4, Self:f_gameKeyFactory:f_KEY_NUM5, Self:f_gameKeyFactory:f_KEY_NUM6, Self:f_gameKeyFactory:f_KEY_NUM7, Self:f_gameKeyFactory:f_KEY_NUM8, Self:f_gameKeyFactory:f_KEY_NUM9, Self:f_gameKeyFactory:f_KEY_POUND, Self:f_gameKeyFactory:f_KEY_STAR, Self:f_gameKeyFactory:f_LEFT, Self:f_gameKeyFactory:f_LEVEL_DOWN, Self:f_gameKeyFactory:f_LEVEL_UP, Self:f_gameKeyFactory:f_NONE, Self:f_gameKeyFactory:f_RIGHT, Self:f_gameKeyFactory:f_UP }
        l_inputFactory := InputFactory_jcls():getInstance_0()
        l_index := Len( l_gameKeyArray )
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            l_inputFactory:add_2( l_gameKeyArray[ l_index + 1 ]:getId_0(), l_gameKeyArray[ l_index + 1 ] )
        ENDDO
    RETURN NIL

    
METHOD isSubmission_1(l_input) CLASS J2MEKeyFactory
        IF ( JR_Eq( l_input, Self:f_gameKeyFactory:f_FIRE ) )
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD isDelete_1(l_input) CLASS J2MEKeyFactory
        IF ( JR_Eq( l_input, Self:f_gameKeyFactory:f_GAME_D ) )
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD isBackSpace_1(l_input) CLASS J2MEKeyFactory
        RETURN .F.

    
METHOD isUp_1(l_input) CLASS J2MEKeyFactory
        IF ( JR_Eq( l_input, Self:f_gameKeyFactory:f_UP ) )
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD isDown_1(l_input) CLASS J2MEKeyFactory
        IF ( JR_Eq( l_input, Self:f_gameKeyFactory:f_DOWN ) )
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD isLeft_1(l_input) CLASS J2MEKeyFactory
        IF ( JR_Eq( l_input, Self:f_gameKeyFactory:f_LEFT ) )
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD isRight_1(l_input) CLASS J2MEKeyFactory
        IF ( JR_Eq( l_input, Self:f_gameKeyFactory:f_RIGHT ) )
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD isEnter_1(l_input) CLASS J2MEKeyFactory
        IF ( JR_Eq( l_input, Self:f_gameKeyFactory:f_FIRE ) )
            RETURN .T.
        ENDIF
        RETURN .F.



