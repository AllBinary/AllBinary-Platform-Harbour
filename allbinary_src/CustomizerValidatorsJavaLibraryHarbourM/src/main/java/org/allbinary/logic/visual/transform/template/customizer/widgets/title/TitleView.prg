// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.template.customizer.widgets.title
#include "hbclass.ch"

CREATE CLASS TitleView INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_title
   METHOD initFields_TitleView()
   METHOD jifaces()
   METHOD jinit_TitleView_0()
   METHOD jinit_TitleView_1_Node(l_node)
   METHOD jinit_TitleView_1_HashMap(l_hashMap)
   METHOD getTitle_0()
   METHOD getFormData_1(l_hashMap)
   METHOD toHashMap_0()
   METHOD toXmlNode_1(l_document)
   METHOD jinit_TitleView_1(a1)
ENDCLASS

CREATE CLASS TitleView_jstatics
   VAR f_NAME INIT e"None"
   METHOD jclinit()
ENDCLASS

FUNCTION TitleView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TitleView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TitleView_jstatics
   RETURN Self

METHOD initFields_TitleView() CLASS TitleView
   TitleView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS TitleView
   RETURN " DomNodeInterface " + ::JObject:jifaces()

    
METHOD jinit_TitleView_0() CLASS TitleView
   ::JObject:jinit_JObject_0()
   ::initFields_TitleView()
        Self:f_title := TitleView_jcls():f_NAME
   RETURN Self

    
METHOD jinit_TitleView_1_Node(l_node) CLASS TitleView
   LOCAL l_titleTextNode, l_valueNode
   ::JObject:jinit_JObject_0()
   ::initFields_TitleView()
        l_titleTextNode := DomSearchHelper_jcls():getNode_2( TitleData_jcls():getInstance_0():f_TEXT, l_node:getChildNodes_0() )
        l_valueNode := DomSearchHelper_jcls():getNode_2( DomData_jcls():f_VALUE, l_titleTextNode:getChildNodes_0() )
        Self:f_title := DomNodeHelper_jcls():getTextNodeValue_1( l_valueNode )
        IF StringValidationUtil_jcls():getInstance_0():isEmpty_1( Self:f_title )
            Self:f_title := TitleView_jcls():f_NAME
        ENDIF
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"Title: " + JR_Str( ::getTitle_0() ) ), Self, e"Consructor()" )
        ENDIF
   RETURN Self

    
METHOD jinit_TitleView_1_HashMap(l_hashMap) CLASS TitleView
   ::JObject:jinit_JObject_0()
   ::initFields_TitleView()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"HashMap: " + l_hashMap:toString_0() ), Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
        ::getFormData_1( l_hashMap )
   RETURN Self

    
METHOD getTitle_0() CLASS TitleView
        RETURN Self:f_title

    
METHOD getFormData_1(l_hashMap) CLASS TitleView
        Self:f_title := l_hashMap:get_1( TitleData_jcls():getInstance_0():f_TEXT )
        IF StringValidationUtil_jcls():getInstance_0():isEmpty_1( Self:f_title )
            Self:f_title := TitleView_jcls():f_NAME
        ENDIF
    RETURN NIL

    
METHOD toHashMap_0() CLASS TitleView
   LOCAL l_hashMap
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_hashMap:put_2( TitleData_jcls():getInstance_0():f_TEXT, ::getTitle_0() )
        RETURN l_hashMap

    
METHOD toXmlNode_1(l_document) CLASS TitleView
   LOCAL l_hashMap
        l_hashMap := ::toHashMap_0()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"TitleView HashMap: " + l_hashMap:toString_0() ), Self, e"toXmlNode()" )
        ENDIF
        RETURN ModDomHelper_jcls():createNameValueNodes_3( l_document, TitleData_jcls():getInstance_0():f_NAME, l_hashMap )


METHOD jinit_TitleView_1(a1) CLASS TitleView
    IF JR_IsA(a1, "Node")
        RETURN ::jinit_TitleView_1_Node(a1)
    ENDIF
    IF JR_IsA(a1, "HashMap")
        RETURN ::jinit_TitleView_1_HashMap(a1)
    ENDIF
    RETURN ::jinit_TitleView_1_Node(a1)


