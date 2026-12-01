// Generated Code Do Not Modify
// package org.allbinary.game.midlet
#include "hbclass.ch"

CREATE CLASS DemoRunnable INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_demoGameMidlet
   VAR f_startDemoGameMidletEvent
   METHOD initFields_DemoRunnable()
   METHOD jifaces()
   METHOD jinit_DemoRunnable_1(l_demoGameMidlet)
   METHOD run_0()
ENDCLASS

CREATE CLASS DemoRunnable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DemoRunnable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DemoRunnable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DemoRunnable_jstatics
   RETURN Self

METHOD initFields_DemoRunnable() CLASS DemoRunnable
   DemoRunnable_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS DemoRunnable
   RETURN " Runnable " + ::JObject:jifaces()

    
METHOD jinit_DemoRunnable_1(l_demoGameMidlet) CLASS DemoRunnable
   ::JObject:jinit_JObject_0()
   ::initFields_DemoRunnable()
        Self:f_demoGameMidlet := l_demoGameMidlet
        Self:f_startDemoGameMidletEvent := DemoGameMidletEvent():jinit_DemoGameMidletEvent_2( Self:f_demoGameMidlet, DemoGameMidletStateFactory_jcls():getInstance_0():f_START_DEMO )
   RETURN Self

    
METHOD run_0() CLASS DemoRunnable
   LOCAL jvcN77251, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( CommonLabels_jcls():getInstance_0():f_START_LABEL ):append_1( e"GameCanvasRunnableInterface" ):toString_0(), Self, Self:f_commonStrings:f_RUN )
            Self:f_demoGameMidlet:commandAction_2( MyCommandsFactory_jcls():getInstance_0():f_SET_DISPLAYABLE, ProgressCanvasFactory_jcls():getInstance_0() )
            Self:f_demoGameMidlet:setGameCanvasRunnableInterface_1( Self:f_demoGameMidlet:createDemoGameCanvasRunnableInterface_0() )
            Self:f_demoGameMidlet:demoSetup_0()
            DemoGameMidletEventHandler_jcls():getInstance_0():fireEvent_1( Self:f_startDemoGameMidletEvent )
            Self:f_demoGameMidlet:startGameCanvasRunnableInterface_0()
            Self:f_demoGameMidlet:postDemoSetup_0()
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_END_RUNNABLE, Self, Self:f_commonStrings:f_RUN )
        RECOVER USING jvcN77251
            IF ValType( jvcN77251 ) != "C"
                jvcN77251 := JR_Caught( jvcN77251 )
                IF JR_InstanceOf( jvcN77251, "Exception" )
                l_e := jvcN77251
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_RUN, l_e )
                ELSE
                    Break( jvcN77251 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



