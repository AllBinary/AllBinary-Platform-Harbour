// Generated Code Do Not Modify
// package org.allbinary.graphics.j2me.workarea
#include "hbclass.ch"

CREATE CLASS WorkAreaDom INHERIT JObject
   VAR f_name_0
   VAR f_canvasNodeList
   METHOD initFields_WorkAreaDom()
   METHOD jinit_WorkAreaDom_1(l_document)
   METHOD getName_0()
   METHOD getCanvasNodes_0()
ENDCLASS

CREATE CLASS WorkAreaDom_jstatics
   VAR f_WORKAREA INIT e"workArea"
   VAR f_NAME_4 INIT e"name"
   VAR f_FRAMES INIT e"frames"
   METHOD jclinit()
ENDCLASS

FUNCTION WorkAreaDom_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WorkAreaDom_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WorkAreaDom_jstatics
   RETURN Self

METHOD initFields_WorkAreaDom() CLASS WorkAreaDom
   WorkAreaDom_jcls()
   RETURN Self

    
METHOD jinit_WorkAreaDom_1(l_document) CLASS WorkAreaDom
   LOCAL l_workAreaNodeList, l_numberOfworkAreas, l_numberOfNodes, l_nameNode, l_nameTextNode
   ::JObject:jinit_JObject_0()
   ::initFields_WorkAreaDom()
        l_workAreaNodeList := l_document:getElementsByTagName_1( WorkAreaDom_jcls():f_WORKAREA )
        IF ( l_workAreaNodeList != NIL )
            l_numberOfworkAreas := l_workAreaNodeList:getLength_0()
            IF ( l_numberOfworkAreas == 1 )
                l_numberOfNodes := l_workAreaNodeList:getLength_0()
                l_nameNode := DomHelper_jcls():getInstance_0():searchNodeList_2( WorkAreaDom_jcls():f_NAME_4, l_workAreaNodeList:item_1( 0 ):getChildNodes_0() )
                l_nameTextNode := l_nameNode:getFirstChild_0()
                Self:f_name_0 := l_nameTextNode:getNodeValue_0()
            ELSE
                Break( JR_Throwable( Exception():jinit_Exception_1( ( e"Wrong Number of WorkAreas: " + JR_Str( l_numberOfworkAreas ) ) ) ) )
            ENDIF
            Self:f_canvasNodeList := DomHelper_jcls():getInstance_0():getChildrenWithoutTextNodes_2( WorkAreaDom_jcls():f_FRAMES, l_workAreaNodeList:item_1( 0 ):getChildNodes_0() )
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( e"workArea Node Not Found" ) ) )
        ENDIF
   RETURN Self

    
METHOD getName_0() CLASS WorkAreaDom
        RETURN Self:f_name_0

    
METHOD getCanvasNodes_0() CLASS WorkAreaDom
        RETURN Self:f_canvasNodeList



