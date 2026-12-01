// Generated Code Do Not Modify
// package org.allbinary.data.resource
#include "hbclass.ch"

CREATE CLASS ResourceUtil INHERIT JObject
   VAR f_logUtil
   VAR f_path
   VAR f_ext
   METHOD initFields_ResourceUtil()
   METHOD jinit_ResourceUtil_0()
   METHOD setLoadingPaths_2(l_path, l_ext)
   METHOD setClassLoader_1(l_classLoader)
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
    ::f_path := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
    ::f_ext := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
   RETURN Self

    
METHOD getInstance_0() CLASS ResourceUtil_jstatics
        RETURN ResourceUtil_jcls():f_instance

    
METHOD jinit_ResourceUtil_0() CLASS ResourceUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ResourceUtil()
   RETURN Self

    
METHOD setLoadingPaths_2(l_path, l_ext) CLASS ResourceUtil
        Self:f_path := l_path
        Self:f_ext := l_ext
    RETURN NIL

    
METHOD setClassLoader_1(l_classLoader) CLASS ResourceUtil
    RETURN NIL

    
METHOD getResourceAsStream_1(l_resource) CLASS ResourceUtil
   LOCAL l_inputStream
        l_inputStream := ::getResourceAsStreamAtStart_2( l_resource, 2 )
        IF ( l_inputStream == NIL )
            l_inputStream := ::getResourceAsStreamAtStart_2( l_resource, 1 )
            IF ( l_inputStream == NIL )
                Break( JR_Throwable( Exception():jinit_Exception_1( StringMaker():jinit_StringMaker_0():append_1( e"Unable to obtain: " ):append_1( l_resource ):toString_0() ) ) )
            ENDIF
        ENDIF
        RETURN l_inputStream

    
METHOD getResourceAsStreamAtStart_2(l_resource, l_startIndex) CLASS ResourceUtil
   LOCAL l_inputStream, l_byteArray
        l_inputStream := FileInputStream():jinit_FileInputStream_1( StringMaker():jinit_StringMaker_0():append_1( Self:f_path ):append_1( l_resource ):append_1( Self:f_ext ):toString_0() )
        IF ( l_inputStream != NIL )
            l_byteArray := JR_NewArray( l_inputStream:available_0(), 0 )
            StreamUtil_jcls():getInstance_0():getByteArray_3( l_inputStream, ByteArrayOutputStream():jinit_ByteArrayOutputStream_0(), l_byteArray )
            RETURN ByteArrayInputStream():jinit_ByteArrayInputStream_1( l_byteArray )
        ENDIF
        RETURN l_inputStream

    
METHOD addResource_2(l_resource, l_value) CLASS ResourceUtil
    RETURN NIL



