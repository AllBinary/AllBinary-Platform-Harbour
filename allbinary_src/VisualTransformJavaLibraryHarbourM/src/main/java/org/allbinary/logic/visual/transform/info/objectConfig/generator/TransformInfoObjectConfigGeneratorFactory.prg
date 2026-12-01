// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info.objectConfig.generator
#include "hbclass.ch"

CREATE CLASS TransformInfoObjectConfigGeneratorFactory INHERIT JObject
   VAR f_logUtil
   MESSAGE initFields_TransformInfoObjectCo_436a6aaa01 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_TransformInfoObjectConfigG_3a83443919 METHOD jm2()
   METHOD getInstance_1(l_transformInfoInterface)
ENDCLASS

CREATE CLASS TransformInfoObjectConfigGeneratorFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   MESSAGE getInstance_0 METHOD jm1()
ENDCLASS

FUNCTION TransformInfoObjectConfigGeneratorFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoObjectConfigGeneratorFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoObjectConfigGeneratorFactory_jstatics
    ::f_instance := TransformInfoObjectConfigGeneratorFactory():jinit_TransformInfoObjectConfigG_3a83443919()
   RETURN Self

METHOD jm1() CLASS TransformInfoObjectConfigGeneratorFactory
   TransformInfoObjectConfigGeneratorFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS TransformInfoObjectConfigGeneratorFactory
   RETURN " TransformInfoObjectConfigGeneratorFactoryInterface " + ::JObject:jifaces()

    
METHOD jm1() CLASS TransformInfoObjectConfigGeneratorFactory_jstatics
        RETURN TransformInfoObjectConfigGeneratorFactory_jcls():f_instance

    
METHOD jm2() CLASS TransformInfoObjectConfigGeneratorFactory
   ::JObject:jinit_JObject_0()
   ::initFields_TransformInfoObjectCo_436a6aaa01()
   RETURN Self

    
METHOD getInstance_1(l_transformInfoInterface) CLASS TransformInfoObjectConfigGeneratorFactory
   LOCAL l_type, l_commonStrings
        l_type := l_transformInfoInterface:getObjectConfigInterface_0():getOutputTypeName_0()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:putF_3( ( e"Generating Instance for type: " + l_type ), Self, l_commonStrings:f_GET_INSTANCE )
        ENDIF
        IF ( ( ( l_type == NIL ) .OR. ( l_type:compareTo_1( InputOutputTypeData_jcls():getInstance_0():f_RESPONSE ) == 0 ) ) .OR. l_transformInfoInterface:isChild_0() )
            RETURN BasicGenerator():jinit_BasicGenerator_0()
        ELSEIF ( l_type:compareTo_1( InputOutputTypeData_jcls():getInstance_0():f_FILE ) == 0 )
            RETURN StoreFileGenerator():jinit_StoreFileGenerator_1( l_transformInfoInterface )
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( e"No Such TransformInfoObjectConfigGenerator Type" ) ) )
        ENDIF
    RETURN NIL



