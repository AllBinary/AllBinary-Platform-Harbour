// Generated Code Do Not Modify
// package org.allbinary.logic.control.workflow
#include "hbclass.ch"

CREATE CLASS WorkFlowData INHERIT JObject
   VAR f_WORKFLOWS
   VAR f_WORKFLOW
   VAR f_NAME
   VAR f_DATA
   METHOD initFields_WorkFlowData()
   METHOD jinit_WorkFlowData_0()
ENDCLASS

CREATE CLASS WorkFlowData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION WorkFlowData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WorkFlowData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WorkFlowData_jstatics
    ::f_instance := WorkFlowData():jinit_WorkFlowData_0()
   RETURN Self

METHOD initFields_WorkFlowData() CLASS WorkFlowData
   WorkFlowData_jcls()
    ::f_WORKFLOWS := e"WORKFLOWS"
    ::f_WORKFLOW := e"WORKFLOW"
    ::f_NAME := e"WORKFLOW_NAME"
    ::f_DATA := e"WORKFLOW_DATA"
   RETURN Self

    
METHOD getInstance_0() CLASS WorkFlowData_jstatics
        RETURN WorkFlowData_jcls():f_instance

    
METHOD jinit_WorkFlowData_0() CLASS WorkFlowData
   ::JObject:jinit_JObject_0()
   ::initFields_WorkFlowData()
   RETURN Self



