// Generated Code Do Not Modify
// package org.allbinary.data.tables.transform.info
#include "hbclass.ch"

CREATE CLASS TransformInfoEntityInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_TransformInfoEntityInterface_0 METHOD jm1()
   METHOD get_3(l_name, l_propertiesHashMap, l_pageContext)
   METHOD getObjectConfigs_1(l_storeName)
   METHOD getNames_1(l_storeName)
   METHOD delete_1(l_name)
   METHOD insert_1(l_values)
   METHOD update_1(l_updatedValues)
ENDCLASS

CREATE CLASS TransformInfoEntityInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TransformInfoEntityInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoEntityInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoEntityInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS TransformInfoEntityInterface
   RETURN " BasicDataTableInterface " + ::JObject:jifaces()

METHOD jm1() CLASS TransformInfoEntityInterface
   RETURN Self

    
METHOD get_3(l_name, l_propertiesHashMap, l_pageContext) CLASS TransformInfoEntityInterface
   Break( JR_AbstractMethod( "get" ) )
   RETURN NIL

    
METHOD getObjectConfigs_1(l_storeName) CLASS TransformInfoEntityInterface
   Break( JR_AbstractMethod( "getObjectConfigs" ) )
   RETURN NIL

    
METHOD getNames_1(l_storeName) CLASS TransformInfoEntityInterface
   Break( JR_AbstractMethod( "getNames" ) )
   RETURN NIL

    
METHOD delete_1(l_name) CLASS TransformInfoEntityInterface
   Break( JR_AbstractMethod( "delete" ) )
   RETURN NIL

    
METHOD insert_1(l_values) CLASS TransformInfoEntityInterface
   Break( JR_AbstractMethod( "insert" ) )
   RETURN NIL

    
METHOD update_1(l_updatedValues) CLASS TransformInfoEntityInterface
   Break( JR_AbstractMethod( "update" ) )
   RETURN NIL



