// Generated Code Do Not Modify
// package org.allbinary.content
#include "hbclass.ch"

CREATE CLASS CommandUriAction INHERIT JObject
   VAR f_logUtil
   VAR f_hashtable
   METHOD initFields_CommandUriAction()
   METHOD jinit_CommandUriAction_0()
   METHOD add_2(l_command, l_url)
   METHOD process_1(l_command)
   METHOD getIntent_1(l_command)
ENDCLASS

CREATE CLASS CommandUriAction_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION CommandUriAction_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CommandUriAction_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CommandUriAction_jstatics
    ::f_instance := CommandUriAction():jinit_CommandUriAction_0()
   RETURN Self

METHOD initFields_CommandUriAction() CLASS CommandUriAction
   CommandUriAction_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_hashtable := StdUtil_jcls():getInstance_0():createHashtable_0()
   RETURN Self

METHOD jinit_CommandUriAction_0() CLASS CommandUriAction
   ::JObject:jinit_JObject_0()
   ::initFields_CommandUriAction()
   RETURN Self

    
METHOD getInstance_0() CLASS CommandUriAction_jstatics
        RETURN CommandUriAction_jcls():f_instance

    
METHOD add_2(l_command, l_url) CLASS CommandUriAction
        Self:f_hashtable:put_2( l_command, l_url )
    RETURN NIL

    
METHOD process_1(l_command) CLASS CommandUriAction
   LOCAL l_intent, jvcN71578, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_intent := ::getIntent_1( l_command )
            ResourceUtil_jcls():getInstance_0():getContext_0():startActivity_1( l_intent )
        RECOVER USING jvcN71578
            IF ValType( jvcN71578 ) != "C"
                jvcN71578 := JR_Caught( jvcN71578 )
                IF JR_InstanceOf( jvcN71578, "Exception" )
                l_e := jvcN71578
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_PROCESS, l_e )
                ELSE
                    Break( jvcN71578 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getIntent_1(l_command) CLASS CommandUriAction
   LOCAL l_url, l_uri, l_intent
        l_url := Self:f_hashtable:get_1( l_command )
        l_uri := Uri_jcls():parse_1( l_url )
        l_intent := Intent():jinit_Intent_2( Intent_jcls():f_ACTION_VIEW, l_uri )
        RETURN l_intent



