// Generated Code Do Not Modify
// package org.allbinary.business.category
#include "hbclass.ch"

CREATE CLASS CategoryView INHERIT JObject
   VAR f_logUtil
   VAR f_categoryInterface
   METHOD initFields_CategoryView()
   METHOD jifaces()
   METHOD jinit_CategoryView_1(l_categoryInterface)
   METHOD getCategoryInterface_0()
   METHOD toXmlNode_1(l_document)
ENDCLASS

CREATE CLASS CategoryView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CategoryView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CategoryView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CategoryView_jstatics
   RETURN Self

METHOD initFields_CategoryView() CLASS CategoryView
   CategoryView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS CategoryView
   RETURN " DomNodeInterface " + ::JObject:jifaces()

    
METHOD jinit_CategoryView_1(l_categoryInterface) CLASS CategoryView
   ::JObject:jinit_JObject_0()
   ::initFields_CategoryView()
        Self:f_categoryInterface := l_categoryInterface
   RETURN Self

    
METHOD getCategoryInterface_0() CLASS CategoryView
        RETURN Self:f_categoryInterface

    
METHOD toXmlNode_1(l_document) CLASS CategoryView
   LOCAL l_node, l_childCategoryVector, l_size, l_i, jvforN69983, l_anyType, l_categoryPropertiesInterface, l_categoryInterface, l_isImpl, l_childCategoryNode
        l_node := l_document:createElement_1( CategoryData_jcls():getInstance_0():f_NAME )
        l_childCategoryVector := Self:f_categoryInterface:getChildNodes_0()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_CATEGORY )
            Self:f_logUtil:putF_3( ( e"Number Of Children: " + JR_Str( l_childCategoryVector:size_0() ) ), Self, e"toXmlNode" )
        ENDIF
        l_size := l_childCategoryVector:size_0()
        l_i := 0
        jvforN69983 := .T.
        DO WHILE IIF( jvforN69983, ( jvforN69983 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_size ) )
            l_anyType := l_childCategoryVector:get_1( l_i )
            l_categoryPropertiesInterface := NIL
            IF InterfaceUtil_jcls():isImplemented_2( e"CategoryPropertiesInterface", l_anyType )
                l_categoryPropertiesInterface := l_anyType
            ELSEIF InterfaceUtil_jcls():isImplemented_2( e"CategoryInterface", l_anyType )
                l_categoryInterface := l_anyType
                l_categoryPropertiesInterface := l_categoryInterface:getProperties_0()
            ELSE
                l_isImpl := InterfaceUtil_jcls():viewAll_2( JR_GetClass( l_anyType ), CommonSeps_jcls():getInstance_0():f_NEW_LINE )
                Break( JR_Throwable( Exception():jinit_Exception_1( ( ( e"CategoryView found unknown object.\n" + e"Show Testing:" ) + l_isImpl ) ) ) )
            ENDIF
            l_childCategoryNode := CategoryPropertiesView():jinit_CategoryPropertiesView_1( l_categoryPropertiesInterface ):toXmlNode_1( l_document )
            l_node:appendChild_1( l_childCategoryNode )
        ENDDO
        RETURN l_node



