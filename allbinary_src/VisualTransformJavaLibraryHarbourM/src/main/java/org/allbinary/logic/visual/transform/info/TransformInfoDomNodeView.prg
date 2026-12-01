// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info
#include "hbclass.ch"

CREATE CLASS TransformInfoDomNodeView INHERIT TransformInfoDomNode
   METHOD initFields_TransformInfoDomNodeView()
   METHOD jifaces()
   MESSAGE jinit_TransformInfoDomNodeView_2_1c72291e9e METHOD jm1(l_transformInfoInterface, l_mapping)
   MESSAGE jinit_TransformInfoDomNodeView_1_2d34a6d793 METHOD jm2(l_transformInfoInterface)
   MESSAGE jinit_TransformInfoDomNodeView_2_7d86b0c46c METHOD jm3(l_name, l_mappedName)
   MESSAGE jinit_TransformInfoDomNodeView_1_String METHOD jm4(l_name)
   METHOD toXmlNode_1(l_document)
   METHOD jinit_TransformInfoDomNodeView_2(a1, a2)
   METHOD jinit_TransformInfoDomNodeView_1(a1)
ENDCLASS

CREATE CLASS TransformInfoDomNodeView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TransformInfoDomNodeView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoDomNodeView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoDomNodeView_jstatics
   RETURN Self

METHOD initFields_TransformInfoDomNodeView() CLASS TransformInfoDomNodeView
   TransformInfoDomNodeView_jcls()
   RETURN Self

METHOD jifaces() CLASS TransformInfoDomNodeView
   RETURN " DomNodeInterface " + ::TransformInfoDomNode:jifaces()

    
METHOD jm1(l_transformInfoInterface, l_mapping) CLASS TransformInfoDomNodeView
        ::TransformInfoDomNode:jinit_TransformInfoDomNode_2( l_transformInfoInterface, l_mapping )
        ::initFields_TransformInfoDomNodeView()
   RETURN Self

    
METHOD jm2(l_transformInfoInterface) CLASS TransformInfoDomNodeView
        ::TransformInfoDomNode:jinit_TransformInfoDomNode_1( l_transformInfoInterface )
        ::initFields_TransformInfoDomNodeView()
   RETURN Self

    
METHOD jm3(l_name, l_mappedName) CLASS TransformInfoDomNodeView
        ::TransformInfoDomNode:jinit_TransformInfoDomNode_2( l_name, l_mappedName )
        ::initFields_TransformInfoDomNodeView()
   RETURN Self

    
METHOD jm4(l_name) CLASS TransformInfoDomNodeView
        ::TransformInfoDomNode:jinit_TransformInfoDomNode_2( l_name, NIL )
        ::initFields_TransformInfoDomNodeView()
   RETURN Self

    
METHOD toXmlNode_1(l_document) CLASS TransformInfoDomNodeView
   LOCAL l_transformInfoData, l_subViewNode, l_viewNameAttr, l_componentNodeAttributes, l_mappedNameAttr
        l_transformInfoData := TransformInfoData_jcls():getInstance_0()
        l_subViewNode := l_document:createElement_1( l_transformInfoData:f_NAME )
        l_viewNameAttr := l_document:createAttribute_1( l_transformInfoData:f_NAME )
        l_viewNameAttr:setValue_1( ::getTransformInfoInterface_0():getName_0() )
        l_componentNodeAttributes := l_subViewNode:getAttributes_0()
        l_componentNodeAttributes:setNamedItem_1( l_viewNameAttr )
        IF ( ::getMappedName_0() != NIL )
            l_mappedNameAttr := l_document:createAttribute_1( l_transformInfoData:f_MAPPED )
            l_mappedNameAttr:setValue_1( ::getMappedName_0() )
            l_componentNodeAttributes:setNamedItem_1( l_mappedNameAttr )
        ENDIF
        RETURN l_subViewNode


METHOD jinit_TransformInfoDomNodeView_2(a1, a2) CLASS TransformInfoDomNodeView
    IF JR_IsStr(a1) .AND. JR_IsStr(a2)
        RETURN ::jinit_TransformInfoDomNodeView_2_7d86b0c46c(a1, a2)
    ENDIF
    IF JR_IsA(a1, "TransformInfoInterface") .AND. JR_IsStr(a2)
        RETURN ::jinit_TransformInfoDomNodeView_2_1c72291e9e(a1, a2)
    ENDIF
    RETURN ::jinit_TransformInfoDomNodeView_2_7d86b0c46c(a1, a2)

METHOD jinit_TransformInfoDomNodeView_1(a1) CLASS TransformInfoDomNodeView
    IF JR_IsStr(a1)
        RETURN ::jinit_TransformInfoDomNodeView_1_String(a1)
    ENDIF
    IF JR_IsA(a1, "TransformInfoInterface")
        RETURN ::jinit_TransformInfoDomNodeView_1_2d34a6d793(a1)
    ENDIF
    RETURN ::jinit_TransformInfoDomNodeView_1_String(a1)


