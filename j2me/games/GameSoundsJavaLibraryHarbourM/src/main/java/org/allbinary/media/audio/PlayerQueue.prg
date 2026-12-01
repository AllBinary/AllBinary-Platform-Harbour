// Generated Code Do Not Modify
// package org.allbinary.media.audio
#include "hbclass.ch"

CREATE CLASS PlayerQueue INHERIT JObject
   VAR f_commonStrings
   VAR f_list
   VAR f_max INIT 0
   METHOD initFields_PlayerQueue()
   METHOD jinit_PlayerQueue_1(l_max)
   METHOD add_1(l_sound)
   METHOD process_0()
   METHOD clear_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS PlayerQueue_jstatics
   VAR f_TOTAL INIT e"Sounds In Queue: "
   METHOD jclinit()
ENDCLASS

FUNCTION PlayerQueue_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PlayerQueue_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PlayerQueue_jstatics
   RETURN Self

METHOD initFields_PlayerQueue() CLASS PlayerQueue
   PlayerQueue_jcls()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD jinit_PlayerQueue_1(l_max) CLASS PlayerQueue
   ::JObject:jinit_JObject_0()
   ::initFields_PlayerQueue()
        Self:f_max := l_max
   RETURN Self

    
METHOD add_1(l_sound) CLASS PlayerQueue
   LOCAL jvcN67772, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( ! Self:f_list:contains_1( l_sound ) )
                Self:f_list:add_1( l_sound )
            ENDIF
        RECOVER USING jvcN67772
            IF ValType( jvcN67772 ) != "C"
                jvcN67772 := JR_Caught( jvcN67772 )
                IF JR_InstanceOf( jvcN67772, "Exception" )
                l_e := jvcN67772
            PreLogUtil_jcls():put_3( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_ADD )
                ELSE
                    Break( jvcN67772 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD process_0() CLASS PlayerQueue
   LOCAL l_sound, l_played, jvrv, jvx := "", jvcN68051, l_e, l_resource
        l_sound := NoSound_jcls():getInstance_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_played := .F.
            IF ( Self:f_list:size_0() > 0 )
                l_sound := Self:f_list:removeAt_1( 0 )
                IF ( l_sound != NIL )
                    l_sound:getPlayerP_0():start_0()
                ENDIF
                DO WHILE ( Self:f_list:size_0() > Self:f_max )
                    Self:f_list:removeAt_1( 0 )
                ENDDO
                l_played := .T.
            ENDIF
            jvrv := l_played
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68051
            IF ValType( jvcN68051 ) != "C"
                jvcN68051 := JR_Caught( jvcN68051 )
                IF JR_InstanceOf( jvcN68051, "Exception" )
                l_e := jvcN68051
            l_resource := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
            IF ( l_sound != NIL )
                l_resource := l_sound:getResource_0()
            ENDIF
            PreLogUtil_jcls():put_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_commonStrings:f_EXCEPTION_LABEL ):append_1( l_resource ):toString_0(), Self, Self:f_commonStrings:f_PROCESS )
            RETURN .F.
                ELSE
                    Break( jvcN68051 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD clear_0() CLASS PlayerQueue
        Self:f_list:clear_0()
    RETURN NIL

    
METHOD toString_0() CLASS PlayerQueue
        RETURN StringMaker():jinit_StringMaker_0():append_1( PlayerQueue_jcls():f_TOTAL ):appendint_1( Self:f_list:size_0() ):toString_0()



