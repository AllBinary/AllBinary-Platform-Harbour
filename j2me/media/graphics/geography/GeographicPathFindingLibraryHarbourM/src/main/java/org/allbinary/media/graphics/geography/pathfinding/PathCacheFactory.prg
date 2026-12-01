// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding
#include "hbclass.ch"

CREATE CLASS PathCacheFactory INHERIT JObject
   VAR f_basicArrayListUtil
   VAR f_hashtable
   METHOD initFields_PathCacheFactory()
   METHOD jinit_PathCacheFactory_0()
   METHOD getSize_0()
   METHOD add_2(l_pathId, l_list)
   METHOD remove_1(l_pathId)
   METHOD removeAll_0()
   METHOD getOrCreate_1(l_pathIdInteger)
ENDCLASS

CREATE CLASS PathCacheFactory_jstatics
   VAR f_pathFactory
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PathCacheFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PathCacheFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PathCacheFactory_jstatics
    ::f_pathFactory := PathCacheFactory():jinit_PathCacheFactory_0()
   RETURN Self

METHOD initFields_PathCacheFactory() CLASS PathCacheFactory
   PathCacheFactory_jcls()
    ::f_basicArrayListUtil := BasicArrayListUtil_jcls():getInstance_0()
    ::f_hashtable := StdUtil_jcls():getInstance_0():createHashtable_0()
   RETURN Self

    
METHOD jinit_PathCacheFactory_0() CLASS PathCacheFactory
   ::JObject:jinit_JObject_0()
   ::initFields_PathCacheFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS PathCacheFactory_jstatics
        RETURN PathCacheFactory_jcls():f_pathFactory

    
METHOD getSize_0() CLASS PathCacheFactory
        RETURN Self:f_hashtable:size_0()

    
METHOD add_2(l_pathId, l_list) CLASS PathCacheFactory
        Self:f_hashtable:put_2( l_pathId, l_list )
    RETURN NIL

    
METHOD remove_1(l_pathId) CLASS PathCacheFactory
        Self:f_hashtable:remove_1( l_pathId )
    RETURN NIL

    
METHOD removeAll_0() CLASS PathCacheFactory
        Self:f_hashtable:clear_0()
        IF ( Self:f_hashtable:size_0() > 0 )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Did not clear" ) ) )
        ENDIF
    RETURN NIL

    
METHOD getOrCreate_1(l_pathIdInteger) CLASS PathCacheFactory
   LOCAL l_listCanBeNull
        l_listCanBeNull := Self:f_hashtable:get_1( l_pathIdInteger )
        IF ( l_listCanBeNull == NIL )
            l_listCanBeNull := Self:f_basicArrayListUtil:getImmutableInstance_0()
        ENDIF
        RETURN l_listCanBeNull



