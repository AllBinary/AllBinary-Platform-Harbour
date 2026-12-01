// Generated Code Do Not Modify
// package org.allbinary.logic.communication.http.file.upload
#include "hbclass.ch"

CREATE CLASS HttpFileUploadUtil INHERIT JObject
   VAR f_logUtil
   METHOD initFields_HttpFileUploadUtil()
   METHOD jinit_HttpFileUploadUtil_0()
   METHOD isValid_1(l_anyType)
ENDCLASS

CREATE CLASS HttpFileUploadUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
   METHOD log_1_FileItemStream(l_fileItem)
   METHOD log_1_FileItem(l_fileItem)
   METHOD log_1(a1)
ENDCLASS

FUNCTION HttpFileUploadUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HttpFileUploadUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HttpFileUploadUtil_jstatics
    ::f_instance := HttpFileUploadUtil():jinit_HttpFileUploadUtil_0()
   RETURN Self

METHOD initFields_HttpFileUploadUtil() CLASS HttpFileUploadUtil
   HttpFileUploadUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS HttpFileUploadUtil_jstatics
        RETURN HttpFileUploadUtil_jcls():f_instance

    
METHOD jinit_HttpFileUploadUtil_0() CLASS HttpFileUploadUtil
   ::JObject:jinit_JObject_0()
   ::initFields_HttpFileUploadUtil()
   RETURN Self

    
METHOD isValid_1(l_anyType) CLASS HttpFileUploadUtil
        IF ( ( l_anyType != NIL ) .AND. ( ! (JR_InstanceOf( l_anyType, "String" )) ) )
            IF JR_InstanceOf( l_anyType, "FileItem" )
                RETURN .T.
            ELSE
                Break( JR_Throwable( Exception():jinit_Exception_1( ( e"Object Not Instance Of FileItem but is: " + ClassUtil_jcls():viewAll_2( l_anyType, CommonSeps_jcls():getInstance_0():f_NEW_LINE ) ) ) ) )
            ENDIF
        ENDIF
        RETURN .F.

    
METHOD log_1_FileItemStream(l_fileItem) CLASS HttpFileUploadUtil_jstatics
   LOCAL l_logUtil, l_stringBuffer, l_commonSeps
        l_logUtil := LogUtil_jcls():getInstance_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_commonSeps := CommonSeps_jcls():getInstance_0()
        l_stringBuffer:append_1( e"FileItem Log:" )
        l_stringBuffer:append_1( l_commonSeps:f_NEW_LINE )
        l_stringBuffer:append_1( e"Content Type:" )
        l_stringBuffer:append_1( l_fileItem:getContentType_0() )
        l_stringBuffer:append_1( l_commonSeps:f_NEW_LINE )
        l_stringBuffer:append_1( e"Field Name:" )
        l_stringBuffer:append_1( l_fileItem:getFieldName_0() )
        l_stringBuffer:append_1( l_commonSeps:f_NEW_LINE )
        l_stringBuffer:append_1( e"Name:" )
        l_stringBuffer:append_1( l_fileItem:getName_0() )
        l_stringBuffer:append_1( l_commonSeps:f_NEW_LINE )
        l_stringBuffer:append_1( e"Size:" )
        l_stringBuffer:append_1( e" Not Calculated Yet" )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTP )
            l_logUtil:putF_3( l_stringBuffer:toString_0(), HttpFileUploadUtil_jcls():getInstance_0(), e"log()" )
        ENDIF
    RETURN NIL

    
METHOD log_1_FileItem(l_fileItem) CLASS HttpFileUploadUtil_jstatics
   LOCAL l_logUtil, l_stringBuffer, l_commonSeps
        l_logUtil := LogUtil_jcls():getInstance_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_commonSeps := CommonSeps_jcls():getInstance_0()
        l_stringBuffer:append_1( e"FileItem Log:" )
        l_stringBuffer:append_1( l_commonSeps:f_NEW_LINE )
        l_stringBuffer:append_1( e"Content Type:" )
        l_stringBuffer:append_1( l_fileItem:getContentType_0() )
        l_stringBuffer:append_1( l_commonSeps:f_NEW_LINE )
        l_stringBuffer:append_1( e"Field Name:" )
        l_stringBuffer:append_1( l_fileItem:getFieldName_0() )
        l_stringBuffer:append_1( l_commonSeps:f_NEW_LINE )
        l_stringBuffer:append_1( e"Name:" )
        l_stringBuffer:append_1( l_fileItem:getName_0() )
        l_stringBuffer:append_1( l_commonSeps:f_NEW_LINE )
        l_stringBuffer:append_1( e"Size:" )
        l_stringBuffer:appendlong_1( JR_D2L( l_fileItem:getSize_0() ) )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTPREQUEST )
            l_logUtil:putF_3( l_stringBuffer:toString_0(), HttpFileUploadUtil_jcls():getInstance_0(), e"log()" )
        ENDIF
    RETURN NIL


METHOD log_1(a1) CLASS HttpFileUploadUtil_jstatics
    IF JR_IsA(a1, "FileItemStream")
        RETURN ::log_1_FileItemStream(a1)
    ENDIF
    IF JR_IsA(a1, "FileItem")
        RETURN ::log_1_FileItem(a1)
    ENDIF
    RETURN ::log_1_FileItemStream(a1)


