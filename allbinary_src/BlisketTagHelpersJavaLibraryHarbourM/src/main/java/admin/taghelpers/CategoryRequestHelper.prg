// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS CategoryRequestHelper INHERIT ModifyTable
   VAR f_logUtil
   VAR f_pageContext
   VAR f_hashMap
   VAR f_request
   VAR f_categoryLoaderInterface
   VAR f_categoryInterface
   VAR f_childCategoryInterface
   VAR f_transformInfoInterface
   METHOD initFields_CategoryRequestHelper()
   METHOD jinit_CategoryRequestHelper_2(l_hashMap, l_pageContext)
   METHOD getXmlData_0()
   METHOD setCategoryLoader_1(l_requestNode)
   METHOD insert_0()
   METHOD delete_0()
   METHOD viewCategory_0()
   METHOD viewCategories_0()
   METHOD update_0()
ENDCLASS

CREATE CLASS CategoryRequestHelper_jstatics
   VAR f_categoryRequest
   METHOD jclinit()
ENDCLASS

FUNCTION CategoryRequestHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CategoryRequestHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CategoryRequestHelper_jstatics
    ::f_categoryRequest := StringMaker():jinit_StringMaker_0():append_1( e"<" ):append_1( CategoryData_jcls():getInstance_0():f_REQUEST ):append_1( e">" ):toString_0()
   RETURN Self

METHOD initFields_CategoryRequestHelper() CLASS CategoryRequestHelper
   CategoryRequestHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_CategoryRequestHelper_2(l_hashMap, l_pageContext) CLASS CategoryRequestHelper
   LOCAL jvcN73340, l_e
   ::ModifyTable:jinit_ModifyTable_0()
   ::initFields_CategoryRequestHelper()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_request := l_pageContext:getRequest_0()
            Self:f_pageContext := l_pageContext
            Self:f_hashMap := l_hashMap
            ::getXmlData_0()
        RECOVER USING jvcN73340
            IF ValType( jvcN73340 ) != "C"
                jvcN73340 := JR_Caught( jvcN73340 )
                IF JR_InstanceOf( jvcN73340, "Exception" )
                l_e := jvcN73340
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"CategoryRequestHelper()", l_e )
            ENDIF
                ELSE
                    Break( jvcN73340 )
                ENDIF
            ENDIF
        END SEQUENCE
   RETURN Self

    
