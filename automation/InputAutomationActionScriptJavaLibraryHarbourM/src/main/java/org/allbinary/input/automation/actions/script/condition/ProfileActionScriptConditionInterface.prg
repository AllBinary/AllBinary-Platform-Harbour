// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script.condition
#include "hbclass.ch"

CREATE CLASS ProfileActionScriptConditionInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_ProfileActionScriptConditi_c0bacb41ef METHOD jm1()
   METHOD addProcessor_1(l_profileActionProcessorInterface)
   METHOD removeProcessor_1(l_profileActionProcessorInterface)
   METHOD shouldProcess_1(l_frame)
ENDCLASS

CREATE CLASS ProfileActionScriptConditionInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ProfileActionScriptConditionInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ProfileActionScriptConditionInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ProfileActionScriptConditionInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS ProfileActionScriptConditionInterface
   RETURN " ProfileActionScriptNodeInterface CustomTreeNodeInterface ProfileActionScriptItemInterface " + ::JObject:jifaces()

METHOD jm1() CLASS ProfileActionScriptConditionInterface
   RETURN Self

    
METHOD addProcessor_1(l_profileActionProcessorInterface) CLASS ProfileActionScriptConditionInterface
   Break( JR_AbstractMethod( "addProcessor" ) )
   RETURN NIL

    
METHOD removeProcessor_1(l_profileActionProcessorInterface) CLASS ProfileActionScriptConditionInterface
   Break( JR_AbstractMethod( "removeProcessor" ) )
   RETURN NIL

    
METHOD shouldProcess_1(l_frame) CLASS ProfileActionScriptConditionInterface
   Break( JR_AbstractMethod( "shouldProcess" ) )
   RETURN NIL



