// Generated Code Do Not Modify
// package org.allbinary.data.resource
#include "hbclass.ch"

CREATE CLASS ResourceUtil INHERIT JObject
   VAR f_logUtil
   METHOD initFields_ResourceUtil()
   METHOD jinit_ResourceUtil_0()
   METHOD setLoadingPaths_2(l_path, l_ext)
   METHOD getResourceAsStream_1(l_resource)
   METHOD getResourceAsStreamAtStart_2(l_resource, l_startIndex)
   METHOD addResource_2(l_resource, l_value)
ENDCLASS

CREATE CLASS ResourceUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ResourceUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ResourceUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ResourceUtil_jstatics
    ::f_instance := ResourceUtil():jinit_ResourceUtil_0()
   RETURN Self

METHOD initFields_ResourceUtil() CLASS ResourceUtil
   ResourceUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS ResourceUtil_jstatics
        RETURN ResourceUtil_jcls():f_instance

    
METHOD jinit_ResourceUtil_0() CLASS ResourceUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ResourceUtil()
   RETURN Self

    
METHOD setLoadingPaths_2(l_path, l_ext) CLASS ResourceUtil
        Self:f_logUtil:putF_3( CommonStrings_jcls():getInstance_0():f_NOT_IMPLEMENTED, Self, e"setLoadingPaths" )
    RETURN NIL

    
METHOD getResourceAsStream_1(l_resource) CLASS ResourceUtil
   LOCAL l_inputStream, l_stringMaker, l_index, l_resourcePath, l_RES, l_COLON, l_RESOURCE_STRING
        l_inputStream := JR_GetClass( l_resource ):getResourceAsStream_1( l_resource )
        IF ( l_inputStream == NIL )
            l_inputStream := ::getResourceAsStreamAtStart_2( l_resource, 2 )
            IF ( l_inputStream == NIL )
                l_inputStream := ::getResourceAsStreamAtStart_2( l_resource, 1 )
                IF ( l_inputStream == NIL )
                    l_stringMaker := StringMaker():jinit_StringMaker_0()
                    l_index := l_resource:lastIndexOf_1( JR_CharString( 47 ) )
                    l_resourcePath := l_resource:substring_1( JR_I32( l_index + 1 ) )
                    l_inputStream := JR_GetClass( l_resource ):getResourceAsStream_1( l_resourcePath )
                    IF ( l_inputStream == NIL )
                        l_resourcePath := l_resource:substring_1( l_index )
                        l_inputStream := JR_GetClass( l_resource ):getResourceAsStream_1( l_resourcePath )
                        IF ( l_inputStream == NIL )
                            l_RES := e"res"
                            l_resourcePath := l_stringMaker:append_1( l_RES ):append_1( l_resource:substring_1( l_index ) ):toString_0()
                            l_inputStream := JR_GetClass( l_resource ):getResourceAsStream_1( l_resourcePath )
                            IF ( l_inputStream == NIL )
                                l_stringMaker:delete_2( 0, l_stringMaker:length_0() )
                                l_resourcePath := l_stringMaker:append_1( e"/" ):append_1( l_RES ):append_1( l_resource:substring_1( l_index ) ):toString_0()
                                l_inputStream := JR_GetClass( l_resource ):getResourceAsStream_1( l_resourcePath )
                                l_COLON := CommonSeps_jcls():getInstance_0():f_COLON
                                IF ( l_inputStream == NIL )
                                    l_stringMaker:delete_2( 0, l_stringMaker:length_0() )
                                    l_resourcePath := l_stringMaker:append_1( l_RES ):append_1( l_COLON ):append_1( l_resource:substring_1( l_index ) ):toString_0()
                                    l_inputStream := JR_GetClass( l_resource ):getResourceAsStream_1( l_resourcePath )
                                    IF ( l_inputStream == NIL )
                                        l_stringMaker:delete_2( 0, l_stringMaker:length_0() )
                                        l_resourcePath := l_stringMaker:append_1( l_RES ):append_1( l_COLON ):append_1( l_resource:substring_1( JR_I32( l_index + 1 ) ) ):toString_0()
                                        l_inputStream := JR_GetClass( l_resource ):getResourceAsStream_1( l_resourcePath )
                                        IF ( l_inputStream == NIL )
                                            l_RESOURCE_STRING := e"resource"
                                            l_stringMaker:delete_2( 0, l_stringMaker:length_0() )
                                            l_resourcePath := l_stringMaker:append_1( l_RESOURCE_STRING ):append_1( l_COLON ):append_1( l_resource:substring_1( l_index ) ):toString_0()
                                            l_inputStream := JR_GetClass( l_resource ):getResourceAsStream_1( l_resourcePath )
                                            IF ( l_inputStream == NIL )
                                                l_stringMaker:delete_2( 0, l_stringMaker:length_0() )
                                                l_resourcePath := l_stringMaker:append_1( l_RESOURCE_STRING ):append_1( l_COLON ):append_1( l_resource:substring_1( JR_I32( l_index + 1 ) ) ):toString_0()
                                                l_inputStream := JR_GetClass( l_resource ):getResourceAsStream_1( l_resourcePath )
                                                IF ( l_inputStream == NIL )
                                                    l_stringMaker:delete_2( 0, l_stringMaker:length_0() )
                                                    Break( JR_Throwable( Exception():jinit_Exception_1( l_stringMaker:append_1( e"Unable to obtain: " ):append_1( l_resource ):toString_0() ) ) )
                                                ENDIF
                                            ENDIF
                                        ENDIF
                                    ENDIF
                                ENDIF
                            ENDIF
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF
        ENDIF
        RETURN l_inputStream

    
METHOD getResourceAsStreamAtStart_2(l_resource, l_startIndex) CLASS ResourceUtil
   LOCAL l_stringMaker, l_index, l_resourcePath, l_inputStream
        l_stringMaker := StringMaker():jinit_StringMaker_0()
        l_index := l_resource:indexOf_1( CommonSeps_jcls():getInstance_0():f_COLON )
        l_resourcePath := l_resource:substring_1( JR_I32( l_index + l_startIndex ) )
        l_inputStream := JR_GetClass( l_resource ):getResourceAsStream_1( l_resourcePath )
        IF ( l_inputStream != NIL )
            RETURN l_inputStream
        ENDIF
        RETURN l_inputStream

    
METHOD addResource_2(l_resource, l_value) CLASS ResourceUtil
    RETURN NIL



