// Generated Code Do Not Modify
// package org.allbinary.gui.dialog
#include "hbclass.ch"

CREATE CLASS FileJDialog INHERIT JDialog
   VAR f_logUtil
   VAR f_finishedListenerInterface
   VAR f_jFileChooser1
   METHOD initFields_FileJDialog()
   METHOD jinit_FileJDialog_0()
   METHOD jinit_FileJDialog_2(l_parent, l_modal)
   METHOD addFinishedListener_1(l_finishedListenerInterface)
   METHOD initComponents_0()
   METHOD jFileChooser1ActionPerformed_1(l_evt)
   METHOD getJFileChooser1_0()
   METHOD setJFileChooser1_1(l_jFileChooser1)
ENDCLASS

CREATE CLASS FileJDialog_jstatics
   METHOD jclinit()
   METHOD main_1(l_args)
ENDCLASS

FUNCTION FileJDialog_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FileJDialog_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FileJDialog_jstatics
   RETURN Self

METHOD initFields_FileJDialog() CLASS FileJDialog
   FileJDialog_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_FileJDialog_0() CLASS FileJDialog
        ::JDialog:jinit_JDialog_0(  )
        ::initFields_FileJDialog()
        ::initComponents_0()
        ::getJFileChooser1_0():setMultiSelectionEnabled_1( .T. )
   RETURN Self

    
METHOD jinit_FileJDialog_2(l_parent, l_modal) CLASS FileJDialog
        ::JDialog:jinit_JDialog_2( l_parent, l_modal )
        ::initFields_FileJDialog()
        ::initComponents_0()
        ::getJFileChooser1_0():setMultiSelectionEnabled_1( .T. )
   RETURN Self

    
METHOD addFinishedListener_1(l_finishedListenerInterface) CLASS FileJDialog
        Self:f_finishedListenerInterface := l_finishedListenerInterface
    RETURN NIL

    
METHOD initComponents_0() CLASS FileJDialog
   LOCAL l_layout
        Self:f_jFileChooser1 := JFileChooser():jinit_JFileChooser_0()
        ::setDefaultCloseOperation_1( WindowConstants_jcls():f_DISPOSE_ON_CLOSE )
        Self:f_jFileChooser1:addActionListener_1( FileJDialog_FileJDialog_Anon_ini_e4856d9454():jinit_FileJDialog_FileJDialog_An_c1e0df2901( Self ) )
        l_layout := GroupLayout():jinit_GroupLayout_1( ::getContentPane_0() )
        ::getContentPane_0():setLayout_1( l_layout )
        l_layout:setHorizontalGroup_1( l_layout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING ):add_2( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_TRAILING, l_layout:createSequentialGroup_0():addContainerGap_2( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ):add_4( ::f_jFileChooser1, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE ):addContainerGap_0() ) )
        l_layout:setVerticalGroup_1( l_layout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING ):add_1( l_layout:createSequentialGroup_0():addContainerGap_0():add_4( ::f_jFileChooser1, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE, 357, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE ):addContainerGap_2( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ) ) )
        ::pack_0()
    RETURN NIL

    
METHOD jFileChooser1ActionPerformed_1(l_evt) CLASS FileJDialog
   LOCAL l_files
        Self:f_logUtil:putF_3( ( e"Starting Action Command: " + JR_Str( l_evt:getActionCommand_0() ) ), Self, e"ActionPerformed" )
        l_files := ::getJFileChooser1_0():getSelectedFiles_0()
        IF ( JR_Eq( l_evt:getActionCommand_0(), ::getJFileChooser1_0():f_CANCEL_SELECTION ) )
            ::setVisible_1( .F. )
        ENDIF
        IF ( JR_Eq( l_evt:getActionCommand_0(), ::getJFileChooser1_0():f_APPROVE_SELECTION ) )
            IF ( ( l_files != NIL ) .AND. ( Len( l_files ) > 0 ) )
                Self:f_finishedListenerInterface:onFiles_1( l_files )
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD main_1(l_args) CLASS FileJDialog_jstatics
        EventQueue_jcls():invokeLater_1( FileJDialog_FileJDialog_Anon_main_1():jinit_FileJDialog_FileJDialog_Anon_main_1_0() )
    RETURN NIL

    
METHOD getJFileChooser1_0() CLASS FileJDialog
        RETURN Self:f_jFileChooser1

    
METHOD setJFileChooser1_1(l_jFileChooser1) CLASS FileJDialog
        Self:f_jFileChooser1 := l_jFileChooser1
    RETURN NIL


CREATE CLASS FileJDialog_FileJDialog_Anon_ini_e4856d9454 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_FileJDialog_FileJDial_5ca3797328 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_FileJDialog_FileJDialog_An_c1e0df2901 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS FileJDialog_FileJDialog_Anon_ini_e4856d9454_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION FileJDialog_FileJDialog_Anon_ini_e4856d9454_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FileJDialog_FileJDialog_Anon_ini_e4856d9454_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FileJDialog_FileJDialog_Anon_ini_e4856d9454_jstatics
   RETURN Self

METHOD jm1() CLASS FileJDialog_FileJDialog_Anon_ini_e4856d9454
   FileJDialog_FileJDialog_Anon_ini_e4856d9454_jcls()
   RETURN Self

METHOD jifaces() CLASS FileJDialog_FileJDialog_Anon_ini_e4856d9454
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS FileJDialog_FileJDialog_Anon_ini_e4856d9454
   ::JObject:jinit_JObject_0()
   ::initFields_FileJDialog_FileJDial_5ca3797328()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS FileJDialog_FileJDialog_Anon_ini_e4856d9454
            ::f_jouter:jFileChooser1ActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS FileJDialog_FileJDialog_Anon_main_1 INHERIT ARunnable
   MESSAGE initFields_FileJDialog_FileJDial_fb099853db METHOD jm1()
   MESSAGE jinit_FileJDialog_FileJDialog_Anon_main_1_0 METHOD jm2()
   METHOD run_0()
ENDCLASS

CREATE CLASS FileJDialog_FileJDialog_Anon_main_1_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION FileJDialog_FileJDialog_Anon_main_1_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FileJDialog_FileJDialog_Anon_main_1_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FileJDialog_FileJDialog_Anon_main_1_jstatics
   RETURN Self

METHOD jm1() CLASS FileJDialog_FileJDialog_Anon_main_1
   FileJDialog_FileJDialog_Anon_main_1_jcls()
   RETURN Self

        
METHOD jm2() CLASS FileJDialog_FileJDialog_Anon_main_1
            ::ARunnable:jinit_ARunnable_0(  )
            ::initFields_FileJDialog_FileJDial_fb099853db()
   RETURN Self

        
METHOD run_0() CLASS FileJDialog_FileJDialog_Anon_main_1
            FileJDialog():jinit_FileJDialog_2( JFrame():jinit_JFrame_0(), .T. ):setVisible_1( .T. )
        RETURN NIL



