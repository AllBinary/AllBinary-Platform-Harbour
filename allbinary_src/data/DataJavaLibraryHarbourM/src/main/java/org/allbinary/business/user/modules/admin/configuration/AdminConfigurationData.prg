// Generated Code Do Not Modify
// package org.allbinary.business.user.modules.admin.configuration
#include "hbclass.ch"

CREATE CLASS AdminConfigurationData INHERIT JObject
   METHOD initFields_AdminConfigurationData()
   METHOD jinit_AdminConfigurationData_0()
ENDCLASS

CREATE CLASS AdminConfigurationData_jstatics
   VAR f_CONTEXTNAME INIT e"Admin"
   METHOD jclinit()
ENDCLASS

FUNCTION AdminConfigurationData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdminConfigurationData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdminConfigurationData_jstatics
   RETURN Self

METHOD initFields_AdminConfigurationData() CLASS AdminConfigurationData
   AdminConfigurationData_jcls()
   RETURN Self

METHOD jinit_AdminConfigurationData_0() CLASS AdminConfigurationData
   ::JObject:jinit_JObject_0()
   ::initFields_AdminConfigurationData()
   RETURN Self



