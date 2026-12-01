// Generated Code Do Not Modify
// package org.allbinary.logic.control.workflow
#include "hbclass.ch"

CREATE CLASS StoreWorkFlowInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_StoreWorkFlowInterface_0()
   METHOD getStoreName_0()
ENDCLASS

CREATE CLASS StoreWorkFlowInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreWorkFlowInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreWorkFlowInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreWorkFlowInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS StoreWorkFlowInterface
   RETURN " WorkFlowInterface " + ::JObject:jifaces()

METHOD jinit_StoreWorkFlowInterface_0() CLASS StoreWorkFlowInterface
   RETURN Self

    
METHOD getStoreName_0() CLASS StoreWorkFlowInterface
   Break( JR_AbstractMethod( "getStoreName" ) )
   RETURN NIL



