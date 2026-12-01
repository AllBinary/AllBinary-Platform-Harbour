// Generated Code Do Not Modify
// package org.allbinary.game.configuration
#include "hbclass.ch"

CREATE CLASS GameOptionsFormFactory INHERIT JObject
   VAR f_logUtil
   METHOD initFields_GameOptionsFormFactory()
   METHOD jinit_GameOptionsFormFactory_0()
   METHOD init_4(l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor)
ENDCLASS

CREATE CLASS GameOptionsFormFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GameOptionsFormFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameOptionsFormFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameOptionsFormFactory_jstatics
    ::f_instance := GameOptionsFormFactory():jinit_GameOptionsFormFactory_0()
   RETURN Self

METHOD initFields_GameOptionsFormFactory() CLASS GameOptionsFormFactory
   GameOptionsFormFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_GameOptionsFormFactory_0() CLASS GameOptionsFormFactory
   ::JObject:jinit_JObject_0()
   ::initFields_GameOptionsFormFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS GameOptionsFormFactory_jstatics
        RETURN GameOptionsFormFactory_jcls():f_instance

    
METHOD init_4(l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor) CLASS GameOptionsFormFactory
   LOCAL jvrv, jvx := "", jvcN75237, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := GameOptionsForm():jinit_GameOptionsForm_4( l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN75237
            IF ValType( jvcN75237 ) != "C"
                jvcN75237 := JR_Caught( jvcN75237 )
                IF JR_InstanceOf( jvcN75237, "Exception" )
                l_e := jvcN75237
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_INIT, l_e )
            RETURN CommandForm_jcls():getNullCommandForm_0()
                ELSE
                    Break( jvcN75237 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



