// Generated Code Do Not Modify
// package org.allbinary.game.ag.layer.hud.basic
#include "hbclass.ch"

CREATE CLASS NumberStringHudFactory INHERIT JObject
   VAR f_NULL_NUMBER_STRING_HUD
   METHOD initFields_NumberStringHudFactory()
   METHOD jinit_NumberStringHudFactory_0()
   METHOD createHud_0()
ENDCLASS

CREATE CLASS NumberStringHudFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION NumberStringHudFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NumberStringHudFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NumberStringHudFactory_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0()
   RETURN Self

METHOD initFields_NumberStringHudFactory() CLASS NumberStringHudFactory
   NumberStringHudFactory_jcls()
    ::f_NULL_NUMBER_STRING_HUD := ::createHud_0()
   RETURN Self

METHOD jinit_NumberStringHudFactory_0() CLASS NumberStringHudFactory
   ::JObject:jinit_JObject_0()
   ::initFields_NumberStringHudFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS NumberStringHudFactory_jstatics
        IF ( JR_Eq( NumberStringHudFactory_jcls():f_instance, NullUtil_jcls():getInstance_0() ) )
            NumberStringHudFactory_jcls():f_instance := NumberStringHudFactory():jinit_NumberStringHudFactory_0()
        ENDIF
        RETURN NumberStringHudFactory_jcls():f_instance

    
METHOD createHud_0() CLASS NumberStringHudFactory
   LOCAL jvrv, jvx := "", jvcN69437, l_e, l_logUtil, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := NumberStringHud():jinit_NumberStringHud_6( StringUtil_jcls():getInstance_0():f_EMPTY_STRING, 9, BasicHudFactory_jcls():getInstance_0():f_ABSOLUTE, 1, 0, BasicColorFactory_jcls():getInstance_0():f_NULL_COLOR )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69437
            IF ValType( jvcN69437 ) != "C"
                jvcN69437 := JR_Caught( jvcN69437 )
                IF JR_InstanceOf( jvcN69437, "Exception" )
                l_e := jvcN69437
            l_logUtil := LogUtil_jcls():getInstance_0()
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            l_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_CONSTRUCTOR, l_e )
            Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )
                ELSE
                    Break( jvcN69437 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



