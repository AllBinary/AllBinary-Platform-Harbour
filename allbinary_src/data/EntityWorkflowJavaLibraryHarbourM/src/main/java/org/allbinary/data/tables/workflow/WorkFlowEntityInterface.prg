// Generated Code Do Not Modify
// package org.allbinary.data.tables.workflow
#include "hbclass.ch"

CREATE CLASS WorkFlowEntityInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_WorkFlowEntityInterface_0()
   METHOD get_1(l_storeName)
   METHOD get_2(l_name, l_storeName)
   METHOD delete_2(l_name, l_storeName)
   METHOD insert_1(l_values)
   METHOD update_1(l_updatedValues)
ENDCLASS

CREATE CLASS WorkFlowEntityInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION WorkFlowEntityInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WorkFlowEntityInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WorkFlowEntityInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS WorkFlowEntityInterface
   RETURN " BasicDataTableInterface " + ::JObject:jifaces()

METHOD jinit_WorkFlowEntityInterface_0() CLASS WorkFlowEntityInterface
   RETURN Self

    
METHOD get_1(l_storeName) CLASS WorkFlowEntityInterface
   Break( JR_AbstractMethod( "get" ) )
   RETURN NIL

    
METHOD get_2(l_name, l_storeName) CLASS WorkFlowEntityInterface
   Break( JR_AbstractMethod( "get" ) )
   RETURN NIL

    
METHOD delete_2(l_name, l_storeName) CLASS WorkFlowEntityInterface
   Break( JR_AbstractMethod( "delete" ) )
   RETURN NIL

    
METHOD insert_1(l_values) CLASS WorkFlowEntityInterface
   Break( JR_AbstractMethod( "insert" ) )
   RETURN NIL

    
METHOD update_1(l_updatedValues) CLASS WorkFlowEntityInterface
   Break( JR_AbstractMethod( "update" ) )
   RETURN NIL



