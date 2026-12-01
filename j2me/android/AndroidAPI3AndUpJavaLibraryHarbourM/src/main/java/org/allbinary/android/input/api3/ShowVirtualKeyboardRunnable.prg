// Generated Code Do Not Modify
// package org.allbinary.android.input.api3
#include "hbclass.ch"

CREATE CLASS ShowVirtualKeyboardRunnable INHERIT JObject
   VAR f_logUtil
   VAR f_activity
   MESSAGE initFields_ShowVirtualKeyboardRunnable METHOD jm1()
   METHOD jifaces()
   METHOD jinit_ShowVirtualKeyboardRunnable_1(l_activity)
   METHOD run_0()
ENDCLASS

CREATE CLASS ShowVirtualKeyboardRunnable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ShowVirtualKeyboardRunnable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ShowVirtualKeyboardRunnable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ShowVirtualKeyboardRunnable_jstatics
   RETURN Self

METHOD jm1() CLASS ShowVirtualKeyboardRunnable
   ShowVirtualKeyboardRunnable_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS ShowVirtualKeyboardRunnable
   RETURN " Runnable " + ::JObject:jifaces()

    
METHOD jinit_ShowVirtualKeyboardRunnable_1(l_activity) CLASS ShowVirtualKeyboardRunnable
   ::JObject:jinit_JObject_0()
   ::initFields_ShowVirtualKeyboardRunnable()
        Self:f_activity := l_activity
   RETURN Self

    
METHOD run_0() CLASS ShowVirtualKeyboardRunnable
   LOCAL l_inputMethodManager, l_viewCompositeInterface, l_view, jvcN67628, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_inputMethodManager := Self:f_activity:getSystemService_1( Context_jcls():f_INPUT_METHOD_SERVICE )
            l_viewCompositeInterface := Self:f_activity
            IF ( l_viewCompositeInterface == NIL )
                ForcedLogUtil_jcls():log_2( e"Activity Null", Self )
            ENDIF
            l_view := l_viewCompositeInterface:getView_0()
            l_inputMethodManager:toggleSoftInputFromWindow_3( l_view:getWindowToken_0(), InputMethodManager_jcls():f_SHOW_FORCED, 0 )
        RECOVER USING jvcN67628
            IF ValType( jvcN67628 ) != "C"
                jvcN67628 := JR_Caught( jvcN67628 )
                IF JR_InstanceOf( jvcN67628, "Exception" )
                l_e := jvcN67628
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_RUN, l_e )
                ELSE
                    Break( jvcN67628 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



