// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS CheatGameInputProcessor INHERIT PlayerGameInput
   VAR f_PROCESS_GAME
   VAR f_gameCanvas
   VAR f_gameKeyFactory
   METHOD initFields_CheatGameInputProcessor()
   METHOD jinit_CheatGameInputProcessor_1(l_gameCanvas)
   METHOD update_0()
ENDCLASS

CREATE CLASS CheatGameInputProcessor_jstatics
   VAR f_inputProcessor
   METHOD jclinit()
ENDCLASS

FUNCTION CheatGameInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CheatGameInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CheatGameInputProcessor_jstatics
    ::f_inputProcessor := SpecialGameInputFactory_jcls():f_NO_SPECIAL_GAME_INPUT
   RETURN Self

METHOD initFields_CheatGameInputProcessor() CLASS CheatGameInputProcessor
   CheatGameInputProcessor_jcls()
    ::f_PROCESS_GAME := e"processGame"
    ::f_gameKeyFactory := GameKeyFactory_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_CheatGameInputProcessor_1(l_gameCanvas) CLASS CheatGameInputProcessor
        ::PlayerGameInput:jinit_PlayerGameInput_3( BasicArrayListD():jinit_BasicArrayListD_0(), BasicArrayListD():jinit_BasicArrayListD_0(), JR_I32( - ( 1 ) ) )
        ::initFields_CheatGameInputProcessor()
        Self:f_gameCanvas := l_gameCanvas
   RETURN Self

    
METHOD update_0() CLASS CheatGameInputProcessor
   LOCAL l_gameLayerManager, l_list, l_size, l_index, jvforN83141, l_anyType, l_key, jvcN82989, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_gameLayerManager := Self:f_gameCanvas:getLayerManager_0()
            l_list := ::getGameKeyEventList_0()
            l_size := l_list:size_0()
            l_index := 0
            jvforN83141 := .T.
            DO WHILE IIF( jvforN83141, ( jvforN83141 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_anyType := l_list:f_objectArray[ l_index + 1 ]
                l_key := GameKeyEventUtil_jcls():getKey_1( l_anyType )
                IF ( l_key == Self:f_gameKeyFactory:f_LEVEL_DOWN:getId_0() )
                    CheatGameInputProcessor_jcls():f_inputProcessor:strafeLeft_0()
                    EXIT
                ELSEIF ( l_key == Self:f_gameKeyFactory:f_LEVEL_UP:getId_0() )
                    CheatGameInputProcessor_jcls():f_inputProcessor:strafeRight_0()
                    EXIT
                ENDIF
                IF ( l_key == Self:f_gameKeyFactory:f_LEFT:getId_0() )
                    CheatGameInputProcessor_jcls():f_inputProcessor:left_0()
                    EXIT
                ELSEIF ( l_key == Self:f_gameKeyFactory:f_RIGHT:getId_0() )
                    CheatGameInputProcessor_jcls():f_inputProcessor:right_0()
                    EXIT
                ELSEIF ( l_key == Self:f_gameKeyFactory:f_UP:getId_0() )
                    CheatGameInputProcessor_jcls():f_inputProcessor:up_0()
                    EXIT
                ELSEIF ( l_key == Self:f_gameKeyFactory:f_DOWN:getId_0() )
                    CheatGameInputProcessor_jcls():f_inputProcessor:down_0()
                    EXIT
                ELSEIF ( l_key == Self:f_gameKeyFactory:f_KEY_NUM1:getId_0() )
                    CheatGameInputProcessor_jcls():f_inputProcessor:special1_2( l_gameLayerManager, GameKeyEvent_jcls():f_NONE )
                    EXIT
                ELSEIF ( l_key == Self:f_gameKeyFactory:f_KEY_NUM3:getId_0() )
                    CheatGameInputProcessor_jcls():f_inputProcessor:special2_2( l_gameLayerManager, GameKeyEvent_jcls():f_NONE )
                    EXIT
                ENDIF
            ENDDO
            l_list:clear_0()
        RECOVER USING jvcN82989
            IF ValType( jvcN82989 ) != "C"
                jvcN82989 := JR_Caught( jvcN82989 )
                IF JR_InstanceOf( jvcN82989, "Exception" )
                l_e := jvcN82989
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_UPDATE, l_e )
                ELSE
                    Break( jvcN82989 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



