// Generated Code Do Not Modify
// package org.allbinary.dom
#include "hbclass.ch"

CREATE CLASS DomHelper INHERIT JObject
   VAR f_logUtil
   METHOD initFields_DomHelper()
   METHOD jinit_DomHelper_0()
   METHOD createDocument_0()
   METHOD createDocument_1(l_xmlFile)
   METHOD toString_1(l_document)
   METHOD save_2(l_file, l_document)
   METHOD getChildNodeList_2(l_nodeName, l_nodeList)
   METHOD getChildrenWithoutTextNodes_2(l_nodeName, l_nodeList)
   METHOD getWithoutTextNodes_1(l_nodeList)
   METHOD searchNodeList_2_String_NodeList(l_nodeName, l_nodeList)
   METHOD searchNodeList_2_String_BasicArrayList(l_nodeName, l_nodeList)
   METHOD searchNodeList_2(a1, a2)
ENDCLASS

CREATE CLASS DomHelper_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION DomHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DomHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DomHelper_jstatics
    ::f_instance := DomHelper():jinit_DomHelper_0()
   RETURN Self

METHOD initFields_DomHelper() CLASS DomHelper
   DomHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS DomHelper_jstatics
        RETURN DomHelper_jcls():f_instance

    
METHOD jinit_DomHelper_0() CLASS DomHelper
   ::JObject:jinit_JObject_0()
   ::initFields_DomHelper()
   RETURN Self

    
