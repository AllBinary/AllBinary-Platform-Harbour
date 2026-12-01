// Generated Code Do Not Modify
// package org.allbinary.game.init
#include "hbclass.ch"

CREATE CLASS DefaultGameInitializationListener INHERIT JObject
   VAR f_logUtil
   VAR f_swtJOGLProcessor
   VAR f_firstTime INIT .F.
   MESSAGE initFields_DefaultGameInitializationListener METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_DefaultGameInitializationListener_0 METHOD jm2()
   METHOD onEvent_1(l_eventObject)
   METHOD onGameInitialized_1(l_gameInitializedEvent)
ENDCLASS

CREATE CLASS DefaultGameInitializationListener_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DefaultGameInitializationListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DefaultGameInitializationListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DefaultGameInitializationListener_jstatics
   RETURN Self

METHOD jm1() CLASS DefaultGameInitializationListener
   DefaultGameInitializationListener_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_swtJOGLProcessor := SWTJOGLProcessor_jcls():getInstance_0()
    ::f_firstTime := .T.
   RETURN Self

METHOD jifaces() CLASS DefaultGameInitializationListener
   RETURN " GameInitializedListenerInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS DefaultGameInitializationListener
   LOCAL l_gameInitializedEventHandler
   ::JObject:jinit_JObject_0()
   ::initFields_DefaultGameInitializationListener()
        l_gameInitializedEventHandler := GameInitializedEventHandler_jcls():getInstance_0()
        l_gameInitializedEventHandler:removeAllListeners_0()
        l_gameInitializedEventHandler:addListenerInterface_1( Self )
   RETURN Self

    
METHOD onEvent_1(l_eventObject) CLASS DefaultGameInitializationListener
        ForcedLogUtil_jcls():log_2( EventStrings_jcls():getInstance_0():f_PERFORMANCE_MESSAGE, Self )
    RETURN NIL

    
METHOD onGameInitialized_1(l_gameInitializedEvent) CLASS DefaultGameInitializationListener
   LOCAL l_ON_GAME_INITIALIZED, l_commonStrings, jvcN77364, l_e
        l_ON_GAME_INITIALIZED := e"onGameInitialized"
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( l_commonStrings:f_START, Self, l_ON_GAME_INITIALIZED )
            DO WHILE ( ! Self:f_swtJOGLProcessor:isHolderCreated_0() )
                Self:f_logUtil:putF_3( l_commonStrings:f_UPDATE, Self, l_ON_GAME_INITIALIZED )
                JThread_jcls():sleep_1( 20 )
            ENDDO
            FeatureResourceInitializationUtil_jcls():getInstance_0():init_1( l_gameInitializedEvent:getLevel_0() )
            IF Self:f_firstTime
                Self:f_firstTime := .F.
            ELSE
                Self:f_swtJOGLProcessor:onSurfaceChanged_0()
            ENDIF
        RECOVER USING jvcN77364
            IF ValType( jvcN77364 ) != "C"
                jvcN77364 := JR_Caught( jvcN77364 )
                IF JR_InstanceOf( jvcN77364, "Exception" )
                l_e := jvcN77364
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_ON_GAME_INITIALIZED, l_e )
                ELSE
                    Break( jvcN77364 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



