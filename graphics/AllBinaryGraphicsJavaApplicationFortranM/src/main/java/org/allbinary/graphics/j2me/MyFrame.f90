!
! AllBinary Open License Version 1
! Copyright (c) 2011 AllBinary
! 
! By agreeing to this license you and any business entity you represent are
! legally bound to the AllBinary Open License Version 1 legal agreement.
! 
! You may obtain the AllBinary Open License Version 1 legal agreement from
! AllBinary or the root directory of AllBinary's AllBinary Platform repository.
! 
! Created By: Travis Berthelot
!  
! Generated Code Do Not Modify
! package org.allbinary.graphics.j2me
module MyFrame_m
  use JR_m
  use File_m
  use HashMap_m
  use XslHelper_m
  use DomHelper_m
  use NewWorkAreaJDialog_m
  use RotateJDialog_m
  use WorkAreaDom_m
  use WorkAreaJPanel_m
  use WorkAreaJPanelInterface_m
  use MyCanvasEvent_m
  use MyCanvasEventService_m
  use MyCanvasEventSource_m
  use FileJDialog_m
  use FileJDialogListenerInterface_m
  use HashMapJDialogListenerInterface_m
  use LOGGING_m
  use GuiLog_m
  use LogUtil_m
  use SmallIntegerSingletonFactory_m
  use AngleFactory_m
  use CommonLabels_m
  use CommonStrings_m
  use Document_m
  use BorderLayout_m
  use Dimension_m
  use GridLayout_m
  use ActionEvent_m
  use ActionListener_m
  use KeyEvent_m
  use KeyListener_m
  use MouseAdapter_m
  use MouseEvent_m
  use WindowAdapter_m
  use WindowEvent_m
  use System_m
  use Integer_m
  use Thread_m
  implicit none

  type, extends(JFrame) :: MyFrame
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(GuiLog), pointer :: f_guiLog => null()
    class(XslHelper), pointer :: f_xslHelper => null()
    character(len=:), allocatable :: f_JAVA_TEMPLATE
    character(len=:), allocatable :: f_SAVEEXTENSION
    character(len=:), allocatable :: f_JAVAEXTENSION
    class(FileJDialog), pointer :: f_fileJDialog => null()
    class(RotateJDialog), pointer :: f_rotateJDialog => null()
    class(JButton), pointer :: f_animateJButton => null()
    class(JMenuItem), pointer :: f_autoDamageJMenuItem => null()
    class(JMenuItem), pointer :: f_autoExplodeJMenuItem => null()
    class(JMenuItem), pointer :: f_autoGrowJMenuItem => null()
    class(JMenuItem), pointer :: f_autoRotateGenerationJMenuItem => null()
    class(JMenuItem), pointer :: f_autoSheildMenuItem => null()
    class(JMenuItem), pointer :: f_autoShrinkJMenuItem => null()
    class(JMenuItem), pointer :: f_centerJMenuItem => null()
    class(JMenuItem), pointer :: f_copyJMenuItem1 => null()
    class(JMenuItem), pointer :: f_exitJMenuItem => null()
    class(JMenuItem), pointer :: f_explodeAllJMenuItem => null()
    class(JMenuItem), pointer :: f_exportJMenuItem1 => null()
    class(JMenu), pointer :: f_fileJMenu => null()
    class(JMenu), pointer :: f_frameJMenu => null()
    class(JMenu), pointer :: f_generateJMenu => null()
    class(JMenuItem), pointer :: f_insertAfterJMenuItem => null()
    class(JMenuItem), pointer :: f_insertBeforeJMenuItem => null()
    class(JButton), pointer :: f_jButton1 => null()
    class(JButton), pointer :: f_jButton2 => null()
    class(JButton), pointer :: f_jButton3 => null()
    class(JButton), pointer :: f_jButton4 => null()
    class(JButton), pointer :: f_jButton41 => null()
    class(JButton), pointer :: f_jButton5 => null()
    class(JMenu), pointer :: f_jMenu1 => null()
    class(JMenuItem), pointer :: f_jMenuItem1 => null()
    class(JPanel), pointer :: f_jPanel1 => null()
    class(JTabbedPane), pointer :: f_jTabbedPane => null()
    class(JToolBar), pointer :: f_jToolBar1 => null()
    class(JPanel), pointer :: f_mainJPanel => null()
    class(JMenuBar), pointer :: f_menuJMenuBar => null()
    class(JMenuItem), pointer :: f_newJMenuItem => null()
    class(JMenuItem), pointer :: f_nextFrameJMenuItem => null()
    class(JMenu), pointer :: f_objectJMenu => null()
    class(JButton), pointer :: f_openJButton => null()
    class(JMenuItem), pointer :: f_openJMenuItem => null()
    class(JButton), pointer :: f_playJButton => null()
    class(JMenuItem), pointer :: f_previousFrameJMenuItem => null()
    class(JMenuItem), pointer :: f_removeJMenuItem => null()
    class(JMenuItem), pointer :: f_saveAsJMenuItem => null()
    class(JButton), pointer :: f_saveJButton => null()
    class(JMenuItem), pointer :: f_saveJMenuItem => null()
    class(JPanel), pointer :: f_statusJPanel => null()
    class(JButton), pointer :: f_stopJjButton => null()
    class(JMenu), pointer :: f_viewJMenu => null()
    class(JMenuItem), pointer :: f_zoomInJMenuItem => null()
    class(JMenuItem), pointer :: f_zoomOutJMenuItem => null()
  contains
    procedure :: jm_initComponents_0 => MyFrame_jm_initComponents_0
    procedure :: jm_explodeAllJMenuItemMousePressed_1 => MyFrame_jm_explodeAllJMenuItemMousePressed_1
    procedure :: jm_autoExplodeJMenuItemMousePressed_1 => MyFrame_jm_autoExplodeJMenuItemMousePressed_1
    procedure :: jm_stopJjButtonMousePressed_1 => MyFrame_jm_stopJjButtonMousePressed_1
    procedure :: jm_playJButtonMousePressed_1 => MyFrame_jm_playJButtonMousePressed_1
    procedure :: jm_autoRotateGenerationJMenuItemMousePressed_1 => MyFrame_jm_autoRotateGenerationJMenuItemMousePressed_1
    procedure :: jm_zoomOutJMenuItemMousePressed_1 => MyFrame_jm_zoomOutJMenuItemMousePressed_1
    procedure :: jm_zoomInJMenuItemMousePressed_1 => MyFrame_jm_zoomInJMenuItemMousePressed_1
    procedure :: jm_openJMenuItemActionPerformed_1 => MyFrame_jm_openJMenuItemActionPerformed_1
    procedure :: jm_exportJMenuItem1ActionPerformed_1 => MyFrame_jm_exportJMenuItem1ActionPerformed_1
    procedure :: jm_saveJMenuItemMousePressed_1 => MyFrame_jm_saveJMenuItemMousePressed_1
    procedure :: jm_jTabbedPaneStateChanged_1 => MyFrame_jm_jTabbedPaneStateChanged_1
    procedure :: jm_frameJMenuActionPerformed_1 => MyFrame_jm_frameJMenuActionPerformed_1
    procedure :: jm_exitJMenuItemActionPerformed_1 => MyFrame_jm_exitJMenuItemActionPerformed_1
    procedure :: jm_newJMenuItemActionPerformed_1 => MyFrame_jm_newJMenuItemActionPerformed_1
    procedure :: jm_fileJMenuActionPerformed_1 => MyFrame_jm_fileJMenuActionPerformed_1
    procedure :: jm_exitForm_1 => MyFrame_jm_exitForm_1
    procedure :: jm_openJButtonActionPerformed_1 => MyFrame_jm_openJButtonActionPerformed_1
    procedure :: jm_jButton2ActionPerformed_1 => MyFrame_jm_jButton2ActionPerformed_1
    procedure :: jm_centerJMenuItemActionPerformed_1 => MyFrame_jm_centerJMenuItemActionPerformed_1
    procedure :: jm_saveJButtonActionPerformed_1 => MyFrame_jm_saveJButtonActionPerformed_1
    procedure :: jm_jButton1ActionPerformed_1 => MyFrame_jm_jButton1ActionPerformed_1
    procedure :: jm_jMenuItem1ActionPerformed_1 => MyFrame_jm_jMenuItem1ActionPerformed_1
    procedure :: jm_onFiles_1 => MyFrame_jm_onFiles_1
    procedure :: jm_newGraphics_0 => MyFrame_jm_newGraphics_0
    procedure :: jm_openGraphics_0 => MyFrame_jm_openGraphics_0
    procedure :: jm_export_0 => MyFrame_jm_export_0
    procedure :: jm_save_0 => MyFrame_jm_save_0
    procedure :: jm_onHashMap_1 => MyFrame_jm_onHashMap_1
    procedure :: jm_getSelectedWorkArea_0 => MyFrame_jm_getSelectedWorkArea_0
    procedure :: jm_updateSelectedWorkArea_0 => MyFrame_jm_updateSelectedWorkArea_0
    procedure :: jm_add_1 => MyFrame_jm_add_1
    procedure :: jm_keyPressed_1 => MyFrame_jm_keyPressed_1
    procedure :: jm_keyReleased_1 => MyFrame_jm_keyReleased_1
    procedure :: jm_keyTyped_1 => MyFrame_jm_keyTyped_1
  end type

  ! MyFrame used as a FileJDialogListenerInterface
  type, extends(FileJDialogListenerInterface) :: MyFrame_jas_FileJDialogListenerInterface
    class(MyFrame), pointer :: jtarget => null()
  contains
    procedure :: jm_onFiles_1 => MyFrame_jas_FileJDialogListenerInterface_jm_onFiles_1
  end type

  ! MyFrame used as a HashMapJDialogListenerInterface
  type, extends(HashMapJDialogListenerInterface) :: MyFrame_jas_HashMapJDialogListenerInterface
    class(MyFrame), pointer :: jtarget => null()
  contains
    procedure :: jm_onHashMap_1 => MyFrame_jas_HashMapJDialogListenerInterface_jm_onHashMap_1
  end type

  ! MyFrame used as a KeyListener
  type, extends(KeyListener) :: MyFrame_jas_KeyListener
    class(MyFrame), pointer :: jtarget => null()
  contains
    procedure :: jm_keyPressed_1 => MyFrame_jas_KeyListener_jm_keyPressed_1
    procedure :: jm_keyReleased_1 => MyFrame_jas_KeyListener_jm_keyReleased_1
  end type

  integer(4), save :: MyFrame_jcell_MAXWORKAREAS
  logical, save :: MyFrame_jset_MAXWORKAREAS = .false.
  integer(4), save :: MyFrame_jcell_numberOfWorkAreas
  logical, save :: MyFrame_jset_numberOfWorkAreas = .false.
  character(len=:), allocatable, save :: MyFrame_jcell_PATH
  logical, save :: MyFrame_jset_PATH = .false.
  character(len=:), allocatable, save :: MyFrame_jcell_SAVE_PATH
  logical, save :: MyFrame_jset_SAVE_PATH = .false.
  character(len=:), allocatable, save :: MyFrame_jcell_TEMPLATE_EXPORT_PATH
  logical, save :: MyFrame_jset_TEMPLATE_EXPORT_PATH = .false.
  class(JLabel), pointer, save :: MyFrame_jcell_statusJLabel => null()
  logical, save :: MyFrame_jset_statusJLabel = .false.

