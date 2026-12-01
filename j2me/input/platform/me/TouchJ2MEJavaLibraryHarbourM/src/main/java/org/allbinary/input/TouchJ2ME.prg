// Generated Code Do Not Modify
// package org.allbinary.input
#include "hbclass.ch"

CREATE CLASS TouchJ2ME INHERIT JObject
   VAR f_logUtil
   VAR f_DEVICE_ID INIT 0
   VAR f_motionRecognizer
   METHOD initFields_TouchJ2ME()
   METHOD jinit_TouchJ2ME_0()
   METHOD pointerDragged_2(l_x, l_y)
   METHOD pointerPressed_2(l_x, l_y)
   METHOD pointerReleased_2(l_x, l_y)
ENDCLASS

CREATE CLASS TouchJ2ME_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TouchJ2ME_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TouchJ2ME_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TouchJ2ME_jstatics
   RETURN Self

METHOD initFields_TouchJ2ME() CLASS TouchJ2ME
   TouchJ2ME_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_DEVICE_ID := 0
    ::f_motionRecognizer := AllMotionRecognizer():jinit_AllMotionRecognizer_0()
   RETURN Self

    
METHOD jinit_TouchJ2ME_0() CLASS TouchJ2ME
   LOCAL l_motionGesturesHandler
   ::JObject:jinit_JObject_0()
   ::initFields_TouchJ2ME()
        l_motionGesturesHandler := Self:f_motionRecognizer:getMotionGestureRecognizer_0():getMotionGesturesHandler_0()
        l_motionGesturesHandler:addListenerInterface_1( GameMotionGestureListener():jinit_GameMotionGestureListener_1( MotionGestureReceiveInterfaceFactory_jcls():getInstance_0() ) )
   RETURN Self

    
METHOD pointerDragged_2(l_x, l_y) CLASS TouchJ2ME
   LOCAL jvcN68611, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_motionRecognizer:processDraggedMotionEvent_4( l_x, l_y, ::f_DEVICE_ID, 0 )
        RECOVER USING jvcN68611
            IF ValType( jvcN68611 ) != "C"
                jvcN68611 := JR_Caught( jvcN68611 )
                IF JR_InstanceOf( jvcN68611, "Exception" )
                l_e := jvcN68611
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, e"pointerDragged", l_e )
                ELSE
                    Break( jvcN68611 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD pointerPressed_2(l_x, l_y) CLASS TouchJ2ME
   LOCAL jvcN68869, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_motionRecognizer:processStartMotionEvent_4( l_x, l_y, ::f_DEVICE_ID, 0 )
        RECOVER USING jvcN68869
            IF ValType( jvcN68869 ) != "C"
                jvcN68869 := JR_Caught( jvcN68869 )
                IF JR_InstanceOf( jvcN68869, "Exception" )
                l_e := jvcN68869
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, e"pointerPressed", l_e )
                ELSE
                    Break( jvcN68869 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD pointerReleased_2(l_x, l_y) CLASS TouchJ2ME
   LOCAL jvcN69127, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_motionRecognizer:processEndMotionEvent_4( l_x, l_y, ::f_DEVICE_ID, 0 )
        RECOVER USING jvcN69127
            IF ValType( jvcN69127 ) != "C"
                jvcN69127 := JR_Caught( jvcN69127 )
                IF JR_InstanceOf( jvcN69127, "Exception" )
                l_e := jvcN69127
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, e"pointerReleased", l_e )
                ELSE
                    Break( jvcN69127 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



