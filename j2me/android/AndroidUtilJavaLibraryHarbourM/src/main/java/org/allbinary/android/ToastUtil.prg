// Generated Code Do Not Modify
// package org.allbinary.android
#include "hbclass.ch"

CREATE CLASS ToastUtil INHERIT JObject
   VAR f_logUtil
   METHOD initFields_ToastUtil()
   METHOD jinit_ToastUtil_0()
   METHOD makeToast_4(l_view, l_context, l_message, l_time)
ENDCLASS

CREATE CLASS ToastUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ToastUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ToastUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ToastUtil_jstatics
    ::f_instance := ToastUtil():jinit_ToastUtil_0()
   RETURN Self

METHOD initFields_ToastUtil() CLASS ToastUtil
   ToastUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jinit_ToastUtil_0() CLASS ToastUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ToastUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS ToastUtil_jstatics
        RETURN ToastUtil_jcls():f_instance

    
METHOD makeToast_4(l_view, l_context, l_message, l_time) CLASS ToastUtil
        l_view:post_1( ToastUtil_MakeToast():jinit_ToastUtil_MakeToast_3( l_context, l_message, l_time ) )
    RETURN NIL


CREATE CLASS ToastUtil_MakeToast INHERIT JObject
   VAR f_context
   VAR f_string
   VAR f_time INIT 0
   METHOD initFields_ToastUtil_MakeToast()
   METHOD jifaces()
   METHOD jinit_ToastUtil_MakeToast_3(l_context, l_string, l_time)
   METHOD run_0()
ENDCLASS

CREATE CLASS ToastUtil_MakeToast_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ToastUtil_MakeToast_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ToastUtil_MakeToast_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ToastUtil_MakeToast_jstatics
   RETURN Self

METHOD initFields_ToastUtil_MakeToast() CLASS ToastUtil_MakeToast
   ToastUtil_MakeToast_jcls()
   RETURN Self

METHOD jifaces() CLASS ToastUtil_MakeToast
   RETURN " Runnable " + ::JObject:jifaces()

        
METHOD jinit_ToastUtil_MakeToast_3(l_context, l_string, l_time) CLASS ToastUtil_MakeToast
   ::JObject:jinit_JObject_0()
   ::initFields_ToastUtil_MakeToast()
            Self:f_context := l_context
            Self:f_string := l_string
            Self:f_time := l_time
   RETURN Self

        
METHOD run_0() CLASS ToastUtil_MakeToast
   LOCAL l_logUtil, jvcN68025, l_e, l_commonStrings
            l_logUtil := LogUtil_jcls():getInstance_0()
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                Toast_jcls():makeText_3( Self:f_context, Self:f_string, Self:f_time ):show_0()
            RECOVER USING jvcN68025
                IF ValType( jvcN68025 ) != "C"
                    jvcN68025 := JR_Caught( jvcN68025 )
                    IF JR_InstanceOf( jvcN68025, "Exception" )
                    l_e := jvcN68025
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                l_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_RUN, l_e )
                    ELSE
                        Break( jvcN68025 )
                    ENDIF
                ENDIF
            END SEQUENCE
        RETURN NIL



