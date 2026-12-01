// Generated Code Do Not Modify
// package org.allbinary.logic.io
#include "hbclass.ch"

CREATE CLASS CloudStreamUtil INHERIT JObject
   VAR f_logUtil
   METHOD initFields_CloudStreamUtil()
   METHOD jinit_CloudStreamUtil_0()
   METHOD getFile_1(l_file)
   METHOD getFileAnyWhere_1(l_file)
   METHOD getFileLocal_1(l_file)
ENDCLASS

CREATE CLASS CloudStreamUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION CloudStreamUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CloudStreamUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CloudStreamUtil_jstatics
    ::f_instance := CloudStreamUtil():jinit_CloudStreamUtil_0()
   RETURN Self

METHOD initFields_CloudStreamUtil() CLASS CloudStreamUtil
   CloudStreamUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jinit_CloudStreamUtil_0() CLASS CloudStreamUtil
   ::JObject:jinit_JObject_0()
   ::initFields_CloudStreamUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS CloudStreamUtil_jstatics
        RETURN CloudStreamUtil_jcls():f_instance

    
METHOD getFile_1(l_file) CLASS CloudStreamUtil
   LOCAL l_inputStream, l_available
        l_inputStream := AbFileInputStream_jcls():createFromAbFile_1( l_file )
        l_available := l_inputStream:available_0()
        IF ( l_available > 0 )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( ( e"Cloud File Bytes: " + JR_Str( l_available ) ), Self, e"processRequest()" )
            ENDIF
        ENDIF
        RETURN l_inputStream

    
METHOD getFileAnyWhere_1(l_file) CLASS CloudStreamUtil
   LOCAL l_inputStream, l_available
        l_inputStream := AbFileLocalInputStream():jinit_AbFileLocalInputStream_1( l_file )
        l_available := l_inputStream:available_0()
        IF ( l_available > 0 )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( ( e"Local File Bytes: " + JR_Str( l_available ) ), Self, e"processRequest()" )
            ENDIF
        ELSE
            l_inputStream := AbFileInputStream_jcls():createFromAbFile_1( l_file )
            l_available := l_inputStream:available_0()
            IF ( l_available > 0 )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                    Self:f_logUtil:putF_3( ( e"Cloud File Bytes: " + JR_Str( l_available ) ), Self, e"processRequest()" )
                ENDIF
            ENDIF
        ENDIF
        RETURN l_inputStream

    
METHOD getFileLocal_1(l_file) CLASS CloudStreamUtil
   LOCAL l_inputStream, l_available
        l_inputStream := AbFileLocalInputStream():jinit_AbFileLocalInputStream_1( l_file )
        l_available := l_inputStream:available_0()
        IF ( l_available > 0 )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( ( e"Local File Bytes: " + JR_Str( l_available ) ), Self, e"processRequest()" )
            ENDIF
        ENDIF
        RETURN l_inputStream



