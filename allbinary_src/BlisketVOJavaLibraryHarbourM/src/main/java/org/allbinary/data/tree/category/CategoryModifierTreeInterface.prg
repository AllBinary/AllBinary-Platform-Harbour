// Generated Code Do Not Modify
// package org.allbinary.data.tree.category
#include "hbclass.ch"

CREATE CLASS CategoryModifierTreeInterface INHERIT JObject
   MESSAGE jinit_CategoryModifierTreeInterface_0 METHOD jm1()
   METHOD insert_2(l_parentCategoryInterface, l_newChildCategoryInterface)
   METHOD delete_2(l_parentCategoryInterface, l_newChildCategoryInterface)
ENDCLASS

CREATE CLASS CategoryModifierTreeInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CategoryModifierTreeInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CategoryModifierTreeInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CategoryModifierTreeInterface_jstatics
   RETURN Self

METHOD jm1() CLASS CategoryModifierTreeInterface
   RETURN Self

    
METHOD insert_2(l_parentCategoryInterface, l_newChildCategoryInterface) CLASS CategoryModifierTreeInterface
   Break( JR_AbstractMethod( "insert" ) )
   RETURN NIL

    
METHOD delete_2(l_parentCategoryInterface, l_newChildCategoryInterface) CLASS CategoryModifierTreeInterface
   Break( JR_AbstractMethod( "delete" ) )
   RETURN NIL



