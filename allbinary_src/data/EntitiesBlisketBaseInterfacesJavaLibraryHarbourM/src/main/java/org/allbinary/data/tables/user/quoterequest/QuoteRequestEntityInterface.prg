// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.quoterequest
#include "hbclass.ch"

CREATE CLASS QuoteRequestEntityInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_QuoteRequestEntityInterface_0()
   METHOD get_2(l_userName, l_id)
   METHOD getIds_1(l_userName)
   METHOD deleteWhere_2(l_key, l_value)
   METHOD insert_1(l_values)
   METHOD update_2(l_userName, l_updatedValues)
ENDCLASS

CREATE CLASS QuoteRequestEntityInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION QuoteRequestEntityInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := QuoteRequestEntityInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS QuoteRequestEntityInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS QuoteRequestEntityInterface
   RETURN " BasicDataTableInterface " + ::JObject:jifaces()

METHOD jinit_QuoteRequestEntityInterface_0() CLASS QuoteRequestEntityInterface
   RETURN Self

    
METHOD get_2(l_userName, l_id) CLASS QuoteRequestEntityInterface
   Break( JR_AbstractMethod( "get" ) )
   RETURN NIL

    
METHOD getIds_1(l_userName) CLASS QuoteRequestEntityInterface
   Break( JR_AbstractMethod( "getIds" ) )
   RETURN NIL

    
METHOD deleteWhere_2(l_key, l_value) CLASS QuoteRequestEntityInterface
   Break( JR_AbstractMethod( "deleteWhere" ) )
   RETURN NIL

    
METHOD insert_1(l_values) CLASS QuoteRequestEntityInterface
   Break( JR_AbstractMethod( "insert" ) )
   RETURN NIL

    
METHOD update_2(l_userName, l_updatedValues) CLASS QuoteRequestEntityInterface
   Break( JR_AbstractMethod( "update" ) )
   RETURN NIL



