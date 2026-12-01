// Generated Code Do Not Modify
// package org.allbinary.logic.communication.http.request
#include "hbclass.ch"

CREATE CLASS AbeHttpRequestInfo INHERIT JObject
   VAR f_NAME
   VAR f_abeHttpRequestInfoData
   VAR f_commonSeps
   VAR f_httpUserAgent
   VAR f_remoteAddress
   VAR f_remoteHost
   VAR f_remoteHostByAddr
   VAR f_remotePort
   VAR f_requestedFilePath
   METHOD initFields_AbeHttpRequestInfo()
   METHOD jinit_AbeHttpRequestInfo_1_HashMap(l_hashMap)
   METHOD jinit_AbeHttpRequestInfo_1_HttpS_f1f6642dc4(l_httpServletRequest)
   METHOD toHashMap_0()
   METHOD toVector_0()
   METHOD toString_0()
   METHOD jinit_AbeHttpRequestInfo_1(a1)
ENDCLASS

CREATE CLASS AbeHttpRequestInfo_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AbeHttpRequestInfo_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbeHttpRequestInfo_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbeHttpRequestInfo_jstatics
   RETURN Self

METHOD initFields_AbeHttpRequestInfo() CLASS AbeHttpRequestInfo
   AbeHttpRequestInfo_jcls()
    ::f_NAME := e"AbeHttpRequestInfo"
    ::f_abeHttpRequestInfoData := AbeHttpRequestInfoData_jcls():getInstance_0()
    ::f_commonSeps := CommonSeps_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_AbeHttpRequestInfo_1_HashMap(l_hashMap) CLASS AbeHttpRequestInfo
   LOCAL l_stringUtil
   ::JObject:jinit_JObject_0()
   ::initFields_AbeHttpRequestInfo()
        l_stringUtil := StringUtil_jcls():getInstance_0()
        Self:f_httpUserAgent := l_stringUtil:getNonNull_1( l_hashMap:get_1( Self:f_abeHttpRequestInfoData:f_HTTP_USER_AGENT ) )
        Self:f_remoteAddress := l_stringUtil:getNonNull_1( l_hashMap:get_1( Self:f_abeHttpRequestInfoData:f_REMOTE_ADDRESS ) )
        Self:f_remoteHost := l_stringUtil:getNonNull_1( l_hashMap:get_1( Self:f_abeHttpRequestInfoData:f_REMOTE_HOST ) )
        Self:f_remoteHostByAddr := l_stringUtil:getNonNull_1( l_hashMap:get_1( Self:f_abeHttpRequestInfoData:f_REMOTE_HOST_BY_ADDRESS ) )
        Self:f_remotePort := l_stringUtil:getNonNull_1( l_hashMap:get_1( Self:f_abeHttpRequestInfoData:f_REMOTE_PORT ) )
        Self:f_requestedFilePath := l_stringUtil:getNonNull_1( l_hashMap:get_1( Self:f_abeHttpRequestInfoData:f_REQUEST_FILE_PATH ) )
   RETURN Self

    
METHOD jinit_AbeHttpRequestInfo_1_HttpS_f1f6642dc4(l_httpServletRequest) CLASS AbeHttpRequestInfo
   LOCAL l_stringUtil, l_enumuration, l_key, l_value
   ::JObject:jinit_JObject_0()
   ::initFields_AbeHttpRequestInfo()
        l_stringUtil := StringUtil_jcls():getInstance_0()
        Self:f_httpUserAgent := l_stringUtil:f_EMPTY_STRING
        l_enumuration := l_httpServletRequest:getHeaderNames_0()
        DO WHILE l_enumuration:hasMoreElements_0()
            l_key := l_enumuration:nextElement_0()
            l_value := l_httpServletRequest:getHeader_1( l_key )
            IF ( l_key:indexOf_1( e"user" ) >= 0 )
                Self:f_httpUserAgent := ( ( ( e"key: " + l_key ) + e" value: " ) + l_value )
            ENDIF
        ENDDO
        Self:f_remoteHostByAddr := l_stringUtil:f_EMPTY_STRING
        Self:f_remoteAddress := l_httpServletRequest:getRemoteAddr_0()
        Self:f_remoteHost := l_httpServletRequest:getRemoteHost_0()
        Self:f_requestedFilePath := l_httpServletRequest:getServletPath_0()
        Self:f_remotePort := Integer_jcls():toString_1( l_httpServletRequest:getRemotePort_0() )
   RETURN Self

    
