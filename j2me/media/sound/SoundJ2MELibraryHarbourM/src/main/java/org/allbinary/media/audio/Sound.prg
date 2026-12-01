// Generated Code Do Not Modify
// package org.allbinary.media.audio
#include "hbclass.ch"

CREATE CLASS Sound INHERIT JObject
   VAR f_resource
   VAR f_player
   METHOD initFields_Sound()
   METHOD jifaces()
   METHOD jinit_Sound_1(l_resource)
   METHOD getResource_0()
   METHOD getPlayerP_0()
   METHOD setPlayerP_1(l_player)
   METHOD init_0()
   METHOD getDuration_0()
   METHOD run_0()
ENDCLASS

CREATE CLASS Sound_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Sound_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Sound_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Sound_jstatics
   RETURN Self

METHOD initFields_Sound() CLASS Sound
   Sound_jcls()
    ::f_player := NoPlayer_jcls():f_NO_PLAYER
   RETURN Self

METHOD jifaces() CLASS Sound
   RETURN " SoundInterface Runnable " + ::JObject:jifaces()

    
METHOD jinit_Sound_1(l_resource) CLASS Sound
   ::JObject:jinit_JObject_0()
   ::initFields_Sound()
        Self:f_resource := l_resource
   RETURN Self

    
METHOD getResource_0() CLASS Sound
        RETURN Self:f_resource

    
METHOD getPlayerP_0() CLASS Sound
        RETURN Self:f_player

    
METHOD setPlayerP_1(l_player) CLASS Sound
        Self:f_player := l_player
    RETURN NIL

    
METHOD init_0() CLASS Sound
    RETURN NIL

    
METHOD getDuration_0() CLASS Sound
        RETURN JR_I32( - ( 1 ) )

    
METHOD run_0() CLASS Sound
   LOCAL jvcN70493, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_player:start_0()
        RECOVER USING jvcN70493
            IF ValType( jvcN70493 ) != "C"
                jvcN70493 := JR_Caught( jvcN70493 )
                IF JR_InstanceOf( jvcN70493, "Exception" )
                l_e := jvcN70493
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            PreLogUtil_jcls():put_3( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_RUN )
                ELSE
                    Break( jvcN70493 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



