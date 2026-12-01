// Generated Code Do Not Modify
// package org.allbinary.logic.communication.java.vm.stats
#include "hbclass.ch"

CREATE CLASS JvmStatisticsView INHERIT JvmStatisticsMapping
   METHOD initFields_JvmStatisticsView()
   METHOD jifaces()
   METHOD jinit_JvmStatisticsView_0()
   METHOD toXmlNode_1(l_document)
ENDCLASS

CREATE CLASS JvmStatisticsView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION JvmStatisticsView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := JvmStatisticsView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS JvmStatisticsView_jstatics
   RETURN Self

METHOD initFields_JvmStatisticsView() CLASS JvmStatisticsView
   JvmStatisticsView_jcls()
   RETURN Self

METHOD jifaces() CLASS JvmStatisticsView
   RETURN " DomNodeInterface " + ::JvmStatisticsMapping:jifaces()

    
METHOD jinit_JvmStatisticsView_0() CLASS JvmStatisticsView
        ::JvmStatisticsMapping:jinit_JvmStatisticsMapping_0(  )
        ::initFields_JvmStatisticsView()
   RETURN Self

    
METHOD toXmlNode_1(l_document) CLASS JvmStatisticsView
   LOCAL l_hashMap, l_node
        l_hashMap := ::toHashMap_0()
        l_node := ModDomHelper_jcls():createNameValueNodes_3( l_document, JvmStatisticsData_jcls():f_NAME, l_hashMap )
        RETURN l_node