METHOD createDocument_0() CLASS DomHelper
   LOCAL l_factory, l_builder, l_document, jvrv, jvx := "", jvcN68925, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_factory := DocumentBuilderFactory_jcls():newInstance_0()
            l_builder := l_factory:newDocumentBuilder_0()
            l_document := l_builder:newDocument_0()
            jvrv := l_document
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68925
            IF ValType( jvcN68925 ) != "C"
                jvcN68925 := JR_Caught( jvcN68925 )
                IF JR_InstanceOf( jvcN68925, "Exception" )
                l_e := jvcN68925
            RETURN NIL
                ELSE
                    Break( jvcN68925 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD createDocument_1(l_xmlFile) CLASS DomHelper
   LOCAL l_factory, l_builder, l_document, jvrv, jvx := "", jvcN69146, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_factory := DocumentBuilderFactory_jcls():newInstance_0()
            l_builder := l_factory:newDocumentBuilder_0()
            l_document := l_builder:parse_1( l_xmlFile )
            jvrv := l_document
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69146
            IF ValType( jvcN69146 ) != "C"
                jvcN69146 := JR_Caught( jvcN69146 )
                IF JR_InstanceOf( jvcN69146, "Exception" )
                l_e := jvcN69146
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN69146 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toString_1(l_document) CLASS DomHelper
   LOCAL l_domSource, l_byteArrayOutputStream, l_streamResult, l_copyTransformerFactory, l_copyTransformer, jvrv, jvx := "", jvcN69414, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_domSource := DOMSource():jinit_DOMSource_1( l_document )
            l_byteArrayOutputStream := ByteArrayOutputStream():jinit_ByteArrayOutputStream_0()
            l_streamResult := StreamResult():jinit_StreamResult_1( l_byteArrayOutputStream )
            l_copyTransformerFactory := TransformerFactory_jcls():newInstance_0()
            l_copyTransformer := l_copyTransformerFactory:newTransformer_0()
            l_copyTransformer:transform_2( l_domSource, l_streamResult )
            jvrv := l_byteArrayOutputStream:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69414
            IF ValType( jvcN69414 ) != "C"
                jvcN69414 := JR_Caught( jvcN69414 )
                IF JR_InstanceOf( jvcN69414, "Exception" )
                l_e := jvcN69414
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN69414 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD save_2(l_file, l_document) CLASS DomHelper
   LOCAL l_copyTransformerFactory, l_copyTransformer, l_domSource, l_streamResult, jvcN69814, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_copyTransformerFactory := TransformerFactory_jcls():newInstance_0()
            l_copyTransformer := l_copyTransformerFactory:newTransformer_0()
            l_domSource := DOMSource():jinit_DOMSource_1( l_document )
            l_file:createNewFile_0()
            l_streamResult := StreamResult():jinit_StreamResult_1( l_file )
            l_copyTransformer:transform_2( l_domSource, l_streamResult )
        RECOVER USING jvcN69814
            IF ValType( jvcN69814 ) != "C"
                jvcN69814 := JR_Caught( jvcN69814 )
                IF JR_InstanceOf( jvcN69814, "Exception" )
                l_e := jvcN69814
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN69814 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getChildNodeList_2(l_nodeName, l_nodeList) CLASS DomHelper
   LOCAL l_numberOfNodes, l_index, jvforN70226, l_node
        l_numberOfNodes := l_nodeList:getLength_0()
        l_index := 0
        jvforN70226 := .T.
        DO WHILE IIF( jvforN70226, ( jvforN70226 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_numberOfNodes ) )
            l_node := l_nodeList:item_1( l_index )
            IF ( l_node:getNodeName_0():compareTo_1( l_nodeName ) == 0 )
                RETURN l_node:getChildNodes_0()
            ENDIF
        ENDDO
        Break( JR_Throwable( Exception():jinit_Exception_1( ( l_nodeName + e" Node Not Found" ) ) ) )

    
METHOD getChildrenWithoutTextNodes_2(l_nodeName, l_nodeList) CLASS DomHelper
   LOCAL l_list, l_childNodeList, l_numberOfChildren, l_index, jvforN70679, l_node
        l_list := BasicArrayListD():jinit_BasicArrayListD_0()
        l_childNodeList := ::getChildNodeList_2( l_nodeName, l_nodeList )
        l_numberOfChildren := l_childNodeList:getLength_0()
        l_index := 0
        jvforN70679 := .T.
        DO WHILE IIF( jvforN70679, ( jvforN70679 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_numberOfChildren ) )
            l_node := l_childNodeList:item_1( l_index )
            IF ( ! JR_Eq( l_node:getNodeType_0(), Node_jcls():f_TEXT_NODE ) )
                l_list:add_1( l_node )
            ENDIF
        ENDDO
        RETURN l_list

    
METHOD getWithoutTextNodes_1(l_nodeList) CLASS DomHelper
   LOCAL l_list, l_numberOfChildren, l_index, jvforN71055, l_node
        l_list := BasicArrayListD():jinit_BasicArrayListD_0()
        l_numberOfChildren := l_nodeList:getLength_0()
        l_index := 0
        jvforN71055 := .T.
        DO WHILE IIF( jvforN71055, ( jvforN71055 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_numberOfChildren ) )
            l_node := l_nodeList:item_1( l_index )
            IF ( ! JR_Eq( l_node:getNodeType_0(), Node_jcls():f_TEXT_NODE ) )
                l_list:add_1( l_node )
            ENDIF
        ENDDO
        RETURN l_list

    
METHOD searchNodeList_2_String_NodeList(l_nodeName, l_nodeList) CLASS DomHelper
   LOCAL l_numberOfNodes, l_index, jvforN71375, l_node
        l_numberOfNodes := l_nodeList:getLength_0()
        l_index := 0
        jvforN71375 := .T.
        DO WHILE IIF( jvforN71375, ( jvforN71375 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_numberOfNodes ) )
            l_node := l_nodeList:item_1( l_index )
            Self:f_logUtil:putF_3( ( e"NodeName: " + JR_Str( l_node:getNodeName_0() ) ), Self, e"searchNodeList" )
            IF ( l_node:getNodeName_0():compareTo_1( l_nodeName ) == 0 )
                RETURN l_node
            ENDIF
        ENDDO
        Break( JR_Throwable( Exception():jinit_Exception_1( ( l_nodeName + e" Node Not Found in search" ) ) ) )

    
METHOD searchNodeList_2_String_BasicArrayList(l_nodeName, l_nodeList) CLASS DomHelper
   LOCAL l_numberOfNodes, l_index, jvforN71782, l_node
        l_numberOfNodes := l_nodeList:size_0()
        l_index := 0
        jvforN71782 := .T.
        DO WHILE IIF( jvforN71782, ( jvforN71782 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_numberOfNodes ) )
            l_node := l_nodeList:get_1( l_index )
            Self:f_logUtil:putF_3( ( e"NodeName: " + JR_Str( l_node:getNodeName_0() ) ), Self, e"searchNodeList" )
            IF ( l_node:getNodeName_0():compareTo_1( l_nodeName ) == 0 )
                RETURN l_node
            ENDIF
        ENDDO
        Break( JR_Throwable( Exception():jinit_Exception_1( ( l_nodeName + e" Node Not Found in search" ) ) ) )


METHOD searchNodeList_2(a1, a2) CLASS DomHelper
    IF JR_IsStr(a1) .AND. JR_IsA(a2, "NodeList")
        RETURN ::searchNodeList_2_String_NodeList(a1, a2)
    ENDIF
    IF JR_IsStr(a1) .AND. JR_IsA(a2, "BasicArrayList")
        RETURN ::searchNodeList_2_String_BasicArrayList(a1, a2)
    ENDIF
    RETURN ::searchNodeList_2_String_NodeList(a1, a2)


