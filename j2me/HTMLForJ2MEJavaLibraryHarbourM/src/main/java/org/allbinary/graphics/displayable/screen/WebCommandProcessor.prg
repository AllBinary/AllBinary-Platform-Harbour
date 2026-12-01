// Generated Code Do Not Modify
// package org.allbinary.graphics.displayable.screen
#include "hbclass.ch"

CREATE CLASS WebCommandProcessor INHERIT JObject
   VAR f_logUtil
   VAR f_aboutCommandProcessor
   VAR f_list
   METHOD initFields_WebCommandProcessor()
   METHOD jinit_WebCommandProcessor_0()
   METHOD process_3(l_midletCommandListener, l_command, l_canvas)
ENDCLASS

CREATE CLASS WebCommandProcessor_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION WebCommandProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WebCommandProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WebCommandProcessor_jstatics
    ::f_instance := WebCommandProcessor():jinit_WebCommandProcessor_0()
   RETURN Self

METHOD initFields_WebCommandProcessor() CLASS WebCommandProcessor
   WebCommandProcessor_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_aboutCommandProcessor := AboutCommandProcessor_jcls():getInstance_0()
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

METHOD jinit_WebCommandProcessor_0() CLASS WebCommandProcessor
   ::JObject:jinit_JObject_0()
   ::initFields_WebCommandProcessor()
   RETURN Self

    
METHOD getInstance_0() CLASS WebCommandProcessor_jstatics
        RETURN WebCommandProcessor_jcls():f_instance

    
METHOD process_3(l_midletCommandListener, l_command, l_canvas) CLASS WebCommandProcessor
   LOCAL jvcN76301, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            PlayN_jcls():openURL_1( Self:f_list:removeAt_1( 0 ) )
        RECOVER USING jvcN76301
            IF ValType( jvcN76301 ) != "C"
                jvcN76301 := JR_Caught( jvcN76301 )
                IF JR_InstanceOf( jvcN76301, "Exception" )
                l_e := jvcN76301
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_PROCESS, l_e )
                ELSE
                    Break( jvcN76301 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



