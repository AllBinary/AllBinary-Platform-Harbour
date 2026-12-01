// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script
#include "hbclass.ch"

CREATE CLASS ProfileActionScriptNodeInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_ProfileActionScriptNodeInterface_0 METHOD jm1()
   METHOD addCondition_1(l_profileActionConditionInterface)
   METHOD removeCondition_1(l_profileActionConditionInterface)
ENDCLASS

CREATE CLASS ProfileActionScriptNodeInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ProfileActionScriptNodeInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ProfileActionScriptNodeInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ProfileActionScriptNodeInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS ProfileActionScriptNodeInterface
   RETURN " DomNodeInterface MutableTreeNode " + ::JObject:jifaces()

METHOD jm1() CLASS ProfileActionScriptNodeInterface
   RETURN Self

    
METHOD addCondition_1(l_profileActionConditionInterface) CLASS ProfileActionScriptNodeInterface
   Break( JR_AbstractMethod( "addCondition" ) )
   RETURN NIL

    
METHOD removeCondition_1(l_profileActionConditionInterface) CLASS ProfileActionScriptNodeInterface
   Break( JR_AbstractMethod( "removeCondition" ) )
   RETURN NIL



