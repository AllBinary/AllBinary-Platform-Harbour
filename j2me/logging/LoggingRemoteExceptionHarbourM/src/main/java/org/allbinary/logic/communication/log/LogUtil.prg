// Generated Code Do Not Modify
// package org.allbinary.logic.communication.log
#include "hbclass.ch"

CREATE CLASS LogUtil INHERIT JObject
   VAR f_MESSAGE
   VAR f_isFirstException INIT .F.
   VAR f_timeDelayHelper
   VAR f_abeClientInformation
   VAR f_stringBuffer
   METHOD initFields_LogUtil()
   METHOD jinit_LogUtil_0()
   METHOD putL_1(l_log)
   METHOD putF_3(l_specialMessage, l_anyType, l_functionName)
   METHOD putFS_3(l_specialMessage, l_className, l_functionName)
   METHOD put_4(l_specialMessage, l_anyType, l_functionName, l_exception)
ENDCLASS

CREATE CLASS LogUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LogUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LogUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LogUtil_jstatics
    ::f_instance := LogUtil():jinit_LogUtil_0()
   RETURN Self

METHOD initFields_LogUtil() CLASS LogUtil
   LogUtil_jcls()
    ::f_MESSAGE := e"message"
    ::f_isFirstException := .T.
    ::f_timeDelayHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 200000 )
    ::f_stringBuffer := StringMaker():jinit_StringMaker_0()
   RETURN Self

    
METHOD getInstance_0() CLASS LogUtil_jstatics
        RETURN LogUtil_jcls():f_instance

    
METHOD jinit_LogUtil_0() CLASS LogUtil
   ::JObject:jinit_JObject_0()
   ::initFields_LogUtil()
   RETURN Self

    
METHOD putL_1(l_log) CLASS LogUtil
   LOCAL l_specialMessage, l_anyType, l_functionName, l_exception
        IF ( l_log == NIL )
            RETURN NIL
        ENDIF
        l_specialMessage := l_log:getSpecialMessage_0()
        l_anyType := l_log:getObject_0()
        l_functionName := l_log:getFunctionName_0()
        l_exception := l_log:getThrowable_0()
        ::put_4( l_specialMessage, l_anyType, l_functionName, l_exception )
    RETURN NIL

    
METHOD putF_3(l_specialMessage, l_anyType, l_functionName) CLASS LogUtil
    RETURN NIL

    
METHOD putFS_3(l_specialMessage, l_className, l_functionName) CLASS LogUtil
    RETURN NIL

    
METHOD put_4(l_specialMessage, l_anyType, l_functionName, l_exception) CLASS LogUtil
   LOCAL l_className, l_message, l_hashtable, jvcN70956, l_e
        IF ( l_exception != NIL )
            IF ( JR_GetClass( l_exception ):getName_0():compareTo_1( JR_ClassOf( "XmlRpcException" ):getName_0() ) == 0 )
                RETURN NIL
            ENDIF
            IF ( JR_GetClass( l_exception ):getName_0():compareTo_1( JR_ClassOf( "IOException" ):getName_0() ) == 0 )
                RETURN NIL
            ENDIF
            IF ( Self:f_isFirstException .OR. Self:f_timeDelayHelper:isTimeTNT_0() )
                l_className := CommonStrings_jcls():getInstance_0():f_EMPTY
                Self:f_isFirstException := .F.
                IF ( ( l_anyType != NIL ) .AND. ( JR_GetClass( l_anyType ):getName_0() != NIL ) )
                    l_className := String_jcls():newString_1( JR_GetClass( l_anyType ):getName_0() )
                ENDIF
                l_message := LogFormatUtil_jcls():getInstance_0():get_4( l_className, l_functionName, l_specialMessage, l_exception )
                BEGIN SEQUENCE WITH {| e | Break( e ) }
                    System_jcls():f_out:println_1( e"Eeeek" )
                    IF ( Self:f_abeClientInformation == NIL )
                        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )
                    ENDIF
                    l_hashtable := Self:f_abeClientInformation:toHashtable_0()
                    Self:f_stringBuffer:delete_2( 0, Self:f_stringBuffer:length_0() )
                    Self:f_stringBuffer:append_1( l_message )
                    Self:f_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_SPACE )
                    Self:f_stringBuffer:append_1( SpecialMessageUtil_jcls():getInstance_0():get_0() )
                    l_hashtable:put_2( Self:f_MESSAGE, Self:f_stringBuffer:toString_0() )
                    XmlRpcRemoteLogClient():jinit_XmlRpcRemoteLogClient_1( Self:f_abeClientInformation ):get_1( l_hashtable )
                RECOVER USING jvcN70956
                    IF ValType( jvcN70956 ) != "C"
                        jvcN70956 := JR_Caught( jvcN70956 )
                        IF .T.
                        l_e := jvcN70956
                    System_jcls():f_out:println_1( e"Exception" )
                    l_e:printStackTrace_0()
                        ELSE
                            Break( jvcN70956 )
                        ENDIF
                    ENDIF
                END SEQUENCE
            ENDIF
        ENDIF
    RETURN NIL



