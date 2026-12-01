// Generated Code Do Not Modify
// package org.allbinary.data.tree.category
#include "hbclass.ch"

CREATE CLASS CategoryModifierTree INHERIT CategoryPrivateTree
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_directory
   METHOD initFields_CategoryModifierTree()
   METHOD jifaces()
   METHOD jinit_CategoryModifierTree_1(l_categoryFactoryInterface)
   METHOD insert_2(l_parentCategoryInterface, l_newChildCategoryInterface)
   METHOD delete_2(l_parentCategoryInterface, l_existingChildCategoryInterface)
ENDCLASS

CREATE CLASS CategoryModifierTree_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CategoryModifierTree_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CategoryModifierTree_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CategoryModifierTree_jstatics
   RETURN Self

METHOD initFields_CategoryModifierTree() CLASS CategoryModifierTree
   CategoryModifierTree_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_directory := JDirectory_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS CategoryModifierTree
   RETURN " CategoryModifierTreeInterface " + ::CategoryPrivateTree:jifaces()

    
METHOD jinit_CategoryModifierTree_1(l_categoryFactoryInterface) CLASS CategoryModifierTree
        ::CategoryPrivateTree:jinit_CategoryPrivateTree_1( l_categoryFactoryInterface )
        ::initFields_CategoryModifierTree()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_CATEGORY )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"CategoryModifierTree(CategoryFactoryInterface categoryFactoryInterface)" )
        ENDIF
   RETURN Self

    
METHOD insert_2(l_parentCategoryInterface, l_newChildCategoryInterface) CLASS CategoryModifierTree
   LOCAL l_directoryToBeCreatedAbPath, jvcN69752, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_CATEGORY )
                Self:f_logUtil:putF_3( e"Inserting", Self, e"insert()" )
            ENDIF
            IF l_parentCategoryInterface:isValid_0():booleanValue_0()
                l_parentCategoryInterface:addChild_1( l_newChildCategoryInterface )
                l_directoryToBeCreatedAbPath := AbPath():jinit_AbPath_2( ( l_newChildCategoryInterface:getRootFilePath_0():toString_0() + l_newChildCategoryInterface:getPath_0():toString_0() ), StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
                Self:f_directory:create_1( l_directoryToBeCreatedAbPath )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_CATEGORY )
                    Self:f_logUtil:putF_3( e"Saving", Self, e"insert()" )
                ENDIF
                ::save_1( l_parentCategoryInterface )
                ::save_1( l_newChildCategoryInterface )
            ELSE
                Break( JR_Throwable( Exception():jinit_Exception_1( e"Will Not Add Null Category" ) ) )
            ENDIF
        RECOVER USING jvcN69752
            IF ValType( jvcN69752 ) != "C"
                jvcN69752 := JR_Caught( jvcN69752 )
                IF JR_InstanceOf( jvcN69752, "Exception" )
                l_e := jvcN69752
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"insert", l_e )
            ENDIF
                ELSE
                    Break( jvcN69752 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD delete_2(l_parentCategoryInterface, l_existingChildCategoryInterface) CLASS CategoryModifierTree
   LOCAL l_directoryToBeDeletedAbPath, jvcN70483, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF l_parentCategoryInterface:isValid_0():booleanValue_0()
                l_parentCategoryInterface:addChild_1( l_existingChildCategoryInterface )
                l_directoryToBeDeletedAbPath := AbPath():jinit_AbPath_2( ( l_existingChildCategoryInterface:getRootFilePath_0():toString_0() + l_existingChildCategoryInterface:getPath_0():toString_0() ), StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
                ::delete_1( l_existingChildCategoryInterface )
                l_parentCategoryInterface:removeChild_1( l_existingChildCategoryInterface )
                ::save_1( l_parentCategoryInterface )
                Self:f_directory:remove_1( l_directoryToBeDeletedAbPath )
            ELSE
                Break( JR_Throwable( Exception():jinit_Exception_1( e"Will Not Add Null Category" ) ) )
            ENDIF
        RECOVER USING jvcN70483
            IF ValType( jvcN70483 ) != "C"
                jvcN70483 := JR_Caught( jvcN70483 )
                IF JR_InstanceOf( jvcN70483, "Exception" )
                l_e := jvcN70483
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, Self:f_commonStrings:f_delete_0, l_e )
            ENDIF
                ELSE
                    Break( jvcN70483 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



