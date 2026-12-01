// Generated Code Do Not Modify
// package org.allbinary.android.input.api3
#include "hbclass.ch"

CREATE CLASS HideVirtualKeyboardRunnable INHERIT JObject
   VAR f_logUtil
   VAR f_activity
   MESSAGE initFields_HideVirtualKeyboardRunnable METHOD jm1()
   METHOD jifaces()
   METHOD jinit_HideVirtualKeyboardRunnable_1(l_activity)
   METHOD run_0()
ENDCLASS

CREATE CLASS HideVirtualKeyboardRunnable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HideVirtualKeyboardRunnable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HideVirtualKeyboardRunnable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HideVirtualKeyboardRunnable_jstatics
   RETURN Self

METHOD jm1() CLASS HideVirtualKeyboardRunnable
   HideVirtualKeyboardRunnable_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS HideVirtualKeyboardRunnable
   RETURN " Runnable " + ::JObject:jifaces()

    
METHOD jinit_HideVirtualKeyboardRunnable_1(l_activity) CLASS HideVirtualKeyboardRunnable
   ::JObject:jinit_JObject_0()
   ::initFields_HideVirtualKeyboardRunnable()
        Self:f_activity := l_activity
   RETURN Self

    
METHOD run_0() CLASS HideVirtualKeyboardRunnable
   LOCAL l_commonStrings, l_inputMethodManager, l_viewCompositeInterface, l_view, jvrv, jvx := "", l_token, jvcN67694, l_e
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_inputMethodManager := Self:f_activity:getSystemService_1( Context_jcls():f_INPUT_METHOD_SERVICE )
            l_viewCompositeInterface := Self:f_activity
            IF ( l_viewCompositeInterface == NIL )
                ForcedLogUtil_jcls():log_2( e"Activity Null", Self )
            ENDIF
            l_view := l_viewCompositeInterface:getView_0()
            IF ( l_view:getWindowToken_0() == NIL )
                Self:f_logUtil:putF_3( e"Unable to hide virtual keyboard as window token is null - This usually happens during loading when the view is not attached to a window", Self, l_commonStrings:f_RUN )
                jvrv := NIL
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            l_token := l_view:getWindowToken_0()
            l_inputMethodManager:hideSoftInputFromWindow_2( l_token, 0 )
        RECOVER USING jvcN67694
            IF ValType( jvcN67694 ) != "C"
                jvcN67694 := JR_Caught( jvcN67694 )
                IF JR_InstanceOf( jvcN67694, "Exception" )
                l_e := jvcN67694
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_RUN, l_e )
                ELSE
                    Break( jvcN67694 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



