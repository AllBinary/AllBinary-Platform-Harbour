// Generated Code Do Not Modify
// package org.allbinary.data.tree.category
#include "hbclass.ch"

CREATE CLASS CategoryLoaderInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_CategoryLoaderInterface_0()
   METHOD getDoc_1(l_categoryInterface)
   METHOD get_1(l_categoryInterface)
   METHOD getAll_1(l_categoryInterface)
ENDCLASS

CREATE CLASS CategoryLoaderInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CategoryLoaderInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CategoryLoaderInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CategoryLoaderInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS CategoryLoaderInterface
   RETURN " CategoryModifierTreeInterface " + ::JObject:jifaces()

METHOD jinit_CategoryLoaderInterface_0() CLASS CategoryLoaderInterface
   RETURN Self

    
METHOD getDoc_1(l_categoryInterface) CLASS CategoryLoaderInterface
   Break( JR_AbstractMethod( "getDoc" ) )
   RETURN NIL

    
METHOD get_1(l_categoryInterface) CLASS CategoryLoaderInterface
   Break( JR_AbstractMethod( "get" ) )
   RETURN NIL

    
METHOD getAll_1(l_categoryInterface) CLASS CategoryLoaderInterface
   Break( JR_AbstractMethod( "getAll" ) )
   RETURN NIL



