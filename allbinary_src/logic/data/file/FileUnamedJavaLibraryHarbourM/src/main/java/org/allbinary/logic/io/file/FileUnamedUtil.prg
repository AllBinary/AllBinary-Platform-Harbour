// Generated Code Do Not Modify
// package org.allbinary.logic.io.file
#include "hbclass.ch"

CREATE CLASS FileUnamedUtil INHERIT JObject
   VAR f_commonSeps
   METHOD initFields_FileUnamedUtil()
   METHOD jinit_FileUnamedUtil_0()
   METHOD process_1(l_string)
ENDCLASS

CREATE CLASS FileUnamedUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION FileUnamedUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FileUnamedUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FileUnamedUtil_jstatics
    ::f_instance := FileUnamedUtil():jinit_FileUnamedUtil_0()
   RETURN Self

METHOD initFields_FileUnamedUtil() CLASS FileUnamedUtil
   FileUnamedUtil_jcls()
    ::f_commonSeps := CommonSeps_jcls():getInstance_0()
   RETURN Self

METHOD jinit_FileUnamedUtil_0() CLASS FileUnamedUtil
   ::JObject:jinit_JObject_0()
   ::initFields_FileUnamedUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS FileUnamedUtil_jstatics
        RETURN FileUnamedUtil_jcls():f_instance

    
METHOD process_1(l_string) CLASS FileUnamedUtil
   LOCAL l_simplifiedString
        l_simplifiedString := l_string:toLowerCase_0()
        l_simplifiedString := l_simplifiedString:replace_2( Self:f_commonSeps:f_SPACE, Self:f_commonSeps:f_UNDERSCORE )
        l_simplifiedString := l_simplifiedString:replace_2( Self:f_commonSeps:f_DASH, Self:f_commonSeps:f_UNDERSCORE )
        RETURN l_simplifiedString