METHOD getXmlData_0() CLASS CategoryRequestHelper
   LOCAL l_map, l_categoryData, l_keys, l_keyArray, l_size, l_xmlRequest, l_index, l_document, l_requestNode, l_parentCategoryNode, l_categoryNode, l_childCategoryNode, jvcN73806, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_map := Self:f_request:getParameterMap_0()
            l_categoryData := CategoryData_jcls():getInstance_0()
            l_keys := l_map:keySet_0()
            l_keyArray := l_keys:toArray_0()
            l_size := Len( l_keyArray )
            IF ( l_size > 0 )
                l_xmlRequest := l_keyArray[ 1 ]
                l_index := 1
                DO WHILE ( ( l_index < l_size ) .AND. ( ! l_xmlRequest:startsWith_1( CategoryRequestHelper_jcls():f_categoryRequest ) ) )
                    l_xmlRequest := l_keyArray[ l_index + 1 ]
                    IF l_xmlRequest:startsWith_1( CategoryRequestHelper_jcls():f_categoryRequest )
                        EXIT
                    ENDIF
                ENDDO
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPER )
                    Self:f_logUtil:putF_3( l_xmlRequest, Self, e"getXmlData()" )
                ENDIF
                l_document := DomDocumentHelper_jcls():create_1( l_xmlRequest )
                l_requestNode := DomSearchHelper_jcls():getNode_2( l_categoryData:f_REQUEST, l_document:getChildNodes_0() )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPER )
                    Self:f_logUtil:putF_3( XmlDocumentHelper_jcls():toString_1( l_document ), Self, e"getXmlData()" )
                ENDIF
                ::setCategoryLoader_1( l_requestNode )
                l_parentCategoryNode := DomSearchHelper_jcls():getNode_2( l_categoryData:f_PARENT, l_requestNode:getChildNodes_0() )
                l_categoryNode := DomSearchHelper_jcls():getNode_2( l_categoryData:f_NAME, l_parentCategoryNode:getChildNodes_0() )
                Self:f_categoryInterface := StoreCategoryFactory():jinit_StoreCategoryFactory_1( Self:f_transformInfoInterface ):getRootInstanceFromNode_1( l_categoryNode )
                Self:f_categoryInterface := Self:f_categoryLoaderInterface:get_1( Self:f_categoryInterface )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPER )
                    Self:f_categoryInterface:log_0()
                    Self:f_logUtil:putF_3( e"Loaded Parent Category", Self, e"getXmlData()" )
                ENDIF
                l_childCategoryNode := DomSearchHelper_jcls():getNodeNoThrow_2( l_categoryData:f_NAME, l_requestNode:getChildNodes_0() )
                IF ( l_childCategoryNode != NIL )
                    IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPER )
                        Self:f_logUtil:putF_3( e"Loading Child Category", Self, e"getXmlData()" )
                    ENDIF
                    Self:f_childCategoryInterface := StoreCategoryFactory():jinit_StoreCategoryFactory_1( Self:f_transformInfoInterface ):getInstance_1( l_childCategoryNode )
                    IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPER )
                        Self:f_childCategoryInterface:log_0()
                        Self:f_logUtil:putF_3( e"Loaded Child Category", Self, e"getXmlData()" )
                    ENDIF
                ELSE
                    Self:f_childCategoryInterface := Self:f_categoryInterface
                ENDIF
            ENDIF
        RECOVER USING jvcN73806
            IF ValType( jvcN73806 ) != "C"
                jvcN73806 := JR_Caught( jvcN73806 )
                IF JR_InstanceOf( jvcN73806, "Exception" )
                l_e := jvcN73806
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( ::f_commonStrings:f_EXCEPTION, Self, e"getXmlData()", l_e )
            ENDIF
                ELSE
                    Break( jvcN73806 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD setCategoryLoader_1(l_requestNode) CLASS CategoryRequestHelper
   LOCAL l_storeNameNode, l_storeName, l_storeFrontInterface, l_storeCategoryFactory
        l_storeNameNode := DomSearchHelper_jcls():getNode_2( StoreFrontData_jcls():getInstance_0():f_NAME, l_requestNode:getChildNodes_0() )
        IF ( l_storeNameNode != NIL )
            l_storeName := DomNodeHelper_jcls():getTextNodeValue_1( l_storeNameNode )
            IF ( l_storeName != NIL )
                l_storeFrontInterface := StoreFrontFactory_jcls():getInstance_1( l_storeName )
                Self:f_transformInfoInterface := TransformInfoBasic():jinit_TransformInfoBasic_3( l_storeFrontInterface, Self:f_hashMap, Self:f_pageContext )
                IF ( Self:f_transformInfoInterface == NIL )
                    Break( JR_Throwable( Exception():jinit_Exception_1( e"TransformInfo null" ) ) )
                ENDIF
                l_storeCategoryFactory := StoreCategoryFactory():jinit_StoreCategoryFactory_1( Self:f_transformInfoInterface )
                Self:f_categoryLoaderInterface := CategoryLoaderFactory_jcls():getInstance_1( l_storeCategoryFactory )
            ELSE
                Break( JR_Throwable( Exception():jinit_Exception_1( ( e"Store Name Error: " + l_storeName ) ) ) )
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD insert_0() CLASS CategoryRequestHelper
   LOCAL l_success, jvrv, jvx := "", jvcN76340, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Successfully Added the following to the Category table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( e"inserting", Self, e"insert()" )
            ENDIF
            Self:f_categoryLoaderInterface:insert_2( Self:f_categoryInterface, Self:f_childCategoryInterface )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"insert()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN76340
            IF ValType( jvcN76340 ) != "C"
                jvcN76340 := JR_Caught( jvcN76340 )
                IF JR_InstanceOf( jvcN76340, "Exception" )
                l_e := jvcN76340
            l_error := e"Failed to add item to Category"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"insert()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN76340 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD delete_0() CLASS CategoryRequestHelper
   LOCAL l_success, jvrv, jvx := "", jvcN76879, l_e, l_error, jvcN77254, l_e2
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := ( ( ( e"Successfully Removed " + CategoryData_jcls():getInstance_0():f_NAME ) + e"=" ) + JR_Str( Self:f_childCategoryInterface:getPath_0() ) )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( e"Deleting", Self, e"delete()" )
            ENDIF
            Self:f_categoryLoaderInterface:delete_2( Self:f_categoryInterface, Self:f_childCategoryInterface )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"delete()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN76879
            IF ValType( jvcN76879 ) != "C"
                jvcN76879 := JR_Caught( jvcN76879 )
                IF JR_InstanceOf( jvcN76879, "Exception" )
                l_e := jvcN76879
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_error := ( e"Failed to remove category: " + JR_Str( Self:f_childCategoryInterface:getPath_0() ) )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                    Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"delete()", l_e )
                ENDIF
                jvrv := l_error
                jvx := "r"
                Break( JR_Esc() )
            RECOVER USING jvcN77254
                IF ValType( jvcN77254 ) != "C"
                    jvcN77254 := JR_Caught( jvcN77254 )
                    IF JR_InstanceOf( jvcN77254, "Exception" )
                    l_e2 := jvcN77254
                l_error := e"Failed to remove category and show the path of the failed category"
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                    Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"delete()", l_e2 )
                ENDIF
                RETURN l_error
                    ELSE
                        Break( jvcN77254 )
                    ENDIF
                ENDIF
            END SEQUENCE
            IF jvx == "r"
                RETURN jvrv
            ENDIF
                ELSE
                    Break( jvcN76879 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD viewCategory_0() CLASS CategoryRequestHelper
   LOCAL l_document, l_xmlString, jvrv, jvx := "", jvcN77703, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_document := CategoryComponent():jinit_CategoryComponent_1( Self:f_childCategoryInterface ):toXmlDoc_0()
            l_xmlString := XmlDocumentHelper_jcls():toString_1( l_document )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_xmlString, Self, e"viewCategory()" )
            ENDIF
            jvrv := l_xmlString
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN77703
            IF ValType( jvcN77703 ) != "C"
                jvcN77703 := JR_Caught( jvcN77703 )
                IF JR_InstanceOf( jvcN77703, "Exception" )
                l_e := jvcN77703
            l_error := e"Failed to get Category"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"viewCategory()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN77703 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD viewCategories_0() CLASS CategoryRequestHelper
   LOCAL l_success, jvrv, jvx := "", jvcN78171, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"viewCategories()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN78171
            IF ValType( jvcN78171 ) != "C"
                jvcN78171 := JR_Caught( jvcN78171 )
                IF JR_InstanceOf( jvcN78171, "Exception" )
                l_e := jvcN78171
            l_error := e"Failed to view Categories table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"viewCategories()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN78171 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD update_0() CLASS CategoryRequestHelper
   LOCAL l_success, jvrv, jvx := "", jvcN78579, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"New Item Successfully added"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"update()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN78579
            IF ValType( jvcN78579 ) != "C"
                jvcN78579 := JR_Caught( jvcN78579 )
                IF JR_InstanceOf( jvcN78579, "Exception" )
                l_e := jvcN78579
            l_error := e"Failed to add Item"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"update()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN78579 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



