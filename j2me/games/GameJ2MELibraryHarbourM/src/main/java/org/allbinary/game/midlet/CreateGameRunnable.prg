// Generated Code Do Not Modify
// package org.allbinary.game.midlet
#include "hbclass.ch"

CREATE CLASS CreateGameRunnable INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_demoGameMidlet
   VAR f_hashtable
   VAR f_startGameMidletEvent
   METHOD initFields_CreateGameRunnable()
   METHOD jifaces()
   METHOD jinit_CreateGameRunnable_2(l_demoGameMidlet, l_hashtable)
   METHOD run_0()
ENDCLASS

CREATE CLASS CreateGameRunnable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CreateGameRunnable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CreateGameRunnable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CreateGameRunnable_jstatics
   RETURN Self

METHOD initFields_CreateGameRunnable() CLASS CreateGameRunnable
   CreateGameRunnable_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS CreateGameRunnable
   RETURN " Runnable " + ::JObject:jifaces()

    
METHOD jinit_CreateGameRunnable_2(l_demoGameMidlet, l_hashtable) CLASS CreateGameRunnable
   ::JObject:jinit_JObject_0()
   ::initFields_CreateGameRunnable()
        Self:f_demoGameMidlet := l_demoGameMidlet
        Self:f_hashtable := l_hashtable
        Self:f_startGameMidletEvent := DemoGameMidletEvent():jinit_DemoGameMidletEvent_2( Self, DemoGameMidletStateFactory_jcls():getInstance_0():f_START_GAME )
   RETURN Self

    
METHOD run_0() CLASS CreateGameRunnable
   LOCAL l_progressCanvas, jvcN84072, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START_RUNNABLE, Self, Self:f_commonStrings:f_RUN )
            l_progressCanvas := ProgressCanvasFactory_jcls():getInstance_0()
            Self:f_demoGameMidlet:commandAction_2( MyCommandsFactory_jcls():getInstance_0():f_SET_DISPLAYABLE, l_progressCanvas )
            Self:f_demoGameMidlet:stopGameCanvasRunnableInterface_0()
            Self:f_demoGameMidlet:setGameCanvasRunnableInterface_1( Self:f_demoGameMidlet:createGameCanvasRunnableInterface_0() )
            Self:f_demoGameMidlet:getGameCanvasRunnableInterface_0():setLoadStateHashtable_1( Self:f_hashtable )
            Self:f_demoGameMidlet:startGameCanvasRunnableInterface_0()
            DemoGameMidletEventHandler_jcls():getInstance_0():fireEvent_1( Self:f_startGameMidletEvent )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_END_RUNNABLE, Self, Self:f_commonStrings:f_RUN )
        RECOVER USING jvcN84072
            IF ValType( jvcN84072 ) != "C"
                jvcN84072 := JR_Caught( jvcN84072 )
                IF JR_InstanceOf( jvcN84072, "Exception" )
                l_e := jvcN84072
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_RUN, l_e )
                ELSE
                    Break( jvcN84072 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



