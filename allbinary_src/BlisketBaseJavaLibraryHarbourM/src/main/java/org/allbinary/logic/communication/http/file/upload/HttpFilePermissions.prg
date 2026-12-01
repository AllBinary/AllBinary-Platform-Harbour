// Generated Code Do Not Modify
// package org.allbinary.logic.communication.http.file.upload
#include "hbclass.ch"

CREATE CLASS HttpFilePermissions INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_file
   VAR f_userRoles
   METHOD initFields_HttpFilePermissions()
   METHOD jinit_HttpFilePermissions_1(l_fullPath)
   METHOD isFile_0()
   METHOD getUserRoles_0()
ENDCLASS

CREATE CLASS HttpFilePermissions_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HttpFilePermissions_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HttpFilePermissions_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HttpFilePermissions_jstatics
   RETURN Self

METHOD initFields_HttpFilePermissions() CLASS HttpFilePermissions
   HttpFilePermissions_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_userRoles := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD jinit_HttpFilePermissions_1(l_fullPath) CLASS HttpFilePermissions
   ::JObject:jinit_JObject_0()
   ::initFields_HttpFilePermissions()
        Self:f_file := AbFile_jcls():createAbFileFromAbPath_1( AbPath():jinit_AbPath_2( l_fullPath:toFileSystemString_0(), FileUploadData_jcls():getInstance_0():f_FILE ) )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
            Self:f_logUtil:putF_3( ( e"Loading Privileges: " + l_fullPath:toFileSystemString_0() ), Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
        IF ::isFile_0()
            Self:f_userRoles:add_1( BasicUserRoleFactory_jcls():getInstance_0():f_ADMINISTRATOR )
        ENDIF
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
            Self:f_logUtil:putF_3( ( e"User Roles: " + JR_Str( Self:f_userRoles ) ), Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
   RETURN Self

    
METHOD isFile_0() CLASS HttpFilePermissions
        RETURN Self:f_file:isFile_0()

    
METHOD getUserRoles_0() CLASS HttpFilePermissions
        RETURN Self:f_userRoles



