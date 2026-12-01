// Generated Code Do Not Modify
// package org.allbinary.logic.system
#include "hbclass.ch"

CREATE CLASS PlatformAssetManager INHERIT JObject
   METHOD initFields_PlatformAssetManager()
   METHOD jinit_PlatformAssetManager_0()
   METHOD getResourceAsStream_1(l_resource)
ENDCLASS

CREATE CLASS PlatformAssetManager_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PlatformAssetManager_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PlatformAssetManager_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PlatformAssetManager_jstatics
    ::f_instance := PlatformAssetManager():jinit_PlatformAssetManager_0()
   RETURN Self

METHOD initFields_PlatformAssetManager() CLASS PlatformAssetManager
   PlatformAssetManager_jcls()
   RETURN Self

METHOD jinit_PlatformAssetManager_0() CLASS PlatformAssetManager
   ::JObject:jinit_JObject_0()
   ::initFields_PlatformAssetManager()
   RETURN Self

    
METHOD getInstance_0() CLASS PlatformAssetManager_jstatics
        RETURN PlatformAssetManager_jcls():f_instance

    
METHOD getResourceAsStream_1(l_resource) CLASS PlatformAssetManager
   LOCAL l_resourceUtil, l_inputStream
        l_resourceUtil := ResourceUtil_jcls():getInstance_0()
        l_inputStream := l_resourceUtil:getResourceAsStream_1( l_resource )
        RETURN l_inputStream



