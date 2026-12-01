// Generated Code Do Not Modify
// package org.allbinary.data.tree.category
#include "hbclass.ch"

CREATE CLASS CategoryLoader INHERIT CategoryModifierTree
   VAR f_logUtil
   METHOD initFields_CategoryLoader()
   METHOD jifaces()
   METHOD jinit_CategoryLoader_1(l_categoryFactoryInterface)
   METHOD getDoc_1(l_categoryInterface)
   METHOD get_1_CategoryInterface(l_categoryInterface)
   METHOD get_1_Document(l_document)
   METHOD getAll_1_CategoryInterface(l_categoryInterface)
   METHOD getAll_1_Document(l_document)
   METHOD getAll_2(l_parentCategoryInterface, l_categoryNodeList)
   METHOD addProperties_2(l_loadedCategoryInterface, l_categoryNodeList)
   METHOD get_1(a1)
   METHOD getAll_1(a1)
ENDCLASS

CREATE CLASS CategoryLoader_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CategoryLoader_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CategoryLoader_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CategoryLoader_jstatics
   RETURN Self

METHOD initFields_CategoryLoader() CLASS CategoryLoader
   CategoryLoader_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS CategoryLoader
   RETURN " CategoryLoaderInterface " + ::CategoryModifierTree:jifaces()

    
METHOD jinit_CategoryLoader_1(l_categoryFactoryInterface) CLASS CategoryLoader
        ::CategoryModifierTree:jinit_CategoryModifierTree_1( l_categoryFactoryInterface )
        ::initFields_CategoryLoader()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_CATEGORY )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"CategoryLoader(CategoryFactoryInterface categoryFactoryInterface)" )
        ENDIF
   RETURN Self

    
