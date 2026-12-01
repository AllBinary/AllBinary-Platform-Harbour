// Generated Code Do Not Modify
// package org.allbinary.input
#include "hbclass.ch"

CREATE CLASS DirectionalAnalogLocationInputProcessor INHERIT AnalogLocationInputProcessor
   VAR f_logUtil
   VAR f_inputProcessorArray
   VAR f_gameKeyFactory
   VAR f_leftGameKeyEvent
   VAR f_rightGameKeyEvent
   VAR f_upGameKeyEvent
   VAR f_downGameKeyEvent
   VAR f_leftTriggerGameKeyEvent
   VAR f_rightTriggerGameKeyEvent
   MESSAGE initFields_DirectionalAnalogLoca_21a72ca346 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_DirectionalAnalogLocationI_8115e6b2df METHOD jm2(l_inputProcessorArray)
   METHOD process_2(l_allbinaryLayerManager, l_analogLocationInput)
   METHOD getSourceId_0()
ENDCLASS

CREATE CLASS DirectionalAnalogLocationInputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DirectionalAnalogLocationInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DirectionalAnalogLocationInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DirectionalAnalogLocationInputProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS DirectionalAnalogLocationInputProcessor
   DirectionalAnalogLocationInputProcessor_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_gameKeyFactory := GameKeyFactory_jcls():getInstance_0()
    ::f_leftGameKeyEvent := GameKeyEvent_jcls():f_NONE
    ::f_rightGameKeyEvent := GameKeyEvent_jcls():f_NONE
    ::f_upGameKeyEvent := GameKeyEvent_jcls():f_NONE
    ::f_downGameKeyEvent := GameKeyEvent_jcls():f_NONE
    ::f_leftTriggerGameKeyEvent := GameKeyEvent_jcls():f_NONE
    ::f_rightTriggerGameKeyEvent := GameKeyEvent_jcls():f_NONE
   RETURN Self

METHOD jifaces() CLASS DirectionalAnalogLocationInputProcessor
   RETURN " GameKeyEventSourceInterface " + ::AnalogLocationInputProcessor:jifaces()

    
METHOD jm2(l_inputProcessorArray) CLASS DirectionalAnalogLocationInputProcessor
   LOCAL jvcN70167, l_e, l_commonStrings
   ::AnalogLocationInputProcessor:jinit_AnalogLocationInputProcessor_0()
   ::initFields_DirectionalAnalogLoca_21a72ca346()
        Self:f_inputProcessorArray := l_inputProcessorArray
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_leftGameKeyEvent := GameKeyEventFactory_jcls():getInstance_0():getInstanceForInput_2( Self, Self:f_gameKeyFactory:f_LEFT )
            Self:f_rightGameKeyEvent := GameKeyEventFactory_jcls():getInstance_0():getInstanceForInput_2( Self, Self:f_gameKeyFactory:f_RIGHT )
            Self:f_upGameKeyEvent := GameKeyEventFactory_jcls():getInstance_0():getInstanceForInput_2( Self, Self:f_gameKeyFactory:f_UP )
            Self:f_downGameKeyEvent := GameKeyEventFactory_jcls():getInstance_0():getInstanceForInput_2( Self, Self:f_gameKeyFactory:f_DOWN )
            Self:f_leftTriggerGameKeyEvent := GameKeyEventFactory_jcls():getInstance_0():getInstanceForInput_2( Self, Self:f_gameKeyFactory:f_KEY_NUM0 )
            Self:f_rightTriggerGameKeyEvent := GameKeyEventFactory_jcls():getInstance_0():getInstanceForInput_2( Self, Self:f_gameKeyFactory:f_KEY_NUM5 )
        RECOVER USING jvcN70167
            IF ValType( jvcN70167 ) != "C"
                jvcN70167 := JR_Caught( jvcN70167 )
                IF JR_InstanceOf( jvcN70167, "Exception" )
                l_e := jvcN70167
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_CONSTRUCTOR, l_e )
                ELSE
                    Break( jvcN70167 )
                ENDIF
            ENDIF
        END SEQUENCE
   RETURN Self

    
METHOD process_2(l_allbinaryLayerManager, l_analogLocationInput) CLASS DirectionalAnalogLocationInputProcessor
   LOCAL l_customGPoint, l_x, l_y, l_leftTrigger, l_rightTrigger, jvcN70790, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_customGPoint := NIL
            l_customGPoint := l_analogLocationInput:getCustomGPoint_0()
            l_x := l_customGPoint:getX_0()
            l_y := l_customGPoint:getY_0()
            l_leftTrigger := l_analogLocationInput:getLeftTrigger_0()
            l_rightTrigger := l_analogLocationInput:getRightTrigger_0()
            IF ( l_x < 0 )
                Self:f_inputProcessorArray[ Self:f_leftGameKeyEvent:getKey_0() + 1 ]:processAnalog_3( l_allbinaryLayerManager, Self:f_leftGameKeyEvent, l_x )
            ELSEIF ( l_x > 0 )
                Self:f_inputProcessorArray[ Self:f_rightGameKeyEvent:getKey_0() + 1 ]:processAnalog_3( l_allbinaryLayerManager, Self:f_rightGameKeyEvent, l_x )
            ENDIF
            IF ( l_y < 0 )
                Self:f_inputProcessorArray[ Self:f_downGameKeyEvent:getKey_0() + 1 ]:processAnalog_3( l_allbinaryLayerManager, Self:f_downGameKeyEvent, l_y )
            ELSEIF ( l_y > 0 )
                Self:f_inputProcessorArray[ Self:f_upGameKeyEvent:getKey_0() + 1 ]:processAnalog_3( l_allbinaryLayerManager, Self:f_upGameKeyEvent, l_y )
            ENDIF
            IF ( l_leftTrigger > 0 )
                Self:f_inputProcessorArray[ Self:f_leftTriggerGameKeyEvent:getKey_0() + 1 ]:processAnalog_3( l_allbinaryLayerManager, Self:f_leftTriggerGameKeyEvent, l_leftTrigger )
            ENDIF
            IF ( l_rightTrigger > 0 )
                Self:f_inputProcessorArray[ Self:f_rightTriggerGameKeyEvent:getKey_0() + 1 ]:processAnalog_3( l_allbinaryLayerManager, Self:f_rightTriggerGameKeyEvent, l_rightTrigger )
            ENDIF
        RECOVER USING jvcN70790
            IF ValType( jvcN70790 ) != "C"
                jvcN70790 := JR_Caught( jvcN70790 )
                IF JR_InstanceOf( jvcN70790, "Exception" )
                l_e := jvcN70790
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( e"Unable to process analog input", Self, l_commonStrings:f_PROCESS, l_e )
                ELSE
                    Break( jvcN70790 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getSourceId_0() CLASS DirectionalAnalogLocationInputProcessor
        RETURN 0



