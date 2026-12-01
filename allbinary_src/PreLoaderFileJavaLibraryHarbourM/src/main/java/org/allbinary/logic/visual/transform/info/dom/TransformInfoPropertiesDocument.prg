// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info.dom
#include "hbclass.ch"

CREATE CLASS TransformInfoPropertiesDocument INHERIT JObject
   VAR f_logUtil
   VAR f_document
   MESSAGE initFields_TransformInfoPropertiesDocument METHOD jm1()
   MESSAGE jinit_TransformInfoPropertiesDocument_1 METHOD jm2(l_filePath)
   MESSAGE toTransformInfoPropertiesHashMap_0 METHOD jm3()
ENDCLASS

CREATE CLASS TransformInfoPropertiesDocument_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TransformInfoPropertiesDocument_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoPropertiesDocument_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoPropertiesDocument_jstatics
   RETURN Self

METHOD jm1() CLASS TransformInfoPropertiesDocument
   TransformInfoPropertiesDocument_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2(l_filePath) CLASS TransformInfoPropertiesDocument
   LOCAL l_xmlFile
   ::JObject:jinit_JObject_0()
   ::initFields_TransformInfoPropertiesDocument()
        l_xmlFile := AbFile_jcls():createAbFile_1( l_filePath )
        Self:f_document := DomDocumentFileHelper_jcls():createDocument_1( l_xmlFile )
   RETURN Self

    
METHOD jm3() CLASS TransformInfoPropertiesDocument
   LOCAL l_transformInfoPropertiesHashMap, l_transformInfosNode, l_transformInfosChildNodeList, l_transformInfoNodeVector, l_size, l_node, l_transformInfoProperties, l_index, jvforN71850, jvrv, jvx := "", jvcN71330, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_transformInfoPropertiesHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
            l_transformInfosNode := Self:f_document:getElementsByTagName_1( TransformInfosData_jcls():getInstance_0():f_NAME ):item_1( 0 )
            l_transformInfosChildNodeList := l_transformInfosNode:getChildNodes_0()
            l_transformInfoNodeVector := DomSearchHelper_jcls():getAllNodes_2( TransformInfoData_jcls():getInstance_0():f_NAME, l_transformInfosChildNodeList )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( ( e"Size: " + JR_Str( l_transformInfoNodeVector:size_0() ) ), Self, e"toTransformInfoPropertiesHashMap()" )
            ENDIF
            l_size := l_transformInfoNodeVector:size_0()
            l_node := NIL
            l_transformInfoProperties := NIL
            l_index := 0
            jvforN71850 := .T.
            DO WHILE IIF( jvforN71850, ( jvforN71850 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_node := l_transformInfoNodeVector:get_1( l_index )
                l_transformInfoProperties := TransformInfoPropertiesFactory_jcls():getInstance_0():getInstance_1( l_node )
                l_transformInfoPropertiesHashMap:put_2( l_transformInfoProperties:getName_0(), l_transformInfoProperties )
            ENDDO
            jvrv := l_transformInfoPropertiesHashMap
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71330
            IF ValType( jvcN71330 ) != "C"
                jvcN71330 := JR_Caught( jvcN71330 )
                IF JR_InstanceOf( jvcN71330, "Exception" )
                l_e := jvcN71330
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, e"toTransformInfoPropertiesHashMap()", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN71330 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



