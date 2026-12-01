// Generated Code Do Not Modify
// package org.allbinary.logic.communication.http.request
#include "hbclass.ch"

CREATE CLASS RequestParams INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_map
   VAR f_KEY
   VAR f_VALUE
   METHOD initFields_RequestParams()
   METHOD jinit_RequestParams_0()
   METHOD jinit_RequestParams_1_HttpServletRequest(l_request)
   METHOD jinit_RequestParams_1_PageContext(l_pageContext)
   METHOD setMap_1(l_map)
   METHOD getMap_0()
   METHOD toXmlNode_1(l_document)
   METHOD toHashMap_0()
   METHOD jinit_RequestParams_1(a1)
ENDCLASS

CREATE CLASS RequestParams_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RequestParams_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RequestParams_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RequestParams_jstatics
   RETURN Self

METHOD initFields_RequestParams() CLASS RequestParams
   RequestParams_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_KEY := e"Key: "
    ::f_VALUE := e" Value: "
   RETURN Self

    
METHOD jinit_RequestParams_0() CLASS RequestParams
   ::JObject:jinit_JObject_0()
   ::initFields_RequestParams()
        Self:f_logUtil:putF_3( e"New RequestParams Size: 0", Self, Self:f_commonStrings:f_CONSTRUCTOR )
   RETURN Self

    
METHOD jinit_RequestParams_1_HttpServletRequest(l_request) CLASS RequestParams
   ::JObject:jinit_JObject_0()
   ::initFields_RequestParams()
        Self:f_map := l_request:getParameterMap_0()
        Self:f_logUtil:putF_3( ( e"RequestParams Size: " + JR_Str( ::getMap_0():keySet_0():size_0() ) ), Self, Self:f_commonStrings:f_CONSTRUCTOR )
   RETURN Self

    
METHOD jinit_RequestParams_1_PageContext(l_pageContext) CLASS RequestParams
   ::JObject:jinit_JObject_0()
   ::initFields_RequestParams()
        Self:f_map := l_pageContext:getRequest_0():getParameterMap_0()
        Self:f_logUtil:putF_3( ( e"Request Params Size: " + JR_Str( ::getMap_0():keySet_0():size_0() ) ), Self, Self:f_commonStrings:f_CONSTRUCTOR )
   RETURN Self

    
METHOD setMap_1(l_map) CLASS RequestParams
        Self:f_map := l_map
    RETURN NIL

    
METHOD getMap_0() CLASS RequestParams
        RETURN Self:f_map

    
METHOD toXmlNode_1(l_document) CLASS RequestParams
   LOCAL l_node, l_stringBuffer, l_keys, l_keyArray, l_size, l_i, jvforN70383, l_key, l_values, jvrv, jvx := "", jvcN70106, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_node := l_document:createElement_1( RequestData_jcls():f_REQUEST )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_keys := Self:f_map:keySet_0()
            l_keyArray := l_keys:toArray_0()
            l_size := Len( l_keyArray )
            l_i := 0
            jvforN70383 := .T.
            DO WHILE IIF( jvforN70383, ( jvforN70383 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_size ) )
                l_key := l_keyArray[ l_i + 1 ]
                l_values := Self:f_map:get_1( l_key )
                l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
                l_stringBuffer:append_1( Self:f_KEY )
                l_stringBuffer:append_1( l_key )
                l_stringBuffer:append_1( Self:f_VALUE )
                l_stringBuffer:append_1( l_values[ 1 ] )
                Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"toXmlNode(document)" )
                l_node:appendChild_1( ModDomHelper_jcls():createNameValueNodes_4( l_document, RequestData_jcls():f_PARAMETER, String_jcls():newString_1( l_key ), String_jcls():newString_1( l_values[ 1 ] ) ) )
            ENDDO
            jvrv := l_node
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70106
            IF ValType( jvcN70106 ) != "C"
                jvcN70106 := JR_Caught( jvcN70106 )
                IF JR_InstanceOf( jvcN70106, "Exception" )
                l_e := jvcN70106
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"toXmlNode(document)", l_e )
            RETURN NIL
                ELSE
                    Break( jvcN70106 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toHashMap_0() CLASS RequestParams
   LOCAL l_hashMap, l_keys, l_keyArray, l_size, l_stringBuffer, l_i, jvforN71336, l_key, l_values
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_keys := Self:f_map:keySet_0()
        l_keyArray := l_keys:toArray_0()
        l_size := Len( l_keyArray )
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_i := 0
        jvforN71336 := .T.
        DO WHILE IIF( jvforN71336, ( jvforN71336 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_size ) )
            l_key := l_keyArray[ l_i + 1 ]
            l_values := Self:f_map:get_1( l_key )
            l_hashMap:put_2( String_jcls():newString_1( l_key ), String_jcls():newString_1( l_values[ 1 ] ) )
        ENDDO
        l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
        l_stringBuffer:append_1( e"RequestParams: " )
        l_stringBuffer:append_1( Self:f_map:toString_0() )
        l_stringBuffer:append_1( e"\ntoHashMap: " )
        l_stringBuffer:append_1( l_hashMap:toString_0() )
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"toHashMap()" )
        RETURN l_hashMap


METHOD jinit_RequestParams_1(a1) CLASS RequestParams
    IF JR_IsA(a1, "HttpServletRequest")
        RETURN ::jinit_RequestParams_1_HttpServletRequest(a1)
    ENDIF
    IF JR_IsA(a1, "PageContext")
        RETURN ::jinit_RequestParams_1_PageContext(a1)
    ENDIF
    RETURN ::jinit_RequestParams_1_HttpServletRequest(a1)


