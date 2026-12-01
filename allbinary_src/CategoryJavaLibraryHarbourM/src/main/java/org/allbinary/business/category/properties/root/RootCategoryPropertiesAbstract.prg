// Generated Code Do Not Modify
// package org.allbinary.business.category.properties.root
#include "hbclass.ch"

CREATE CLASS RootCategoryPropertiesAbstract INHERIT JObject
   VAR f_category
   VAR f_fileName
   MESSAGE initFields_RootCategoryPropertiesAbstract METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_RootCategoryPropertiesAbstract_0 METHOD jm2()
   METHOD getKey_0()
   METHOD getValue_0()
   METHOD setValue_1(l_value)
   METHOD setRootFilePath_1_AbPath(l_value)
   METHOD setRootFilePath_1_String(l_value)
   METHOD getRootFilePath_0()
   METHOD isRealRoot_0()
   METHOD isRoot_0()
   METHOD getWebAppPath_1(l_categoryHierarchyInterface)
   METHOD getPath_1(l_categoryHierarchyInterface)
   METHOD getFileName_0()
   METHOD isValid_0()
   METHOD toHashMap_0()
   METHOD toVector_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD validationInfo_0()
   METHOD setRootFilePath_1(a1)
ENDCLASS

CREATE CLASS RootCategoryPropertiesAbstract_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RootCategoryPropertiesAbstract_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RootCategoryPropertiesAbstract_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RootCategoryPropertiesAbstract_jstatics
   RETURN Self

METHOD jm1() CLASS RootCategoryPropertiesAbstract
   RootCategoryPropertiesAbstract_jcls()
    ::f_category := CategoryData_jcls():getInstance_0():f_ROOTCATEGORY
    ::f_fileName := ( ( Self:f_category + AbPathData_jcls():getInstance_0():f_EXTENSION_SEP ) + CategoryData_jcls():getInstance_0():f_UNCRYPTED_EXTENSION )
   RETURN Self

METHOD jifaces() CLASS RootCategoryPropertiesAbstract
   RETURN " RootCategoryPropertiesInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS RootCategoryPropertiesAbstract
   ::JObject:jinit_JObject_0()
   ::initFields_RootCategoryPropertiesAbstract()
   RETURN Self

    
METHOD getKey_0() CLASS RootCategoryPropertiesAbstract
        RETURN ::getValue_0()

    
METHOD getValue_0() CLASS RootCategoryPropertiesAbstract
        RETURN Self:f_category

    
METHOD setValue_1(l_value) CLASS RootCategoryPropertiesAbstract
        Break( JR_Throwable( Exception():jinit_Exception_1( e"No Value Allowed" ) ) )

    
METHOD setRootFilePath_1_AbPath(l_value) CLASS RootCategoryPropertiesAbstract
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD setRootFilePath_1_String(l_value) CLASS RootCategoryPropertiesAbstract
        Break( JR_Throwable( Exception():jinit_Exception_1( e"No Value Allowed" ) ) )

    
METHOD getRootFilePath_0() CLASS RootCategoryPropertiesAbstract
        Break( JR_Throwable( Exception():jinit_Exception_1( e"No Value Allowed" ) ) )

    
METHOD isRealRoot_0() CLASS RootCategoryPropertiesAbstract
        Break( JR_Throwable( Exception():jinit_Exception_1( e"No A Real Root" ) ) )

    
METHOD isRoot_0() CLASS RootCategoryPropertiesAbstract
        Break( JR_Throwable( Exception():jinit_Exception_1( e"Root but not implemented" ) ) )

    
METHOD getWebAppPath_1(l_categoryHierarchyInterface) CLASS RootCategoryPropertiesAbstract
        Break( JR_Throwable( Exception():jinit_Exception_1( e"Not Root" ) ) )

    
METHOD getPath_1(l_categoryHierarchyInterface) CLASS RootCategoryPropertiesAbstract
        RETURN AbPath_jcls():createAbPath_0()

    
METHOD getFileName_0() CLASS RootCategoryPropertiesAbstract
        RETURN Self:f_fileName

    
METHOD isValid_0() CLASS RootCategoryPropertiesAbstract
        RETURN .T.

    
METHOD toHashMap_0() CLASS RootCategoryPropertiesAbstract
   LOCAL l_categoryHashMap
        l_categoryHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_categoryHashMap:put_2( CategoryData_jcls():getInstance_0():f_NAME, Self:f_category )
        RETURN l_categoryHashMap

    
METHOD toVector_0() CLASS RootCategoryPropertiesAbstract
   LOCAL l_categoryVector
        l_categoryVector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_categoryVector:add_1( Self:f_category )
        RETURN l_categoryVector

    
METHOD toValidationInfoDoc_0() CLASS RootCategoryPropertiesAbstract
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS RootCategoryPropertiesAbstract
        RETURN NIL

    
METHOD validationInfo_0() CLASS RootCategoryPropertiesAbstract
        RETURN NIL


METHOD setRootFilePath_1(a1) CLASS RootCategoryPropertiesAbstract
    IF JR_IsStr(a1)
        RETURN ::setRootFilePath_1_String(a1)
    ENDIF
    IF JR_IsA(a1, "AbPath")
        RETURN ::setRootFilePath_1_AbPath(a1)
    ENDIF
    RETURN ::setRootFilePath_1_String(a1)


