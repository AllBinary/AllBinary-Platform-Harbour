// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info
#include "hbclass.ch"

CREATE CLASS TransformInfoHttpStoreFactory INHERIT JObject
   MESSAGE initFields_TransformInfoHttpStoreFactory METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_TransformInfoHttpStoreFactory_0 METHOD jm2()
   METHOD getInstance_3(l_databaseHashMap, l_propertiesHashMap, l_pageContext)
ENDCLASS

CREATE CLASS TransformInfoHttpStoreFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TransformInfoHttpStoreFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoHttpStoreFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoHttpStoreFactory_jstatics
    ::f_instance := TransformInfoHttpStoreFactory():jinit_TransformInfoHttpStoreFactory_0()
   RETURN Self

METHOD jm1() CLASS TransformInfoHttpStoreFactory
   TransformInfoHttpStoreFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS TransformInfoHttpStoreFactory
   RETURN " TransformInfoFactoryInterface " + ::JObject:jifaces()

    
METHOD getInstance_0() CLASS TransformInfoHttpStoreFactory_jstatics
        RETURN TransformInfoHttpStoreFactory_jcls():f_instance

    
METHOD jm2() CLASS TransformInfoHttpStoreFactory
   ::JObject:jinit_JObject_0()
   ::initFields_TransformInfoHttpStoreFactory()
   RETURN Self

    
METHOD getInstance_3(l_databaseHashMap, l_propertiesHashMap, l_pageContext) CLASS TransformInfoHttpStoreFactory
        RETURN TransformInfoHttpStore():jinit_TransformInfoHttpStore_3( l_databaseHashMap, l_propertiesHashMap, l_pageContext )



