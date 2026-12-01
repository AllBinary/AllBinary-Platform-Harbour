// Generated Code Do Not Modify
// package org.allbinary.gui.swing.workers
#include "hbclass.ch"

CREATE CLASS JListSwingWorker INHERIT SwingWorker
   VAR f_jList
   VAR f_listModel
   METHOD initFields_JListSwingWorker()
   METHOD jinit_JListSwingWorker_2(l_jList, l_listModel)
   METHOD doInBackground_0()
   METHOD done_0()
   METHOD getJList_0()
   METHOD setJList_1(l_jList)
   METHOD getListModel_0()
   METHOD setListModel_1(l_listModel)
ENDCLASS

CREATE CLASS JListSwingWorker_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION JListSwingWorker_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := JListSwingWorker_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS JListSwingWorker_jstatics
   RETURN Self

METHOD initFields_JListSwingWorker() CLASS JListSwingWorker
   JListSwingWorker_jcls()
   RETURN Self

    
METHOD jinit_JListSwingWorker_2(l_jList, l_listModel) CLASS JListSwingWorker
   ::SwingWorker:jinit_SwingWorker_0()
   ::initFields_JListSwingWorker()
        ::setJList_1( l_jList )
        ::setListModel_1( l_listModel )
   RETURN Self

    
METHOD doInBackground_0() CLASS JListSwingWorker
        RETURN NIL

    
METHOD done_0() CLASS JListSwingWorker
        ::getJList_0():setModel_1( ::getListModel_0() )
    RETURN NIL

    
METHOD getJList_0() CLASS JListSwingWorker
        RETURN Self:f_jList

    
METHOD setJList_1(l_jList) CLASS JListSwingWorker
        Self:f_jList := l_jList
    RETURN NIL

    
METHOD getListModel_0() CLASS JListSwingWorker
        RETURN Self:f_listModel

    
METHOD setListModel_1(l_listModel) CLASS JListSwingWorker
        Self:f_listModel := l_listModel
    RETURN NIL



