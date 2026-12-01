// Generated Code Do Not Modify
// package org.allbinary.game.ag.layer.hud.basic.notification
#include "hbclass.ch"

CREATE CLASS NoGameNotificationHudSingleton INHERIT JObject
   VAR f_logUtil
   VAR f_gameNotificationHud
   MESSAGE initFields_NoGameNotificationHudSingleton METHOD jm1()
   MESSAGE jinit_NoGameNotificationHudSingleton_0 METHOD jm2()
   METHOD getGameNotificationHud_0()
ENDCLASS

CREATE CLASS NoGameNotificationHudSingleton_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION NoGameNotificationHudSingleton_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NoGameNotificationHudSingleton_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NoGameNotificationHudSingleton_jstatics
    ::f_instance := NoGameNotificationHudSingleton():jinit_NoGameNotificationHudSingleton_0()
   RETURN Self

METHOD jm1() CLASS NoGameNotificationHudSingleton
   NoGameNotificationHudSingleton_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_gameNotificationHud := GameNotificationHud_jcls():f_NULL_GAME_NOTIFICATION
   RETURN Self

    
METHOD getInstance_0() CLASS NoGameNotificationHudSingleton_jstatics
        RETURN NoGameNotificationHudSingleton_jcls():f_instance

    
METHOD jm2() CLASS NoGameNotificationHudSingleton
   LOCAL l_basicHudFactory, jvcN69104, l_e, l_commonStrings
   ::JObject:jinit_JObject_0()
   ::initFields_NoGameNotificationHudSingleton()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_basicHudFactory := BasicHudFactory_jcls():getInstance_0()
            Self:f_gameNotificationHud := NoGameGameNotificationHud():jinit_NoGameGameNotificationHud_0()
        RECOVER USING jvcN69104
            IF ValType( jvcN69104 ) != "C"
                jvcN69104 := JR_Caught( jvcN69104 )
                IF JR_InstanceOf( jvcN69104, "Exception" )
                l_e := jvcN69104
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_CONSTRUCTOR, l_e )
                ELSE
                    Break( jvcN69104 )
                ENDIF
            ENDIF
        END SEQUENCE
   RETURN Self

    
METHOD getGameNotificationHud_0() CLASS NoGameNotificationHudSingleton
        RETURN Self:f_gameNotificationHud



