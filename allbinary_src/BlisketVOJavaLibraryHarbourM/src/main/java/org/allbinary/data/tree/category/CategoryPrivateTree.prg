// Generated Code Do Not Modify
// package org.allbinary.data.tree.category
#include "hbclass.ch"

CREATE CLASS CategoryPrivateTree INHERIT JObject
   VAR f_logUtil
   VAR f_categoryFactoryInterface
   METHOD initFields_CategoryPrivateTree()
   METHOD jinit_CategoryPrivateTree_1(l_categoryFactoryInterface)
   METHOD save_1(l_categoryInterface)
   METHOD delete_1(l_categoryInterface)
ENDCLASS

CREATE CLASS CategoryPrivateTree_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CategoryPrivateTree_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CategoryPrivateTree_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CategoryPrivateTree_jstatics
   RETURN Self

METHOD initFields_CategoryPrivateTree() CLASS CategoryPrivateTree
   CategoryPrivateTree_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_CategoryPrivateTree_1(l_categoryFactoryInterface) CLASS CategoryPrivateTree
   LOCAL l_commonStrings
   ::JObject:jinit_JObject_0()
   ::initFields_CategoryPrivateTree()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_CATEGORY )
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:putF_3( l_commonStrings:f_START, Self, e"CategoryPrivateTree(CategoryFactoryInterface categoryFactoryInterface)" )
        ENDIF
        Self:f_categoryFactoryInterface := l_categoryFactoryInterface
   RETURN Self

    
METHOD save_1(l_categoryInterface) CLASS CategoryPrivateTree
   LOCAL l_document, l_cryptFileWriter
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
            Self:f_logUtil:putF_3( ( e"Saving Category File: " + JR_Str( l_categoryInterface:getFilePath_0() ) ), Self, e"save()" )
        ENDIF
        l_document := CategoryComponent():jinit_CategoryComponent_1( l_categoryInterface ):toXmlDoc_0()
        l_cryptFileWriter := CryptFileWriter():jinit_CryptFileWriter_2( CategoryData_jcls():getInstance_0():f_UNCRYPTED_EXTENSION, CategoryData_jcls():getInstance_0():f_ENCRYPTED_EXTENSION )
        l_cryptFileWriter:write_2( l_categoryInterface:getFilePath_0(), l_document )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
            Self:f_logUtil:putF_3( e"end", Self, e"save()" )
        ENDIF
    RETURN NIL

    
METHOD delete_1(l_categoryInterface) CLASS CategoryPrivateTree
   LOCAL l_categoryFile
        IF l_categoryInterface:isLeaf_0()
            l_categoryFile := AbFile_jcls():createAbFileFromAbPath_1( l_categoryInterface:getFilePath_0() )
            IF l_categoryFile:delete_0()
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                    Self:f_logUtil:putF_3( ( e"Removed: " + JR_Str( l_categoryInterface:getFilePath_0() ) ), Self, e"delete(CategoryInterface)" )
                ENDIF
            ENDIF
        ELSE
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( e"Not a leaf unable to remove", Self, e"delete(CategoryInterface)" )
            ENDIF
        ENDIF
    RETURN NIL