contains

  function MyFrame_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MyFrame), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MyFrame)
      jresult => object
    class is (MyFrame_jas_FileJDialogListenerInterface)
      jresult => object%jtarget
    class is (MyFrame_jas_HashMapJDialogListenerInterface)
      jresult => object%jtarget
    class is (MyFrame_jas_KeyListener)
      jresult => object%jtarget
    end select
  end function

  function MyFrame_jas_FileJDialogListenerInterface_jnew(object) result(jresult)
    class(MyFrame), target :: object
    class(MyFrame_jas_FileJDialogListenerInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'MyFrame'
    jresult%jtarget => object
  end function

  recursive subroutine MyFrame_jas_FileJDialogListenerInterface_jm_onFiles_1(this, j_files)
    class(MyFrame_jas_FileJDialogListenerInterface), target :: this
    type(JRef) :: j_files(:)
    call this%jtarget%jm_onFiles_1(j_files)
  end subroutine

  function MyFrame_jas_HashMapJDialogListenerInterface_jnew(object) result(jresult)
    class(MyFrame), target :: object
    class(MyFrame_jas_HashMapJDialogListenerInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'MyFrame'
    jresult%jtarget => object
  end function

  recursive subroutine MyFrame_jas_HashMapJDialogListenerInterface_jm_onHashMap_1(this, j_hashMap)
    class(MyFrame_jas_HashMapJDialogListenerInterface), target :: this
    class(HashMap), target, optional :: j_hashMap
    call this%jtarget%jm_onHashMap_1(j_hashMap)
  end subroutine

  function MyFrame_jas_KeyListener_jnew(object) result(jresult)
    class(MyFrame), target :: object
    class(MyFrame_jas_KeyListener), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'MyFrame'
    jresult%jtarget => object
  end function

  recursive subroutine MyFrame_jas_KeyListener_jm_keyPressed_1(this, j_e)
    class(MyFrame_jas_KeyListener), target :: this
    class(KeyEvent), target, optional :: j_e
    call this%jtarget%jm_keyPressed_1(j_e)
  end subroutine

  recursive subroutine MyFrame_jas_KeyListener_jm_keyReleased_1(this, j_e)
    class(MyFrame_jas_KeyListener), target :: this
    class(KeyEvent), target, optional :: j_e
    call this%jtarget%jm_keyReleased_1(j_e)
  end subroutine

  function MyFrame_jstatic_MAXWORKAREAS() result(jresult)
    integer(4) :: jresult
    if (.not. MyFrame_jset_MAXWORKAREAS) then
      MyFrame_jset_MAXWORKAREAS = .true.
      MyFrame_jcell_MAXWORKAREAS = 10
    end if
    jresult = MyFrame_jcell_MAXWORKAREAS
  end function

  subroutine MyFrame_jsetstatic_MAXWORKAREAS(jvalue)
    integer(4), value :: jvalue
    MyFrame_jset_MAXWORKAREAS = .true.
    MyFrame_jcell_MAXWORKAREAS = jvalue
  end subroutine

  function MyFrame_jstatic_numberOfWorkAreas() result(jresult)
    integer(4) :: jresult
    if (.not. MyFrame_jset_numberOfWorkAreas) then
      MyFrame_jset_numberOfWorkAreas = .true.
      MyFrame_jcell_numberOfWorkAreas = 0
    end if
    jresult = MyFrame_jcell_numberOfWorkAreas
  end function

  subroutine MyFrame_jsetstatic_numberOfWorkAreas(jvalue)
    integer(4), value :: jvalue
    MyFrame_jset_numberOfWorkAreas = .true.
    MyFrame_jcell_numberOfWorkAreas = jvalue
  end subroutine

  function MyFrame_jstatic_PATH() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. MyFrame_jset_PATH) then
      MyFrame_jset_PATH = .true.
      MyFrame_jcell_PATH = 'G:/mnt/bc/mydev/work/graphics/AllBinaryGraphicsJavaApplication'
    end if
    jresult = MyFrame_jcell_PATH
  end function

  subroutine MyFrame_jsetstatic_PATH(jvalue)
    character(len=*), intent(in) :: jvalue
    MyFrame_jset_PATH = .true.
    MyFrame_jcell_PATH = jvalue
  end subroutine

  function MyFrame_jstatic_SAVE_PATH() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. MyFrame_jset_SAVE_PATH) then
      MyFrame_jset_SAVE_PATH = .true.
      MyFrame_jcell_SAVE_PATH = (MyFrame_jstatic_PATH() // '/save')
    end if
    jresult = MyFrame_jcell_SAVE_PATH
  end function

  subroutine MyFrame_jsetstatic_SAVE_PATH(jvalue)
    character(len=*), intent(in) :: jvalue
    MyFrame_jset_SAVE_PATH = .true.
    MyFrame_jcell_SAVE_PATH = jvalue
  end subroutine

  function MyFrame_jstatic_TEMPLATE_EXPORT_PATH() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. MyFrame_jset_TEMPLATE_EXPORT_PATH) then
      MyFrame_jset_TEMPLATE_EXPORT_PATH = .true.
      MyFrame_jcell_TEMPLATE_EXPORT_PATH = (MyFrame_jstatic_PATH() // '/templates/export')
    end if
    jresult = MyFrame_jcell_TEMPLATE_EXPORT_PATH
  end function

  subroutine MyFrame_jsetstatic_TEMPLATE_EXPORT_PATH(jvalue)
    character(len=*), intent(in) :: jvalue
    MyFrame_jset_TEMPLATE_EXPORT_PATH = .true.
    MyFrame_jcell_TEMPLATE_EXPORT_PATH = jvalue
  end subroutine

  function MyFrame_jstatic_statusJLabel() result(jresult)
    class(JLabel), pointer :: jresult
    if (.not. MyFrame_jset_statusJLabel) then
      MyFrame_jset_statusJLabel = .true.
    end if
    jresult => MyFrame_jcell_statusJLabel
  end function

  subroutine MyFrame_jsetstatic_statusJLabel(jvalue)
    class(JLabel), target, optional :: jvalue
    MyFrame_jset_statusJLabel = .true.
    if (present(jvalue)) then
      MyFrame_jcell_statusJLabel => jvalue
    else
      MyFrame_jcell_statusJLabel => null()
    end if
  end subroutine

  recursive function MyFrame_jnew_0() result(this)
    class(MyFrame), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'MyFrame'
    this%f_JAVA_TEMPLATE = ''
    this%f_SAVEEXTENSION = ''
    this%f_JAVAEXTENSION = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_guiLog => GuiLog_jm_getInstance_0()
    this%f_xslHelper => XslHelper_jm_getInstance_0()
    this%f_JAVA_TEMPLATE = 'svgExport.xsl'
    this%f_SAVEEXTENSION = '.gxml'
    this%f_JAVAEXTENSION = '.javax'
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
        call this%jm_initComponents_0()
        call this%jm_setSize_1(Dimension_jnew_2(550, 400))
        call this%f_mainJPanel%jm_setSize_1(Dimension_jnew_2(550, 400))
        call this%f_jTabbedPane%jm_setSize_1(Dimension_jnew_2(550, 400))
        this%f_fileJDialog => FileJDialog_jnew_0()
        call this%f_fileJDialog%jm_addFinishedListener_1(MyFrame_jas_FileJDialogListenerInterface_jnew(this))
        this%f_rotateJDialog => RotateJDialog_jnew_2(this, .false.)
  end function

  recursive subroutine MyFrame_jm_initComponents_0(this)
    class(MyFrame), target :: this
    class(JObject), pointer :: jtemp1
    class(JObject), pointer :: jtemp2
    class(JObject), pointer :: jtemp3
    class(CommonLabels), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_jToolBar1 => JToolBar_jnew_0()
        this%f_jButton2 => JButton_jnew_0()
        this%f_saveJButton => JButton_jnew_0()
        this%f_jButton1 => JButton_jnew_0()
        this%f_openJButton => JButton_jnew_0()
        this%f_jButton3 => JButton_jnew_0()
        this%f_jButton4 => JButton_jnew_0()
        this%f_jButton41 => JButton_jnew_0()
        this%f_jButton5 => JButton_jnew_0()
        this%f_animateJButton => JButton_jnew_0()
        this%f_playJButton => JButton_jnew_0()
        this%f_stopJjButton => JButton_jnew_0()
        this%f_jPanel1 => JPanel_jnew_0()
        this%f_mainJPanel => JPanel_jnew_0()
        this%f_jTabbedPane => JTabbedPane_jnew_0()
        this%f_statusJPanel => JPanel_jnew_0()
        call MyFrame_jsetstatic_statusJLabel(JLabel_jnew_0())
        this%f_menuJMenuBar => JMenuBar_jnew_0()
        this%f_fileJMenu => JMenu_jnew_0()
        this%f_newJMenuItem => JMenuItem_jnew_0()
        this%f_openJMenuItem => JMenuItem_jnew_0()
        this%f_saveJMenuItem => JMenuItem_jnew_0()
        this%f_saveAsJMenuItem => JMenuItem_jnew_0()
        this%f_exportJMenuItem1 => JMenuItem_jnew_0()
        this%f_exitJMenuItem => JMenuItem_jnew_0()
        this%f_viewJMenu => JMenu_jnew_0()
        this%f_zoomInJMenuItem => JMenuItem_jnew_0()
        this%f_zoomOutJMenuItem => JMenuItem_jnew_0()
        this%f_objectJMenu => JMenu_jnew_0()
        this%f_explodeAllJMenuItem => JMenuItem_jnew_0()
        this%f_frameJMenu => JMenu_jnew_0()
        this%f_previousFrameJMenuItem => JMenuItem_jnew_0()
        this%f_nextFrameJMenuItem => JMenuItem_jnew_0()
        this%f_removeJMenuItem => JMenuItem_jnew_0()
        this%f_copyJMenuItem1 => JMenuItem_jnew_0()
        this%f_insertAfterJMenuItem => JMenuItem_jnew_0()
        this%f_insertBeforeJMenuItem => JMenuItem_jnew_0()
        this%f_generateJMenu => JMenu_jnew_0()
        this%f_centerJMenuItem => JMenuItem_jnew_0()
        this%f_autoDamageJMenuItem => JMenuItem_jnew_0()
        this%f_autoExplodeJMenuItem => JMenuItem_jnew_0()
        this%f_autoGrowJMenuItem => JMenuItem_jnew_0()
        this%f_jMenuItem1 => JMenuItem_jnew_0()
        this%f_autoRotateGenerationJMenuItem => JMenuItem_jnew_0()
        this%f_autoSheildMenuItem => JMenuItem_jnew_0()
        this%f_autoShrinkJMenuItem => JMenuItem_jnew_0()
        this%f_jMenu1 => JMenu_jnew_0()
        call this%jm_addWindowListener_1(WindowAdapter_jnew_0())
        jdiscardBoolean = this%f_jButton2%jm_setText_1('New')
        call this%f_jButton2%jm_addActionListener_1(ActionListener_jnew_0())
        jdiscardBoolean = this%f_jToolBar1%jm_add_1(this%f_jButton2)
        jdiscardBoolean = this%f_saveJButton%jm_setText_1('Save')
        call this%f_saveJButton%jm_addActionListener_1(ActionListener_jnew_0())
        jdiscardBoolean = this%f_jToolBar1%jm_add_1(this%f_saveJButton)
        jdiscardBoolean = this%f_jButton1%jm_setText_1('Export')
        call this%f_jButton1%jm_addActionListener_1(ActionListener_jnew_0())
        jdiscardBoolean = this%f_jToolBar1%jm_add_1(this%f_jButton1)
        jdiscardBoolean = this%f_openJButton%jm_setText_1('Open')
        call this%f_openJButton%jm_addActionListener_1(ActionListener_jnew_0())
        jdiscardBoolean = this%f_jToolBar1%jm_add_1(this%f_openJButton)
        jdiscardBoolean = this%f_jButton3%jm_setText_1('Copy')
        jdiscardBoolean = this%f_jToolBar1%jm_add_1(this%f_jButton3)
        jdiscardBoolean = this%f_jButton4%jm_setText_1('Insert Before')
        jdiscardBoolean = this%f_jToolBar1%jm_add_1(this%f_jButton4)
        jdiscardBoolean = this%f_jButton41%jm_setText_1('Insert After')
        jdiscardBoolean = this%f_jToolBar1%jm_add_1(this%f_jButton41)
        jdiscardBoolean = this%f_jButton5%jm_setText_1('Delete')
        jdiscardBoolean = this%f_jToolBar1%jm_add_1(this%f_jButton5)
        jdiscardBoolean = this%f_animateJButton%jm_setText_1('AnimateEdit')
        jdiscardBoolean = this%f_jToolBar1%jm_add_1(this%f_animateJButton)
        jdiscardBoolean = this%f_playJButton%jm_setText_1('Play')
        call this%f_playJButton%jm_addMouseListener_1(MouseAdapter_jnew_0())
        jdiscardBoolean = this%f_jToolBar1%jm_add_1(this%f_playJButton)
        jdiscardBoolean = this%f_stopJjButton%jm_setText_1('Stop')
        call this%f_stopJjButton%jm_addMouseListener_1(MouseAdapter_jnew_0())
        jdiscardBoolean = this%f_jToolBar1%jm_add_1(this%f_stopJjButton)
        jtemp1 => this%jm_getContentPane_0()
        call jtemp1%jm_add_2(this%f_jToolBar1, BorderLayout_jstatic_NORTH())
        call this%f_jPanel1%jm_setLayout_1(GridLayout_jnew_2(1, 0))
        call this%f_mainJPanel%jm_setLayout_1(GridLayout_jnew_2(1, 0))
        call this%f_jTabbedPane%jm_setMinimumSize_1(Dimension_jnew_2(550, 400))
        call this%f_jTabbedPane%jm_addChangeListener_1(ChangeListener_jnew_0())
        jdiscardBoolean = this%f_mainJPanel%jm_add_1(this%f_jTabbedPane)
        jdiscardBoolean = this%f_jPanel1%jm_add_1(this%f_mainJPanel)
        jtemp2 => this%jm_getContentPane_0()
        call jtemp2%jm_add_2(this%f_jPanel1, BorderLayout_jstatic_CENTER())
        call this%f_statusJPanel%jm_setLayout_1(GridLayout_jnew_2(1, 0))
        associate (jstaticref1 => MyFrame_jstatic_statusJLabel())
        jdiscardBoolean = jstaticref1%jm_setText_1('Status Bar')
        end associate
        jdiscardBoolean = this%f_statusJPanel%jm_add_1(MyFrame_jstatic_statusJLabel())
        jtemp3 => this%jm_getContentPane_0()
        call jtemp3%jm_add_2(this%f_statusJPanel, BorderLayout_jstatic_SOUTH())
        jdiscardBoolean = this%f_fileJMenu%jm_setText_1('File')
        call this%f_fileJMenu%jm_addActionListener_1(ActionListener_jnew_0())
        jdiscardBoolean = this%f_newJMenuItem%jm_setText_1('New')
        call this%f_newJMenuItem%jm_addActionListener_1(ActionListener_jnew_0())
        jdiscardBoolean = this%f_fileJMenu%jm_add_1(this%f_newJMenuItem)
        jdiscardBoolean = this%f_openJMenuItem%jm_setText_1('Open')
        call this%f_openJMenuItem%jm_addActionListener_1(ActionListener_jnew_0())
        jdiscardBoolean = this%f_fileJMenu%jm_add_1(this%f_openJMenuItem)
        jdiscardBoolean = this%f_saveJMenuItem%jm_setText_1('Save')
        call this%f_saveJMenuItem%jm_addMouseListener_1(MouseAdapter_jnew_0())
        jdiscardBoolean = this%f_fileJMenu%jm_add_1(this%f_saveJMenuItem)
        jdiscardBoolean = this%f_saveAsJMenuItem%jm_setText_1('SaveAs')
        jdiscardBoolean = this%f_fileJMenu%jm_add_1(this%f_saveAsJMenuItem)
        jdiscardBoolean = this%f_exportJMenuItem1%jm_setText_1('Export')
        call this%f_exportJMenuItem1%jm_addActionListener_1(ActionListener_jnew_0())
        jdiscardBoolean = this%f_fileJMenu%jm_add_1(this%f_exportJMenuItem1)
        jdiscardBoolean = this%f_exitJMenuItem%jm_setText_1('Exit')
        call this%f_exitJMenuItem%jm_addActionListener_1(ActionListener_jnew_0())
        jdiscardBoolean = this%f_fileJMenu%jm_add_1(this%f_exitJMenuItem)
        jdiscardBoolean = this%f_menuJMenuBar%jm_add_1(this%f_fileJMenu)
        jdiscardBoolean = this%f_viewJMenu%jm_setText_1('View')
        jdiscardBoolean = this%f_zoomInJMenuItem%jm_setText_1('Zoom In')
        call this%f_zoomInJMenuItem%jm_addMouseListener_1(MouseAdapter_jnew_0())
        jdiscardBoolean = this%f_viewJMenu%jm_add_1(this%f_zoomInJMenuItem)
        jdiscardBoolean = this%f_zoomOutJMenuItem%jm_setText_1('Zoom Out')
        call this%f_zoomOutJMenuItem%jm_addMouseListener_1(MouseAdapter_jnew_0())
        jdiscardBoolean = this%f_viewJMenu%jm_add_1(this%f_zoomOutJMenuItem)
        jdiscardBoolean = this%f_menuJMenuBar%jm_add_1(this%f_viewJMenu)
        jdiscardBoolean = this%f_objectJMenu%jm_setText_1('Objects')
        jdiscardBoolean = this%f_explodeAllJMenuItem%jm_setText_1('Explode All')
        call this%f_explodeAllJMenuItem%jm_addMouseListener_1(MouseAdapter_jnew_0())
        jdiscardBoolean = this%f_objectJMenu%jm_add_1(this%f_explodeAllJMenuItem)
        jdiscardBoolean = this%f_menuJMenuBar%jm_add_1(this%f_objectJMenu)
        jdiscardBoolean = this%f_frameJMenu%jm_setText_1('Frame')
        call this%f_frameJMenu%jm_addActionListener_1(ActionListener_jnew_0())
        jdiscardBoolean = this%f_previousFrameJMenuItem%jm_setText_1('Previous')
        jdiscardBoolean = this%f_frameJMenu%jm_add_1(this%f_previousFrameJMenuItem)
        jtemp4 => CommonLabels_jm_getInstance_0()
        jdiscardBoolean = this%f_nextFrameJMenuItem%jm_setText_1(jtemp4%f_NEXT)
        jdiscardBoolean = this%f_frameJMenu%jm_add_1(this%f_nextFrameJMenuItem)
        jdiscardBoolean = this%f_removeJMenuItem%jm_setText_1('Remove')
        jdiscardBoolean = this%f_frameJMenu%jm_add_1(this%f_removeJMenuItem)
        jdiscardBoolean = this%f_copyJMenuItem1%jm_setText_1('Copy')
        jdiscardBoolean = this%f_frameJMenu%jm_add_1(this%f_copyJMenuItem1)
        jdiscardBoolean = this%f_insertAfterJMenuItem%jm_setText_1('Ins After')
        jdiscardBoolean = this%f_frameJMenu%jm_add_1(this%f_insertAfterJMenuItem)
        jdiscardBoolean = this%f_insertBeforeJMenuItem%jm_setText_1('Ins Before')
        jdiscardBoolean = this%f_frameJMenu%jm_add_1(this%f_insertBeforeJMenuItem)
        jdiscardBoolean = this%f_menuJMenuBar%jm_add_1(this%f_frameJMenu)
        jdiscardBoolean = this%f_generateJMenu%jm_setText_1('Generate')
        jdiscardBoolean = this%f_centerJMenuItem%jm_setText_1('Center')
        call this%f_centerJMenuItem%jm_addActionListener_1(ActionListener_jnew_0())
        jdiscardBoolean = this%f_generateJMenu%jm_add_1(this%f_centerJMenuItem)
        jdiscardBoolean = this%f_autoDamageJMenuItem%jm_setText_1('Damage')
        jdiscardBoolean = this%f_generateJMenu%jm_add_1(this%f_autoDamageJMenuItem)
        jdiscardBoolean = this%f_autoExplodeJMenuItem%jm_setText_1('Explode')
        call this%f_autoExplodeJMenuItem%jm_addMouseListener_1(MouseAdapter_jnew_0())
        jdiscardBoolean = this%f_generateJMenu%jm_add_1(this%f_autoExplodeJMenuItem)
        jdiscardBoolean = this%f_autoGrowJMenuItem%jm_setText_1('Grow')
        jdiscardBoolean = this%f_generateJMenu%jm_add_1(this%f_autoGrowJMenuItem)
        jdiscardBoolean = this%f_jMenuItem1%jm_setText_1('Mirror')
        call this%f_jMenuItem1%jm_addActionListener_1(ActionListener_jnew_0())
        jdiscardBoolean = this%f_generateJMenu%jm_add_1(this%f_jMenuItem1)
        jdiscardBoolean = this%f_autoRotateGenerationJMenuItem%jm_setText_1('Rotate')
        call this%f_autoRotateGenerationJMenuItem%jm_addMouseListener_1(MouseAdapter_jnew_0())
        jdiscardBoolean = this%f_generateJMenu%jm_add_1(this%f_autoRotateGenerationJMenuItem)
        jdiscardBoolean = this%f_autoSheildMenuItem%jm_setText_1('Shield')
        jdiscardBoolean = this%f_generateJMenu%jm_add_1(this%f_autoSheildMenuItem)
        jdiscardBoolean = this%f_autoShrinkJMenuItem%jm_setText_1('Shrink')
        jdiscardBoolean = this%f_generateJMenu%jm_add_1(this%f_autoShrinkJMenuItem)
        jdiscardBoolean = this%f_menuJMenuBar%jm_add_1(this%f_generateJMenu)
        jdiscardBoolean = this%f_jMenu1%jm_setText_1('Help')
        jdiscardBoolean = this%f_menuJMenuBar%jm_add_1(this%f_jMenu1)
        call this%jm_setJMenuBar_1(this%f_menuJMenuBar)
        call this%jm_pack_0()
  end subroutine

  recursive subroutine MyFrame_jm_explodeAllJMenuItemMousePressed_1(this, j_evt)
    class(MyFrame), target :: this
    class(MouseEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call MyCanvasEventService_jm_fire_1(MyCanvasEvent_jnew_1(MyCanvasEventSource_jnew_2(MyCanvasEventService_jstatic_EXPLODE(), null())))
  end subroutine

  recursive subroutine MyFrame_jm_autoExplodeJMenuItemMousePressed_1(this, j_evt)
    class(MyFrame), target :: this
    class(MouseEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call MyCanvasEventService_jm_fire_1(MyCanvasEvent_jnew_1(MyCanvasEventSource_jnew_2(MyCanvasEventService_jstatic_AUTOEXPLODE(), null())))
  end subroutine

  recursive subroutine MyFrame_jm_stopJjButtonMousePressed_1(this, j_evt)
    class(MyFrame), target :: this
    class(MouseEvent), target, optional :: j_evt
    class(WorkAreaJPanelInterface), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp5 => this%jm_getSelectedWorkArea_0()
        call jtemp5%jm_stop_0()
  end subroutine

  recursive subroutine MyFrame_jm_playJButtonMousePressed_1(this, j_evt)
    class(MyFrame), target :: this
    class(MouseEvent), target, optional :: j_evt
    class(WorkAreaJPanelInterface), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp6 => this%jm_getSelectedWorkArea_0()
        call jtemp6%jm_play_0()
  end subroutine

  recursive subroutine MyFrame_jm_autoRotateGenerationJMenuItemMousePressed_1(this, j_evt)
    class(MyFrame), target :: this
    class(MouseEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_rotateJDialog%jm_setVisible_1(.true.)
  end subroutine

  recursive subroutine MyFrame_jm_zoomOutJMenuItemMousePressed_1(this, j_evt)
    class(MyFrame), target :: this
    class(MouseEvent), target, optional :: j_evt
    class(WorkAreaJPanelInterface), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp7 => this%jm_getSelectedWorkArea_0()
        call jtemp7%jm_changeZoom_1((-1))
  end subroutine

  recursive subroutine MyFrame_jm_zoomInJMenuItemMousePressed_1(this, j_evt)
    class(MyFrame), target :: this
    class(MouseEvent), target, optional :: j_evt
    class(WorkAreaJPanelInterface), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp8 => this%jm_getSelectedWorkArea_0()
        call jtemp8%jm_changeZoom_1(1)
  end subroutine

  recursive subroutine MyFrame_jm_openJMenuItemActionPerformed_1(this, j_evt)
    class(MyFrame), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_openGraphics_0()
  end subroutine

  recursive subroutine MyFrame_jm_exportJMenuItem1ActionPerformed_1(this, j_evt)
    class(MyFrame), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_export_0()
  end subroutine

  recursive subroutine MyFrame_jm_saveJMenuItemMousePressed_1(this, j_evt)
    class(MyFrame), target :: this
    class(MouseEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_save_0()
  end subroutine

  recursive subroutine MyFrame_jm_jTabbedPaneStateChanged_1(this, j_evt)
    class(MyFrame), target :: this
    class(ChangeEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_updateSelectedWorkArea_0()
  end subroutine

  recursive subroutine MyFrame_jm_frameJMenuActionPerformed_1(this, j_evt)
    class(MyFrame), target :: this
    class(ActionEvent), target, optional :: j_evt
    continue
  end subroutine

  recursive subroutine MyFrame_jm_exitJMenuItemActionPerformed_1(this, j_evt)
    class(MyFrame), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call System_jm_exit_1(0)
  end subroutine

  recursive subroutine MyFrame_jm_newJMenuItemActionPerformed_1(this, j_evt)
    class(MyFrame), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_newGraphics_0()
  end subroutine

  recursive subroutine MyFrame_jm_fileJMenuActionPerformed_1(this, j_evt)
    class(MyFrame), target :: this
    class(ActionEvent), target, optional :: j_evt
    continue
  end subroutine

  recursive subroutine MyFrame_jm_exitForm_1(this, j_evt)
    class(MyFrame), target :: this
    class(WindowEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call System_jm_exit_1(0)
  end subroutine

  recursive subroutine MyFrame_jm_openJButtonActionPerformed_1(this, j_evt)
    class(MyFrame), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_openGraphics_0()
  end subroutine

  recursive subroutine MyFrame_jm_jButton2ActionPerformed_1(this, j_evt)
    class(MyFrame), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_newGraphics_0()
  end subroutine

  recursive subroutine MyFrame_jm_centerJMenuItemActionPerformed_1(this, j_evt)
    class(MyFrame), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call MyCanvasEventService_jm_fire_1(MyCanvasEvent_jnew_1(MyCanvasEventSource_jnew_2(MyCanvasEventService_jstatic_CENTER(), null())))
  end subroutine

  recursive subroutine MyFrame_jm_saveJButtonActionPerformed_1(this, j_evt)
    class(MyFrame), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_save_0()
  end subroutine

  recursive subroutine MyFrame_jm_jButton1ActionPerformed_1(this, j_evt)
    class(MyFrame), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_export_0()
  end subroutine

  recursive subroutine MyFrame_jm_jMenuItem1ActionPerformed_1(this, j_evt)
    class(MyFrame), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(WorkAreaJPanelInterface), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp9 => this%jm_getSelectedWorkArea_0()
            call jtemp9%jm_autoMirror_0()
  end subroutine

  recursive subroutine MyFrame_jm_onFiles_1(this, j_files)
    class(MyFrame), target :: this
    type(JRef) :: j_files(:)
    class(Document), pointer :: j_document
    class(WorkAreaJPanel), pointer :: j_workAreaJPanel
    integer(4) :: j_index
    class(DomHelper), pointer :: jtemp10
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_logUtil%jm_putF_3(('Reading: ' // j_files), this, 'onFiles')
            j_index = 0
            do while ((j_index < size(j_files, 1)))
                jtemp10 => DomHelper_jm_getInstance_0()
                j_document => jtemp10%jm_createDocument_1(File_jcast(j_files((j_index) + 1)%v))
                j_workAreaJPanel => WorkAreaJPanel_jnew_2(WorkAreaDom_jnew_1(j_document), this%jm_getSize_0())
                call j_workAreaJPanel%jm_setLayout_1(GridLayout_jnew_2(1, 1))
                call this%jm_add_1(WorkAreaJPanelInterface_jcast(j_workAreaJPanel))
                j_index = j_index + 1
            end do
            call this%f_fileJDialog%jm_setVisible_1(.false.)
  end subroutine

  recursive subroutine MyFrame_jm_newGraphics_0(this)
    class(MyFrame), target :: this
    character(len=:), allocatable :: j_newName
    class(Dimension), pointer :: j_dim
    class(NewWorkAreaJDialog), pointer :: j_newDialog
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_newName = ('graphic' // JR_intString(MyFrame_jstatic_numberOfWorkAreas()))
            j_dim => this%jm_getSize_0()
            j_newDialog => NewWorkAreaJDialog_jnew_4(this, .false., j_dim, j_newName)
  end subroutine

  recursive subroutine MyFrame_jm_openGraphics_0(this)
    class(MyFrame), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_logUtil%jm_putF_3('Starting', this, 'openImageJMenuItemActionPerformed')
            call this%f_fileJDialog%jm_setVisible_1(.true.)
  end subroutine

  recursive subroutine MyFrame_jm_export_0(this)
    class(MyFrame), target :: this
    class(WorkAreaJPanelInterface), pointer :: j_workAreaJPanel
    class(File), pointer :: j_file
    class(Document), pointer :: j_document
    class(DomHelper), pointer :: jtemp11
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_workAreaJPanel => WorkAreaJPanelInterface_jcast(this%f_jTabbedPane%jm_getSelectedComponent_0())
            j_file => File_jnew_1((((MyFrame_jstatic_SAVE_PATH() // '/') // j_workAreaJPanel%jm_getName_0()) // this%f_JAVAEXTENSION))
            j_document => j_workAreaJPanel%jm_toDocument_0()
            jtemp11 => DomHelper_jm_getInstance_0()
            call this%f_logUtil%jm_putF_3(('Export: ' // jtemp11%jm_toString_1(j_document)), this, 'exportJMenuItem1ActionPerformed')
            call this%f_xslHelper%jm_export_3(j_file, ((MyFrame_jstatic_TEMPLATE_EXPORT_PATH() // '/') // this%f_JAVA_TEMPLATE), j_document)
  end subroutine

  recursive subroutine MyFrame_jm_save_0(this)
    class(MyFrame), target :: this
    class(WorkAreaJPanelInterface), pointer :: j_workAreaJPanel
    class(DomHelper), pointer :: jtemp12
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_workAreaJPanel => WorkAreaJPanelInterface_jcast(this%f_jTabbedPane%jm_getSelectedComponent_0())
            jtemp12 => DomHelper_jm_getInstance_0()
            call jtemp12%jm_save_2(File_jnew_1((((MyFrame_jstatic_SAVE_PATH() // '/') // j_workAreaJPanel%jm_getName_0()) // this%f_SAVEEXTENSION)), j_workAreaJPanel%jm_toDocument_0())
  end subroutine

  recursive subroutine MyFrame_jm_onHashMap_1(this, j_hashMap)
    class(MyFrame), target :: this
    class(HashMap), target, optional :: j_hashMap
    integer(4) :: j_angleIncrementInteger
    integer(4) :: j_totalRotationInteger
    class(WorkAreaJPanelInterface), pointer :: jtemp13
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_angleIncrementInteger = JR_unboxInt(j_hashMap%jm_get_1(JR_intString(0)))
        j_totalRotationInteger = JR_unboxInt(j_hashMap%jm_get_1(JR_intString(1)))
        jtemp13 => this%jm_getSelectedWorkArea_0()
        call jtemp13%jm_autoRotate_2(int(j_angleIncrementInteger, 4), int(j_totalRotationInteger, 4))
  end subroutine

  recursive function MyFrame_jm_getSelectedWorkArea_0(this) result(jresult)
    class(MyFrame), target :: this
    class(WorkAreaJPanelInterface), pointer :: jresult
        jresult => WorkAreaJPanelInterface_jcast(this%f_jTabbedPane%jm_getSelectedComponent_0())
        return
  end function

  recursive subroutine MyFrame_jm_updateSelectedWorkArea_0(this)
    class(MyFrame), target :: this
    integer(4) :: j_numberOfTabs
    class(WorkAreaJPanelInterface), pointer :: j_workAreaJPanel
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_numberOfTabs = this%f_jTabbedPane%jm_getTabCount_0()
        j_index = 0
        do while ((j_index < j_numberOfTabs))
            j_workAreaJPanel => WorkAreaJPanelInterface_jcast(this%f_jTabbedPane%jm_getComponentAt_1(j_index))
            call j_workAreaJPanel%jm_deselect_0()
            j_index = j_index + 1
        end do
        j_workAreaJPanel => WorkAreaJPanelInterface_jcast(this%f_jTabbedPane%jm_getSelectedComponent_0())
        if (associated(j_workAreaJPanel)) then
            call j_workAreaJPanel%jm_select_0()
        end if
  end subroutine

  recursive subroutine MyFrame_jm_add_1(this, j_newCanvasInterface)
    class(MyFrame), target :: this
    class(WorkAreaJPanelInterface), target, optional :: j_newCanvasInterface
    class(Thread), pointer :: j_animationThread
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call MyFrame_jsetstatic_numberOfWorkAreas(MyFrame_jstatic_numberOfWorkAreas() + 1)
            if ((MyFrame_jstatic_numberOfWorkAreas() == MyFrame_jstatic_MAXWORKAREAS())) then
                error stop JR_toString(JR_newJObject('Exception'))
            end if
            call this%f_jTabbedPane%jm_addTab_2(j_newCanvasInterface%jm_getName_0(), JPanel_jcast(j_newCanvasInterface))
            call this%f_jTabbedPane%jm_setSelectedComponent_1(JPanel_jcast(j_newCanvasInterface))
            j_animationThread => Thread_jnew_1(j_newCanvasInterface)
            call j_animationThread%jm_start_0()
            call this%jm_updateSelectedWorkArea_0()
  end subroutine

  recursive subroutine MyFrame_jm_keyPressed_1(this, j_keyEvent)
    class(MyFrame), target :: this
    class(KeyEvent), target, optional :: j_keyEvent
    class(WorkAreaJPanelInterface), pointer :: jtemp14
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp14 => this%jm_getSelectedWorkArea_0()
        call jtemp14%jm_keyPressed_1(j_keyEvent)
  end subroutine

  recursive subroutine MyFrame_jm_keyReleased_1(this, j_keyEvent)
    class(MyFrame), target :: this
    class(KeyEvent), target, optional :: j_keyEvent
    continue
  end subroutine

  recursive subroutine MyFrame_jm_keyTyped_1(this, j_keyEvent)
    class(MyFrame), target :: this
    class(KeyEvent), target, optional :: j_keyEvent
    continue
  end subroutine

  recursive subroutine MyFrame_jm_main_1(j_args)
    type(JString) :: j_args(:)
    class(LogUtil), pointer :: j_logUtil
    class(SmallIntegerSingletonFactory), pointer :: jtemp15
    class(MyFrame), pointer :: jtemp16
    class(CommonStrings), pointer :: jtemp17
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call AngleFactory_jm_getInstance_0()
            jtemp15 => SmallIntegerSingletonFactory_jm_getInstance_0()
            call jtemp15%jm_init_0()
            jtemp16 => MyFrame_jnew_0()
            call jtemp16%jm_show_0()
  end subroutine
end module MyFrame_m

function MyFrame_jnew_0_jext() result(this)
  use MyFrame_m, only: JObject, MyFrame_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => MyFrame_jnew_0()
end function

