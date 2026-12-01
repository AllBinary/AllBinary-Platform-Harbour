// Generated Code Do Not Modify
// package org.allbinary.logic.control.contraints.display.browser
#include "hbclass.ch"

CREATE CLASS DisplayInBrowserContraintsData INHERIT JObject
   MESSAGE initFields_DisplayInBrowserContraintsData METHOD jm1()
   MESSAGE jinit_DisplayInBrowserContraintsData_0 METHOD jm2()
ENDCLASS

CREATE CLASS DisplayInBrowserContraintsData_jstatics
   VAR f_NAME INIT e"DISPLAYBROWSERCONSTRAINTS_NAME"
   VAR f_FRAMEABLE INIT e"DISPLAYBROWSERCONSTRAINTS_FRAMEABLE"
   VAR f_MOUNTABLE INIT e"DISPLAYBROWSERCONSTRAINTS_MOUNTABLE"
   VAR f_QUICKFRAMEABLE INIT e"DISPLAYBROWSERCONSTRAINTS_QUICKFRAMEABLE"
   VAR f_MOUNTABLELINK INIT e"DISPLAYBROWSERCONSTRAINTS_MOUNTABLELINK"
   METHOD jclinit()
ENDCLASS

FUNCTION DisplayInBrowserContraintsData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DisplayInBrowserContraintsData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DisplayInBrowserContraintsData_jstatics
   RETURN Self

METHOD jm1() CLASS DisplayInBrowserContraintsData
   DisplayInBrowserContraintsData_jcls()
   RETURN Self

    
METHOD jm2() CLASS DisplayInBrowserContraintsData
   ::JObject:jinit_JObject_0()
   ::initFields_DisplayInBrowserContraintsData()
   RETURN Self



