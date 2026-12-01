// Generated Code Do Not Modify
// package org.allbinary.data.tables.staticpages
#include "hbclass.ch"

CREATE CLASS StaticPagesEntityInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_StaticPagesEntityInterface_0()
   METHOD getFile_2(l_store, l_keywords)
   METHOD delete_1(l_value)
   METHOD insert_1(l_values)
   METHOD update_1(l_updatedValues)
ENDCLASS

CREATE CLASS StaticPagesEntityInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StaticPagesEntityInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StaticPagesEntityInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StaticPagesEntityInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS StaticPagesEntityInterface
   RETURN " BasicDataTableInterface " + ::JObject:jifaces()

METHOD jinit_StaticPagesEntityInterface_0() CLASS StaticPagesEntityInterface
   RETURN Self

    
METHOD getFile_2(l_store, l_keywords) CLASS StaticPagesEntityInterface
   Break( JR_AbstractMethod( "getFile" ) )
   RETURN NIL

    
METHOD delete_1(l_value) CLASS StaticPagesEntityInterface
   Break( JR_AbstractMethod( "delete" ) )
   RETURN NIL

    
METHOD insert_1(l_values) CLASS StaticPagesEntityInterface
   Break( JR_AbstractMethod( "insert" ) )
   RETURN NIL

    
METHOD update_1(l_updatedValues) CLASS StaticPagesEntityInterface
   Break( JR_AbstractMethod( "update" ) )
   RETURN NIL



