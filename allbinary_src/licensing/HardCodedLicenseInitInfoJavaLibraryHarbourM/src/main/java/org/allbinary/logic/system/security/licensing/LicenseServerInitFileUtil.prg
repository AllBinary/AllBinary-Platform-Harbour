// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing
#include "hbclass.ch"

CREATE CLASS LicenseServerInitFileUtil INHERIT JObject
   METHOD initFields_LicenseServerInitFileUtil()
   METHOD jinit_LicenseServerInitFileUtil_0()
   METHOD init_0()
   METHOD write_0()
ENDCLASS

CREATE CLASS LicenseServerInitFileUtil_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LicenseServerInitFileUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LicenseServerInitFileUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LicenseServerInitFileUtil_jstatics
   RETURN Self

METHOD initFields_LicenseServerInitFileUtil() CLASS LicenseServerInitFileUtil
   LicenseServerInitFileUtil_jcls()
   RETURN Self

METHOD jinit_LicenseServerInitFileUtil_0() CLASS LicenseServerInitFileUtil
   ::JObject:jinit_JObject_0()
   ::initFields_LicenseServerInitFileUtil()
   RETURN Self

    
METHOD init_0() CLASS LicenseServerInitFileUtil
    RETURN NIL

    
METHOD write_0() CLASS LicenseServerInitFileUtil
    RETURN NIL



