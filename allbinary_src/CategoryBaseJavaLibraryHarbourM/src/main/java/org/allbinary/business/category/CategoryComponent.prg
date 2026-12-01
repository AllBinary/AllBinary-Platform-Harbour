// Generated Code Do Not Modify
// package org.allbinary.business.category
#include "hbclass.ch"

CREATE CLASS CategoryComponent INHERIT CategoryView
   VAR f_NO_TYPE INIT 0
   METHOD initFields_CategoryComponent()
   METHOD jifaces()
   METHOD jinit_CategoryComponent_1(l_categoryInterface)
   METHOD getTypeId_0()
   METHOD getTransformDocumentInterface_0()
   METHOD getTransformInfoInterface_0()
   METHOD setTransformDocumentInterface_1(l_viewDocumentInterface)
   METHOD toXmlDoc_0()
   METHOD view_0()
ENDCLASS

CREATE CLASS CategoryComponent_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CategoryComponent_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CategoryComponent_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CategoryComponent_jstatics
   RETURN Self

METHOD initFields_CategoryComponent() CLASS CategoryComponent
   CategoryComponent_jcls()
    ::f_NO_TYPE := 0
   RETURN Self

METHOD jifaces() CLASS CategoryComponent
   RETURN " TransformInterface " + ::CategoryView:jifaces()

    
METHOD jinit_CategoryComponent_1(l_categoryInterface) CLASS CategoryComponent
        ::CategoryView:jinit_CategoryView_1( l_categoryInterface )
        ::initFields_CategoryComponent()
   RETURN Self

    
METHOD getTypeId_0() CLASS CategoryComponent
        RETURN Self:f_NO_TYPE

    
METHOD getTransformDocumentInterface_0() CLASS CategoryComponent
        RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS CategoryComponent
        RETURN NIL

    
METHOD setTransformDocumentInterface_1(l_viewDocumentInterface) CLASS CategoryComponent
    RETURN NIL

    
METHOD toXmlDoc_0() CLASS CategoryComponent
   LOCAL l_document
        l_document := DomDocumentHelper_jcls():create_0()
        l_document:appendChild_1( CategoryView():jinit_CategoryView_1( ::getCategoryInterface_0() ):toXmlNode_1( l_document ) )
        RETURN l_document

    
METHOD view_0() CLASS CategoryComponent
        RETURN NIL



