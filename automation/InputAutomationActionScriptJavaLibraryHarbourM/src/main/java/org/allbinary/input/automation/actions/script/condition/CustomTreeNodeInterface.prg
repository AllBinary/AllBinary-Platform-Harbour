// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script.condition
#include "hbclass.ch"

CREATE CLASS CustomTreeNodeInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_CustomTreeNodeInterface_0()
   METHOD getJPopupMenu_0()
ENDCLASS

CREATE CLASS CustomTreeNodeInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CustomTreeNodeInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CustomTreeNodeInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CustomTreeNodeInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS CustomTreeNodeInterface
   RETURN " MutableTreeNode " + ::JObject:jifaces()

METHOD jinit_CustomTreeNodeInterface_0() CLASS CustomTreeNodeInterface
   RETURN Self

    
METHOD getJPopupMenu_0() CLASS CustomTreeNodeInterface
   Break( JR_AbstractMethod( "getJPopupMenu" ) )
   RETURN NIL



