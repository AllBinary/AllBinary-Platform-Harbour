// Generated Code Do Not Modify
// package org.allbinary.graphics.displayable.screen
#include "hbclass.ch"

CREATE CLASS WebCommandProcessor INHERIT JObject
   VAR f_logUtil
   VAR f_aboutCommandProcessor
   VAR f_WEB_VIEW_ACTIVITY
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
    ::f_WEB_VIEW_ACTIVITY := e"org.allbinary.android.activity.WebViewActivity"
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

METHOD jinit_WebCommandProcessor_0() CLASS WebCommandProcessor
   ::JObject:jinit_JObject_0()
   ::initFields_WebCommandProcessor()
   RETURN Self

    
METHOD getInstance_0() CLASS WebCommandProcessor_jstatics
        RETURN WebCommandProcessor_jcls():f_instance

    
METHOD process_3(l_midletCommandListener, l_command, l_canvas) CLASS WebCommandProcessor
   LOCAL l_context, l_intent, jvcN77001, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_context := Self:f_aboutCommandProcessor:getContext_0()
            l_intent := Intent():jinit_Intent_2( l_context, TsUtil_jcls():getInstance_0():getClassClassLoader_1( Self ):loadClass_1( Self:f_WEB_VIEW_ACTIVITY ) )
            l_intent:putExtra_2( Self:f_aboutCommandProcessor:f_URL, Self:f_list:removeAt_1( 0 ) )
            l_intent:setFlags_1( Intent_jcls():f_FLAG_ACTIVITY_NEW_TASK )
            l_context:startActivity_1( l_intent )
        RECOVER USING jvcN77001
            IF ValType( jvcN77001 ) != "C"
                jvcN77001 := JR_Caught( jvcN77001 )
                IF JR_InstanceOf( jvcN77001, "ClassNotFoundException" )
                l_e := jvcN77001
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, e"process", l_e )
                ELSE
                    Break( jvcN77001 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



