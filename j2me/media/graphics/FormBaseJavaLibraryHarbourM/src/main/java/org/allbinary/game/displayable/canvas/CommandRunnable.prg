// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS CommandRunnable INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_commandFormInputProcessor
   VAR f_command
   METHOD initFields_CommandRunnable()
   METHOD jifaces()
   METHOD jinit_CommandRunnable_2(l_commandFormInputProcessor, l_command)
   METHOD run_0()
ENDCLASS

CREATE CLASS CommandRunnable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CommandRunnable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CommandRunnable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CommandRunnable_jstatics
   RETURN Self

METHOD initFields_CommandRunnable() CLASS CommandRunnable
   CommandRunnable_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS CommandRunnable
   RETURN " Runnable " + ::JObject:jifaces()

    
METHOD jinit_CommandRunnable_2(l_commandFormInputProcessor, l_command) CLASS CommandRunnable
   ::JObject:jinit_JObject_0()
   ::initFields_CommandRunnable()
        Self:f_commandFormInputProcessor := l_commandFormInputProcessor
        Self:f_command := l_command
   RETURN Self

    
METHOD run_0() CLASS CommandRunnable
   LOCAL l_canvas, l_commandListener, jvcN78269, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START_RUNNABLE, Self, Self:f_commonStrings:f_RUN )
            l_canvas := Self:f_commandFormInputProcessor:getCanvas_0()
            l_commandListener := l_canvas:getCustomCommandListener_0()
            l_commandListener:commandAction_2( Self:f_command, l_canvas )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_END_RUNNABLE, Self, Self:f_commonStrings:f_RUN )
        RECOVER USING jvcN78269
            IF ValType( jvcN78269 ) != "C"
                jvcN78269 := JR_Caught( jvcN78269 )
                IF JR_InstanceOf( jvcN78269, "Exception" )
                l_e := jvcN78269
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_RUN, l_e )
                ELSE
                    Break( jvcN78269 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



