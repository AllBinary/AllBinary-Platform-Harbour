// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing.client
#include "hbclass.ch"

CREATE CLASS XmlRpcAbeLicenseRetrievalClient INHERIT XmlRpcAbeClient
   VAR f_logUtil
   MESSAGE initFields_XmlRpcAbeLicenseRetrievalClient METHOD jm1()
   MESSAGE jinit_XmlRpcAbeLicenseRetrievalClient_1 METHOD jm2(l_clientInfo)
   METHOD get_2(l_anyType, l_cryptInterface)
ENDCLASS

CREATE CLASS XmlRpcAbeLicenseRetrievalClient_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION XmlRpcAbeLicenseRetrievalClient_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := XmlRpcAbeLicenseRetrievalClient_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS XmlRpcAbeLicenseRetrievalClient_jstatics
   RETURN Self

METHOD jm1() CLASS XmlRpcAbeLicenseRetrievalClient
   XmlRpcAbeLicenseRetrievalClient_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2(l_clientInfo) CLASS XmlRpcAbeLicenseRetrievalClient
        ::XmlRpcAbeClient:jinit_XmlRpcAbeClient_2( l_clientInfo, e"LicServ.getLicense" )
        ::initFields_XmlRpcAbeLicenseRetrievalClient()
   RETURN Self

    
METHOD get_2(l_anyType, l_cryptInterface) CLASS XmlRpcAbeLicenseRetrievalClient
   LOCAL l_server, l_stringBuffer, l_param, l_xmlRpcClient, l_hashtable, l_result, l_resultHashtable, jvrv, jvx := "", l_abeLicenseInterface, jvcN70772, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_server := ::getClientInfo_0():getLicenseServer_1( ::getServer_0() )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( ::f_TRYING )
            l_stringBuffer:appendint_1( ::getServer_0() )
            l_stringBuffer:append_1( ::f_SEP )
            l_stringBuffer:append_1( l_server )
            Self:f_logUtil:putF_3( ( CommonLabels_jcls():getInstance_0():f_START_LABEL + l_stringBuffer:toString_0() ), Self, Self:f_commonStrings:f_GET )
            l_param := BasicArrayListD():jinit_BasicArrayListD_0()
            l_xmlRpcClient := XmlRpcClient():jinit_XmlRpcClient_1( l_server )
            ::setClient_1( l_xmlRpcClient )
            l_xmlRpcClient:setBasicAuthentication_2( StringUtil_jcls():getInstance_0():f_EMPTY_STRING, StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
            l_hashtable := ::getClientInfo_0():toHashtable_0()
            Self:f_logUtil:putF_3( ( JR_Str( ::f_CLIENT_INFO ) + l_hashtable:toString_0() ), Self, Self:f_commonStrings:f_GET )
            l_param:add_1( l_hashtable )
            l_result := l_xmlRpcClient:executeWithCrypt_3( ::getRemoteMethod_0(), l_param, l_cryptInterface )
            Self:f_logUtil:putF_3( ( JR_Str( ::f_RESULT ) + l_result:toString_0() ), Self, Self:f_commonStrings:f_GET )
            l_resultHashtable := l_result
            IF ( ! AbeClientLicense_jcls():hasRequiredKeys_1( l_resultHashtable ) )
                Self:f_logUtil:putF_3( ::f_INVALID, Self, Self:f_commonStrings:f_GET )
                jvrv := ::tryAnother_1( l_anyType )
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            l_abeLicenseInterface := AbeClientLicense():jinit_AbeClientLicense_1( l_resultHashtable )
            Self:f_logUtil:putF_3( ( Self:f_commonStrings:f_END + l_stringBuffer:toString_0() ), Self, Self:f_commonStrings:f_GET )
            XmlRpcAbeClient_jcls():f_isOnline := .T.
            jvrv := l_abeLicenseInterface
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70772
            IF ValType( jvcN70772 ) != "C"
                jvcN70772 := JR_Caught( jvcN70772 )
                IF JR_InstanceOf( jvcN70772, "IOException" )
                l_e := jvcN70772
            Self:f_logUtil:put_4( ::f_EXCEPTION_IN_CLIENT, Self, Self:f_commonStrings:f_GET, l_e )
            Self:f_logUtil:putF_3( ( JR_Str( ::f_TRYING_OTHER_SERVERS ) + ExceptionUtil_jcls():getInstance_0():getStackTrace_1( l_e ) ), Self, Self:f_commonStrings:f_GET )
            IF ( ! l_e:getMessage_0():startsWith_1( ::f_HOST_NOT_RESOLVED ) )
                RETURN ::tryAnother_1( l_anyType )
            ELSE
                XmlRpcAbeClient_jcls():f_isOnline := .F.
                Break( JR_Throwable( Exception():jinit_Exception_1( ::f_HOST_NOT_RESOLVED_MSG ) ) )
            ENDIF
                ELSEIF JR_InstanceOf( jvcN70772, "XmlRpcException" )
                l_e := jvcN70772
            Self:f_logUtil:put_4( ::f_SERVER_REPORTED_ERROR, Self, Self:f_commonStrings:f_GET, l_e )
            RETURN ::tryAnother_1( l_anyType )
                ELSEIF JR_InstanceOf( jvcN70772, "Exception" )
                l_e := jvcN70772
            Self:f_logUtil:put_4( ::f_UNKNOWN_ERROR, Self, Self:f_commonStrings:f_GET, l_e )
            RETURN ::tryAnother_1( l_anyType )
                ELSE
                    Break( jvcN70772 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