METHOD getDoc_1(l_categoryInterface) CLASS CategoryLoader
   LOCAL l_rootAbFile, l_fileAbPath, l_cryptFileReader, l_document, jvrv, jvx := "", jvcN71823, l_e, jvcN72455, l_e2
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( l_categoryInterface:getProperties_0():getPath_1( l_categoryInterface:getHierarchy_0() ) != NIL )
                IF ( l_categoryInterface:getHierarchy_0():getLevel_0() == 1 )
                    l_rootAbFile := AbFile_jcls():createAbFileFromAbPath_1( l_categoryInterface:getRootFilePath_0() )
                    IF ( ! l_rootAbFile:isDirectory_0() )
                        l_rootAbFile:mkdirs_0()
                        IF ( ! l_rootAbFile:isDirectory_0() )
                            Break( JR_Throwable( Exception():jinit_Exception_1( e"Could Not Create Directory" ) ) )
                        ENDIF
                        ::save_1( l_categoryInterface )
                    ENDIF
                ENDIF
                l_fileAbPath := l_categoryInterface:getFilePath_0()
                l_cryptFileReader := CryptFileReader():jinit_CryptFileReader_2( CategoryData_jcls():getInstance_0():f_UNCRYPTED_EXTENSION, CategoryData_jcls():getInstance_0():f_ENCRYPTED_EXTENSION )
                l_document := DomDocumentHelper_jcls():create_1( l_cryptFileReader:get_1( l_fileAbPath ) )
                jvrv := l_document
                jvx := "r"
                Break( JR_Esc() )
            ELSE
                Break( JR_Throwable( Exception():jinit_Exception_1( e"Null Category" ) ) )
            ENDIF
        RECOVER USING jvcN71823
            IF ValType( jvcN71823 ) != "C"
                jvcN71823 := JR_Caught( jvcN71823 )
                IF JR_InstanceOf( jvcN71823, "Exception" )
                l_e := jvcN71823
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                BEGIN SEQUENCE WITH {| e | Break( e ) }
                    l_categoryInterface:log_0()
                RECOVER USING jvcN72455
                    IF ValType( jvcN72455 ) != "C"
                        jvcN72455 := JR_Caught( jvcN72455 )
                        IF JR_InstanceOf( jvcN72455, "Exception" )
                        l_e2 := jvcN72455
                    Self:f_logUtil:put_4( e"Could Not Log Category", Self, e"getDoc", l_e )
                        ELSE
                            Break( jvcN72455 )
                        ENDIF
                    ENDIF
                END SEQUENCE
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"getDoc", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN71823 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD get_1_CategoryInterface(l_categoryInterface) CLASS CategoryLoader
   LOCAL l_document, l_categoryNode, jvrv, jvx := "", jvcN72713, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_document := ::getDoc_1( l_categoryInterface )
            l_categoryNode := DomSearchHelper_jcls():getNode_2( CategoryData_jcls():getInstance_0():f_NAME, l_document:getChildNodes_0() )
            jvrv := ::addProperties_2( l_categoryInterface, l_categoryNode:getChildNodes_0() )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72713
            IF ValType( jvcN72713 ) != "C"
                jvcN72713 := JR_Caught( jvcN72713 )
                IF JR_InstanceOf( jvcN72713, "Exception" )
                l_e := jvcN72713
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, Self:f_commonStrings:f_GET, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN72713 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD get_1_Document(l_document) CLASS CategoryLoader
   LOCAL l_categoryNode, l_loadedCategoryInterface, jvrv, jvx := "", jvcN73135, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_categoryNode := DomSearchHelper_jcls():getNode_2( CategoryData_jcls():getInstance_0():f_NAME, l_document:getChildNodes_0() )
            l_loadedCategoryInterface := Self:f_categoryFactoryInterface:getRootInstanceFromNode_1( l_categoryNode )
            jvrv := ::addProperties_2( l_loadedCategoryInterface, l_categoryNode:getChildNodes_0() )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73135
            IF ValType( jvcN73135 ) != "C"
                jvcN73135 := JR_Caught( jvcN73135 )
                IF JR_InstanceOf( jvcN73135, "Exception" )
                l_e := jvcN73135
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, Self:f_commonStrings:f_GET, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN73135 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getAll_1_CategoryInterface(l_categoryInterface) CLASS CategoryLoader
   LOCAL l_document, jvrv, jvx := "", jvcN73565, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_document := ::getDoc_1( l_categoryInterface )
            jvrv := ::getAll_1( l_document )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73565
            IF ValType( jvcN73565 ) != "C"
                jvcN73565 := JR_Caught( jvcN73565 )
                IF JR_InstanceOf( jvcN73565, "Exception" )
                l_e := jvcN73565
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, Self:f_commonStrings:f_GET, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN73565 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getAll_1_Document(l_document) CLASS CategoryLoader
   LOCAL l_categoryNode, l_loadedCategoryInterface, jvrv, jvx := "", jvcN73885, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_categoryNode := DomSearchHelper_jcls():getNode_2( CategoryData_jcls():getInstance_0():f_NAME, l_document:getChildNodes_0() )
            l_loadedCategoryInterface := Self:f_categoryFactoryInterface:getRootInstanceFromNode_1( l_categoryNode )
            jvrv := ::addProperties_2( l_loadedCategoryInterface, l_categoryNode:getChildNodes_0() )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73885
            IF ValType( jvcN73885 ) != "C"
                jvcN73885 := JR_Caught( jvcN73885 )
                IF JR_InstanceOf( jvcN73885, "Exception" )
                l_e := jvcN73885
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, Self:f_commonStrings:f_GET, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN73885 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getAll_2(l_parentCategoryInterface, l_categoryNodeList) CLASS CategoryLoader
   LOCAL l_index, jvforN74347, l_categoryNode, l_categoryInterface, jvrv, jvx := "", jvcN74315, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( l_categoryNodeList != NIL )
                l_index := 0
                jvforN74347 := .T.
                DO WHILE IIF( jvforN74347, ( jvforN74347 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_categoryNodeList:getLength_0() ) )
                    l_categoryNode := l_categoryNodeList:item_1( l_index )
                    IF ( ( l_categoryNode != NIL ) .AND. ( l_categoryNode:getNodeName_0():compareTo_1( CategoryData_jcls():getInstance_0():f_NAME ) == 0 ) )
                        l_categoryInterface := Self:f_categoryFactoryInterface:getInstance_3( l_parentCategoryInterface:getHierarchy_0():getRoot_0(), l_parentCategoryInterface, l_categoryNode )
                        l_parentCategoryInterface:addChild_1( l_categoryInterface )
                    ENDIF
                ENDDO
            ENDIF
            jvrv := l_parentCategoryInterface
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN74315
            IF ValType( jvcN74315 ) != "C"
                jvcN74315 := JR_Caught( jvcN74315 )
                IF JR_InstanceOf( jvcN74315, "Exception" )
                l_e := jvcN74315
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, Self:f_commonStrings:f_GET, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN74315 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD addProperties_2(l_loadedCategoryInterface, l_categoryNodeList) CLASS CategoryLoader
   LOCAL l_index, jvforN75004, l_categoryNode, l_categoryPropertiesInterface, jvrv, jvx := "", jvcN74972, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( l_categoryNodeList != NIL )
                l_index := 0
                jvforN75004 := .T.
                DO WHILE IIF( jvforN75004, ( jvforN75004 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_categoryNodeList:getLength_0() ) )
                    l_categoryNode := l_categoryNodeList:item_1( l_index )
                    IF ( ( l_categoryNode != NIL ) .AND. ( l_categoryNode:getNodeName_0():compareTo_1( CategoryData_jcls():getInstance_0():f_NAME ) == 0 ) )
                        l_categoryPropertiesInterface := CategoryProperties():jinit_CategoryProperties_1( l_categoryNode )
                        l_loadedCategoryInterface:addChildProperty_1( l_categoryPropertiesInterface )
                    ENDIF
                ENDDO
            ENDIF
            jvrv := l_loadedCategoryInterface
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN74972
            IF ValType( jvcN74972 ) != "C"
                jvcN74972 := JR_Caught( jvcN74972 )
                IF JR_InstanceOf( jvcN74972, "Exception" )
                l_e := jvcN74972
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, Self:f_commonStrings:f_GET, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN74972 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL


METHOD get_1(a1) CLASS CategoryLoader
    IF JR_IsA(a1, "CategoryInterface")
        RETURN ::get_1_CategoryInterface(a1)
    ENDIF
    IF JR_IsA(a1, "Document")
        RETURN ::get_1_Document(a1)
    ENDIF
    RETURN ::get_1_CategoryInterface(a1)

METHOD getAll_1(a1) CLASS CategoryLoader
    IF JR_IsA(a1, "CategoryInterface")
        RETURN ::getAll_1_CategoryInterface(a1)
    ENDIF
    IF JR_IsA(a1, "Document")
        RETURN ::getAll_1_Document(a1)
    ENDIF
    RETURN ::getAll_1_CategoryInterface(a1)


