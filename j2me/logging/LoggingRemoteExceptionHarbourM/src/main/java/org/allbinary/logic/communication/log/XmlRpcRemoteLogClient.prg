// Generated Code Do Not Modify
// package org.allbinary.logic.communication.log
#include "hbclass.ch"

CREATE CLASS XmlRpcRemoteLogClient INHERIT XmlRpcAbeClient
   VAR f_noCrypt
   METHOD initFields_XmlRpcRemoteLogClient()
   METHOD jinit_XmlRpcRemoteLogClient_1(l_clientInfo)
   METHOD get_1(l_anyType)
ENDCLASS

CREATE CLASS XmlRpcRemoteLogClient_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION XmlRpcRemoteLogClient_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := XmlRpcRemoteLogClient_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS XmlRpcRemoteLogClient_jstatics
   RETURN Self

METHOD initFields_XmlRpcRemoteLogClient() CLASS XmlRpcRemoteLogClient
   XmlRpcRemoteLogClient_jcls()
    ::f_noCrypt := NoCrypt():jinit_NoCrypt_0()
   RETURN Self

    
METHOD jinit_XmlRpcRemoteLogClient_1(l_clientInfo) CLASS XmlRpcRemoteLogClient
        ::XmlRpcAbeClient:jinit_XmlRpcAbeClient_2( l_clientInfo, e"SSLLogServ.logUtil" )
        ::initFields_XmlRpcRemoteLogClient()
   RETURN Self

    
METHOD get_1(l_anyType) CLASS XmlRpcRemoteLogClient
   LOCAL l_param, l_serverUrl, l_index, l_xmlRpcClient, l_hashtable, l_result, jvrv, jvx := "", jvcN70154, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_param := BasicArrayListD():jinit_BasicArrayListD_0()
            l_serverUrl := ::getClientInfo_0():getLicenseServer_1( ::getServer_0() )
            l_index := l_serverUrl:lastIndexOf_1( e"/" )
            l_serverUrl := ( l_serverUrl:substring_2( 0, JR_I32( l_index + 1 ) ) + e"logservssl.php" )
            l_xmlRpcClient := XmlRpcClient():jinit_XmlRpcClient_1( l_serverUrl )
            ::setClient_1( l_xmlRpcClient )
            l_xmlRpcClient:setBasicAuthentication_2( StringUtil_jcls():getInstance_0():f_EMPTY_STRING, StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
            l_hashtable := l_anyType
            l_param:add_1( l_hashtable )
            l_result := l_xmlRpcClient:executeWithCrypt_3( ::getRemoteMethod_0(), l_param, Self:f_noCrypt )
            System_jcls():f_out:println_1( ( ( CommonLabels_jcls():getInstance_0():f_RESULT_ + CommonSeps_jcls():getInstance_0():f_NEW_LINE ) + l_result:toString_0() ) )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70154
            IF ValType( jvcN70154 ) != "C"
                jvcN70154 := JR_Caught( jvcN70154 )
                IF JR_InstanceOf( jvcN70154, "IOException" )
                l_e := jvcN70154
            System_jcls():f_out:println_1( e"IOException Trying Other Servers" )
            IF ( ! l_e:getMessage_0():startsWith_1( ::f_HOST_NOT_RESOLVED ) )
                RETURN ::tryAnother_1( l_anyType )
            ELSE
                Break( JR_Throwable( Exception():jinit_Exception_1( ::f_HOST_NOT_RESOLVED_MSG ) ) )
            ENDIF
                ELSEIF JR_InstanceOf( jvcN70154, "XmlRpcException" )
                l_e := jvcN70154
            RETURN ::tryAnother_1( l_anyType )
                ELSEIF JR_InstanceOf( jvcN70154, "Exception" )
                l_e := jvcN70154
            RETURN ::tryAnother_1( l_anyType )
                ELSE
                    Break( jvcN70154 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