METHOD toHashMap_0() CLASS AbeHttpRequestInfo
   LOCAL l_hashMap
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_hashMap:put_2( ::f_abeHttpRequestInfoData:f_HTTP_USER_AGENT, Self:f_httpUserAgent )
        l_hashMap:put_2( ::f_abeHttpRequestInfoData:f_REMOTE_ADDRESS, Self:f_remoteAddress )
        l_hashMap:put_2( ::f_abeHttpRequestInfoData:f_REMOTE_HOST, Self:f_remoteHost )
        l_hashMap:put_2( ::f_abeHttpRequestInfoData:f_REMOTE_HOST_BY_ADDRESS, Self:f_remoteHostByAddr )
        l_hashMap:put_2( ::f_abeHttpRequestInfoData:f_REMOTE_PORT, Self:f_remotePort )
        l_hashMap:put_2( ::f_abeHttpRequestInfoData:f_REQUEST_FILE_PATH, Self:f_requestedFilePath )
        RETURN l_hashMap

    
METHOD toVector_0() CLASS AbeHttpRequestInfo
   LOCAL l_vector
        l_vector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_vector:add_1( Self:f_httpUserAgent )
        l_vector:add_1( Self:f_remoteAddress )
        l_vector:add_1( Self:f_remoteHost )
        l_vector:add_1( Self:f_remoteHostByAddr )
        l_vector:add_1( Self:f_remotePort )
        l_vector:add_1( Self:f_requestedFilePath )
        RETURN l_vector

    
METHOD toString_0() CLASS AbeHttpRequestInfo
        RETURN StringMaker():jinit_StringMaker_0():append_1( Self:f_NAME ):append_1( Self:f_commonSeps:f_COLON_SEP ):append_1( ::f_abeHttpRequestInfoData:f_HTTP_USER_AGENT ):append_1( Self:f_commonSeps:f_COLON_SEP ):append_1( Self:f_httpUserAgent ):append_1( Self:f_commonSeps:f_SPACE ):append_1( ::f_abeHttpRequestInfoData:f_REMOTE_ADDRESS ):append_1( Self:f_commonSeps:f_COLON_SEP ):append_1( Self:f_remoteAddress ):append_1( Self:f_commonSeps:f_SPACE ):append_1( ::f_abeHttpRequestInfoData:f_REMOTE_HOST ):append_1( Self:f_commonSeps:f_COLON_SEP ):append_1( Self:f_remoteHost ):append_1( Self:f_commonSeps:f_SPACE ):append_1( ::f_abeHttpRequestInfoData:f_REMOTE_HOST_BY_ADDRESS ):append_1( Self:f_commonSeps:f_COLON_SEP ):append_1( Self:f_remoteHostByAddr ):append_1( Self:f_commonSeps:f_SPACE ):append_1( ::f_abeHttpRequestInfoData:f_REMOTE_PORT ):append_1( Self:f_commonSeps:f_COLON_SEP ):append_1( Self:f_remotePort ):append_1( Self:f_commonSeps:f_SPACE ):append_1( ::f_abeHttpRequestInfoData:f_REQUEST_FILE_PATH ):append_1( Self:f_commonSeps:f_COLON_SEP ):append_1( Self:f_requestedFilePath ):toString_0()


METHOD jinit_AbeHttpRequestInfo_1(a1) CLASS AbeHttpRequestInfo
    IF JR_IsA(a1, "HashMap")
        RETURN ::jinit_AbeHttpRequestInfo_1_HashMap(a1)
    ENDIF
    IF JR_IsA(a1, "HttpServletRequest")
        RETURN ::jinit_AbeHttpRequestInfo_1_HttpS_f1f6642dc4(a1)
    ENDIF
    RETURN ::jinit_AbeHttpRequestInfo_1_HashMap(a1)


