// Generated Code Do Not Modify
// package org.allbinary.logic.io.file.filter
#include "hbclass.ch"

CREATE CLASS BasicFileFilterUtil INHERIT JObject
   METHOD initFields_BasicFileFilterUtil()
   METHOD jinit_BasicFileFilterUtil_0()
ENDCLASS

CREATE CLASS BasicFileFilterUtil_jstatics
   METHOD jclinit()
   METHOD getInstance_1(l_extension)
ENDCLASS

FUNCTION BasicFileFilterUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicFileFilterUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicFileFilterUtil_jstatics
   RETURN Self

METHOD initFields_BasicFileFilterUtil() CLASS BasicFileFilterUtil
   BasicFileFilterUtil_jcls()
   RETURN Self

    
METHOD jinit_BasicFileFilterUtil_0() CLASS BasicFileFilterUtil
   ::JObject:jinit_JObject_0()
   ::initFields_BasicFileFilterUtil()
   RETURN Self

    
METHOD getInstance_1(l_extension) CLASS BasicFileFilterUtil_jstatics
   LOCAL l_vector, l_includeFileExtensionsBooleanFileVisitor
        l_vector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_vector:add_1( l_extension )
        l_includeFileExtensionsBooleanFileVisitor := IncludeFileExtensionsBooleanFileVisitor():jinit_IncludeFileExtensionsBoole_5620cd98aa( l_vector )
        RETURN VisitorFileFilter():jinit_VisitorFileFilter_1( l_includeFileExtensionsBooleanFileVisitor )



