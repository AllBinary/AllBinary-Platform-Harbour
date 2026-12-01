// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS GameInputProcessorComposite INHERIT PlayerGameInput
   VAR f_name
   VAR f_gameInputProcessorInterface
   VAR f_NAME_LABEL
   MESSAGE initFields_GameInputProcessorComposite METHOD jm1()
   METHOD jinit_GameInputProcessorComposite_2(l_name, l_gameInputProcessorInterface)
   METHOD update_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS GameInputProcessorComposite_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameInputProcessorComposite_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameInputProcessorComposite_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameInputProcessorComposite_jstatics
   RETURN Self

METHOD jm1() CLASS GameInputProcessorComposite
   GameInputProcessorComposite_jcls()
    ::f_NAME_LABEL := e" GameInputProcessorInterface: "
   RETURN Self

    
METHOD jinit_GameInputProcessorComposite_2(l_name, l_gameInputProcessorInterface) CLASS GameInputProcessorComposite
        ::PlayerGameInput:jinit_PlayerGameInput_3( BasicArrayListD():jinit_BasicArrayListD_0(), BasicArrayListD():jinit_BasicArrayListD_0(), JR_I32( - ( 1 ) ) )
        ::initFields_GameInputProcessorComposite()
        Self:f_name := l_name
        Self:f_gameInputProcessorInterface := l_gameInputProcessorInterface
   RETURN Self

    
METHOD update_0() CLASS GameInputProcessorComposite
   LOCAL l_list, jvcN68235, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_list := ::getGameKeyEventList_0()
            Self:f_gameInputProcessorInterface:onInput_1( l_list )
        RECOVER USING jvcN68235
            IF ValType( jvcN68235 ) != "C"
                jvcN68235 := JR_Caught( jvcN68235 )
                IF JR_InstanceOf( jvcN68235, "Exception" )
                l_e := jvcN68235
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_UPDATE, l_e )
                ELSE
                    Break( jvcN68235 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD toString_0() CLASS GameInputProcessorComposite
        RETURN StringMaker():jinit_StringMaker_0():append_1( ::PlayerGameInput:toString_0() ):append_1( Self:f_NAME_LABEL ):append_1( Self:f_name ):toString_0()



