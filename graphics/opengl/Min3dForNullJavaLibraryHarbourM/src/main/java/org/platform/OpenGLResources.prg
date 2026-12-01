// Generated Code Do Not Modify
// package org.platform
#include "hbclass.ch"

CREATE CLASS OpenGLResources INHERIT JObject
   METHOD initFields_OpenGLResources()
   METHOD jinit_OpenGLResources_0()
   METHOD init_0()
   METHOD isExcluded_1(l_name)
   METHOD getIdentifier_3(l_name, l_defType, l_defPackage)
   METHOD openRawResource_1(l_id)
   METHOD openRawResourceFromName_1(l_resourceName)
   METHOD getResourceAsStream_1(l_resourceName)
   METHOD getPackageName_0()
ENDCLASS

CREATE CLASS OpenGLResources_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION OpenGLResources_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLResources_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLResources_jstatics
    ::f_instance := OpenGLResources():jinit_OpenGLResources_0()
   RETURN Self

METHOD initFields_OpenGLResources() CLASS OpenGLResources
   OpenGLResources_jcls()
   RETURN Self

METHOD jinit_OpenGLResources_0() CLASS OpenGLResources
   ::JObject:jinit_JObject_0()
   ::initFields_OpenGLResources()
   RETURN Self

    
METHOD getInstance_0() CLASS OpenGLResources_jstatics
        RETURN OpenGLResources_jcls():f_instance

    
METHOD init_0() CLASS OpenGLResources
    RETURN NIL

    
METHOD isExcluded_1(l_name) CLASS OpenGLResources
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getIdentifier_3(l_name, l_defType, l_defPackage) CLASS OpenGLResources
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD openRawResource_1(l_id) CLASS OpenGLResources
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD openRawResourceFromName_1(l_resourceName) CLASS OpenGLResources
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getResourceAsStream_1(l_resourceName) CLASS OpenGLResources
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getPackageName_0() CLASS OpenGLResources
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



