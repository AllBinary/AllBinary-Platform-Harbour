// Generated Code Do Not Modify
// package bundle.input.automation
#include "hbclass.ch"

CREATE CLASS InputAutomationBundleActivatorLi_357749fc6e INHERIT JObject
   MESSAGE jinit_InputAutomationBundleActiv_5fc1265fda METHOD jm1()
   METHOD registerAsService_0()
   METHOD useServices_0()
ENDCLASS

CREATE CLASS InputAutomationBundleActivatorLi_357749fc6e_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputAutomationBundleActivatorLi_357749fc6e_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationBundleActivatorLi_357749fc6e_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationBundleActivatorLi_357749fc6e_jstatics
   RETURN Self

METHOD jm1() CLASS InputAutomationBundleActivatorLi_357749fc6e
   RETURN Self

    
METHOD registerAsService_0() CLASS InputAutomationBundleActivatorLi_357749fc6e
   Break( JR_AbstractMethod( "registerAsService" ) )
   RETURN NIL

    
METHOD useServices_0() CLASS InputAutomationBundleActivatorLi_357749fc6e
   Break( JR_AbstractMethod( "useServices" ) )
   RETURN NIL



