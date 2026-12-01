// Generated Code Do Not Modify
// package org.allbinary.logic.communication.xmlrpc
#include "hbclass.ch"

CREATE CLASS XmlRpcAbeClient INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_remoteMethod
   VAR f_clientInfo
   VAR f_client
   VAR f_server INIT 0
   VAR f_start INIT 0
   VAR f_maxServers INIT 0
   VAR f_isDone INIT .F.
   VAR f_START_SERVER
   VAR f_TRYING
   VAR f_SEP
   VAR f_CLIENT_INFO
   VAR f_RESULT
   VAR f_INVALID
   VAR f_EXCEPTION_IN_CLIENT
   VAR f_SERVER_REPORTED_ERROR
   VAR f_UNKNOWN_ERROR
   VAR f_TRYING_OTHER_SERVERS
   VAR f_HOST_NOT_RESOLVED_MSG
   VAR f_HOST_NOT_RESOLVED
   VAR f_myRandomFactory
   METHOD initFields_XmlRpcAbeClient()
   METHOD jinit_XmlRpcAbeClient_2(l_clientInfo, l_remoteMethod)
   METHOD get_1(l_anyType)
   METHOD tryAnother_1(l_anyType)
   METHOD getClientInfo_0()
   METHOD getClient_0()
   METHOD setClient_1(l_client)
   METHOD getServer_0()
   METHOD setServer_1(l_server)
   METHOD getStart_0()
   METHOD setStart_1(l_start)
   METHOD getMaxServers_0()
   METHOD setMaxServers_1(l_maxServers)
   METHOD isIsDone_0()
   METHOD setIsDone_1(l_isDone)
   METHOD getRemoteMethod_0()
ENDCLASS

CREATE CLASS XmlRpcAbeClient_jstatics
   VAR f_isOnline INIT .T.
   METHOD jclinit()
ENDCLASS

FUNCTION XmlRpcAbeClient_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := XmlRpcAbeClient_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS XmlRpcAbeClient_jstatics
   RETURN Self

METHOD initFields_XmlRpcAbeClient() CLASS XmlRpcAbeClient
   XmlRpcAbeClient_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_client := NullXmlRpcHandler_jcls():f_NULL_XML_RPC_HANDLER
    ::f_START_SERVER := e"Start With Server #"
    ::f_TRYING := e"Trying Server #"
    ::f_SEP := CommonLabels_jcls():getInstance_0():f_COLON_SEP
    ::f_CLIENT_INFO := e"Client Info: \n"
    ::f_RESULT := ( CommonLabels_jcls():getInstance_0():f_RESULT_ + CommonSeps_jcls():getInstance_0():f_NEW_LINE )
    ::f_INVALID := e"License data is Invalid Trying Other Servers"
    ::f_EXCEPTION_IN_CLIENT := e"Exception in client"
    ::f_SERVER_REPORTED_ERROR := e"Server reported error"
    ::f_UNKNOWN_ERROR := e"Unknown License Retrieval Failure"
    ::f_TRYING_OTHER_SERVERS := e"IOException Trying Other Servers"
    ::f_HOST_NOT_RESOLVED_MSG := e"Not Trying Again Since Host Unresolved"
    ::f_HOST_NOT_RESOLVED := e"Host is unresolved"
    ::f_myRandomFactory := MyRandomFactory_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_XmlRpcAbeClient_2(l_clientInfo, l_remoteMethod) CLASS XmlRpcAbeClient
   LOCAL l_stringBuffer
   ::JObject:jinit_JObject_0()
   ::initFields_XmlRpcAbeClient()
        Self:f_remoteMethod := l_remoteMethod
        Self:f_clientInfo := l_clientInfo
        IF ( l_clientInfo:getNumberOfLicenseServers_0() > 1 )
            Self:f_maxServers := JR_I32( l_clientInfo:getNumberOfLicenseServers_0() - 2 )
            Self:f_start := JR_I32( Self:f_myRandomFactory:getAbsoluteNextInt_1( Self:f_maxServers ) + 1 )
        ELSEIF ( l_clientInfo:getNumberOfLicenseServers_0() == 1 )
            Self:f_maxServers := 0
            Self:f_start := 0
        ENDIF
        Self:f_isDone := .F.
        Self:f_server := Self:f_start
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_START_SERVER )
        l_stringBuffer:appendint_1( ::getServer_0() )
        l_stringBuffer:append_1( Self:f_SEP )
        l_stringBuffer:append_1( l_clientInfo:getLicenseServer_1( ::getServer_0() ) )
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, Self:f_commonStrings:f_CONSTRUCTOR )
   RETURN Self

    
METHOD get_1(l_anyType) CLASS XmlRpcAbeClient
        ForcedLogUtil_jcls():log_2( Self:f_commonStrings:f_NOT_IMPLEMENTED, Self )
        RETURN NullUtil_jcls():getInstance_0():f_NULL_OBJECT

    
METHOD tryAnother_1(l_anyType) CLASS XmlRpcAbeClient
        IF ( ::getServer_0() < ::getMaxServers_0() )
            ::setServer_1( JR_I32( ::getServer_0() + 1 ) )
        ELSE
            ::setServer_1( 0 )
        ENDIF
        IF ( ( ::getServer_0() != ::getStart_0() ) .AND. ( ! ::isIsDone_0() ) )
            RETURN ::get_1( l_anyType )
        ELSE
            ::setIsDone_1( .T. )
        ENDIF
        Break( JR_Throwable( Exception():jinit_Exception_1( e"Tried All Servers But Still Failed" ) ) )

    
METHOD getClientInfo_0() CLASS XmlRpcAbeClient
        RETURN Self:f_clientInfo

    
METHOD getClient_0() CLASS XmlRpcAbeClient
        RETURN Self:f_client

    
METHOD setClient_1(l_client) CLASS XmlRpcAbeClient
        Self:f_client := l_client
    RETURN NIL

    
METHOD getServer_0() CLASS XmlRpcAbeClient
        RETURN Self:f_server

    
METHOD setServer_1(l_server) CLASS XmlRpcAbeClient
        Self:f_server := l_server
    RETURN NIL

    
METHOD getStart_0() CLASS XmlRpcAbeClient
        RETURN Self:f_start

    
METHOD setStart_1(l_start) CLASS XmlRpcAbeClient
        Self:f_start := l_start
    RETURN NIL

    
METHOD getMaxServers_0() CLASS XmlRpcAbeClient
        RETURN Self:f_maxServers

    
METHOD setMaxServers_1(l_maxServers) CLASS XmlRpcAbeClient
        Self:f_maxServers := l_maxServers
    RETURN NIL

    
METHOD isIsDone_0() CLASS XmlRpcAbeClient
        RETURN Self:f_isDone

    
METHOD setIsDone_1(l_isDone) CLASS XmlRpcAbeClient
        Self:f_isDone := l_isDone
    RETURN NIL

    
METHOD getRemoteMethod_0() CLASS XmlRpcAbeClient
        RETURN Self:f_remoteMethod



