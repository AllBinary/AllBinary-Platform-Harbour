// Generated Code Do Not Modify
// package org.allbinary.logic.communication.http.file.upload
#include "hbclass.ch"

CREATE CLASS HttpFilePermissionsUtil INHERIT JObject
   METHOD initFields_HttpFilePermissionsUtil()
   METHOD jinit_HttpFilePermissionsUtil_0()
   METHOD create_1(l_path)
ENDCLASS

CREATE CLASS HttpFilePermissionsUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION HttpFilePermissionsUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HttpFilePermissionsUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HttpFilePermissionsUtil_jstatics
    ::f_instance := HttpFilePermissionsUtil():jinit_HttpFilePermissionsUtil_0()
   RETURN Self

METHOD initFields_HttpFilePermissionsUtil() CLASS HttpFilePermissionsUtil
   HttpFilePermissionsUtil_jcls()
   RETURN Self

METHOD jinit_HttpFilePermissionsUtil_0() CLASS HttpFilePermissionsUtil
   ::JObject:jinit_JObject_0()
   ::initFields_HttpFilePermissionsUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS HttpFilePermissionsUtil_jstatics
        RETURN HttpFilePermissionsUtil_jcls():f_instance

    
METHOD create_1(l_path) CLASS HttpFilePermissionsUtil
   LOCAL l_file
        l_file := AbFile_jcls():createAbFileFromAbPath_1( l_path )
        IF ( ! l_file:isFile_0() )
            l_file:createNewFile_0()
        ENDIF
    RETURN NIL



