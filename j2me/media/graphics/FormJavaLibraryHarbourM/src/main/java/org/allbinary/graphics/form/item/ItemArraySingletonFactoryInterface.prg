// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item
#include "hbclass.ch"

CREATE CLASS ItemArraySingletonFactoryInterface INHERIT JObject
   MESSAGE jinit_ItemArraySingletonFactoryInterface_0 METHOD jm1()
   METHOD getItems_0()
ENDCLASS

CREATE CLASS ItemArraySingletonFactoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ItemArraySingletonFactoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ItemArraySingletonFactoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ItemArraySingletonFactoryInterface_jstatics
   RETURN Self

METHOD jm1() CLASS ItemArraySingletonFactoryInterface
   RETURN Self

    
METHOD getItems_0() CLASS ItemArraySingletonFactoryInterface
   Break( JR_AbstractMethod( "getItems" ) )
   RETURN NIL



