// Generated Code Do Not Modify
// package org.allbinary.business.context.configuration
#include "hbclass.ch"

CREATE CLASS ContextConfigurationPathUtil INHERIT JObject
   MESSAGE initFields_ContextConfigurationPathUtil METHOD jm1()
   MESSAGE jinit_ContextConfigurationPathUtil_0 METHOD jm2()
ENDCLASS

CREATE CLASS ContextConfigurationPathUtil_jstatics
   METHOD jclinit()
   METHOD getAbFile_1(l_contextName)
   METHOD getAbPath_1(l_contextName)
   METHOD getPath_0()
   METHOD getFileName_1(l_contextName)
ENDCLASS

FUNCTION ContextConfigurationPathUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ContextConfigurationPathUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ContextConfigurationPathUtil_jstatics
   RETURN Self

METHOD jm1() CLASS ContextConfigurationPathUtil
   ContextConfigurationPathUtil_jcls()
   RETURN Self

METHOD jm2() CLASS ContextConfigurationPathUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ContextConfigurationPathUtil()
   RETURN Self

    
METHOD getAbFile_1(l_contextName) CLASS ContextConfigurationPathUtil_jstatics
        RETURN NIL

    
METHOD getAbPath_1(l_contextName) CLASS ContextConfigurationPathUtil_jstatics
        RETURN NIL

    
METHOD getPath_0() CLASS ContextConfigurationPathUtil_jstatics
        RETURN NIL

    
METHOD getFileName_1(l_contextName) CLASS ContextConfigurationPathUtil_jstatics
        RETURN NIL



