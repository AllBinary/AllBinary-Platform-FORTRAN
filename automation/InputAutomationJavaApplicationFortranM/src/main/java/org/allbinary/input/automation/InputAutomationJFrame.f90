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
! package org.allbinary.input.automation
module InputAutomationJFrame_m
  use JR_m
  use ARunnable_m
  use URI_m
  use URL_m
  use Desktop_m
  use List_m
  use InputAutomationBundleActivatorListenerInterface_m
  use InputAutomationConfigurationModuleChangeListener_m
  use InputAutomationRobotChangeListener_m
  use AppUrlGlobals_m
  use URLGLOBALS_m
  use BasicTextJDialog_m
  use JListSwingWorker_m
  use InputAutomationConfiguration_m
  use InputAutomationConfigurationFactory_m
  use InputAutomationConfigurationModuleChangeEvent_m
  use InputAutomationModuleFactoryFactory_m
  use InputAutomationModuleFactoryInterface_m
  use InputAutomationModuleConfiguration_m
  use InputAutomationModuleConfigurations_m
  use DesktopBundle_m
  use InputRobotFactory_m
  use InputAutomationRobotChangeEvent_m
  use LogUtil_m
  use LogConfigTypeFactory_m
  use JavaHelpUtil_m
  use WebappClassLoaderInfo_m
  use InputAutomationClientInformationFactory_m
  use CommonStrings_m
  use RunnableInterface_m
  use Dimension_m
  use EventQueue_m
  use ActionEvent_m
  use ActionListener_m
  use FocusAdapter_m
  use FocusEvent_m
  use WindowEvent_m
  use WindowFocusListener_m
  use Short_m
  use Thread_m
  use InputAutomationRobotInterfaceWrapper_m
  implicit none

  type, extends(JFrame) :: InputAutomationJFrame
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(InputAutomationModuleConfigurations), pointer :: f_inputAutomationModuleConfigurations => null()
    class(InputAutomationModuleFactoryFactory), pointer :: f_inputAutomationModuleFactory => null()
    class(InputAutomationModuleFactoryInterface), pointer :: f_inputAutomationModuleInterface => null()
    class(RunnableInterface), pointer :: f_runnableInterface => null()
    class(Thread), pointer :: f_thread => null()
    class(HelpSet), pointer :: f_helpSet => null()
    class(URI), pointer :: f_uri => null()
    class(JMenuItem), pointer :: f_aboutJMenuItem => null()
    class(JPanel), pointer :: f_automationModuleConfigurationJPanel => null()
    class(JTabbedPane), pointer :: f_gameRobotJTabbedPane => null()
    class(JMenuItem), pointer :: f_helpJMenuItem => null()
    class(JList), pointer :: f_inputAutomationModuleJList => null()
    class(JPanel), pointer :: f_inputAutomationModuleJPanel => null()
    class(JScrollPane), pointer :: f_jScrollPane1 => null()
    class(JMenuBar), pointer :: f_mainJMenuBar => null()
    class(JMenuItem), pointer :: f_modulesJMenuItem => null()
    class(JDialog), pointer :: f_noModuleSelectedJDialog => null()
    class(JLabel), pointer :: f_noModuleSelectedJLabel => null()
    class(JMenu), pointer :: f_optionsJMenu => null()
    class(JMenu), pointer :: f_processingJMenu => null()
    class(JMenuItem), pointer :: f_startJMenuItem => null()
    class(JMenuItem), pointer :: f_stopJMenuItem => null()
    class(JCheckBoxMenuItem), pointer :: f_stopOnFocusJCheckBoxMenuItem => null()
    class(JMenuItem), pointer :: f_subscriptionJMenuItem => null()
    class(JMenu), pointer :: f_toolsJMenu => null()
    class(JMenuItem), pointer :: f_updatesJMenuItem => null()
  contains
    procedure :: jm_helpSetAdded_1 => InputAutomationJFrame_jm_helpSetAdded_1
    procedure :: jm_helpSetRemoved_1 => InputAutomationJFrame_jm_helpSetRemoved_1
    procedure :: jm_init_0 => InputAutomationJFrame_jm_init_0
    procedure :: jm_initComponents_0 => InputAutomationJFrame_jm_initComponents_0
    procedure :: jm_subscriptionJMenuItemActionPerformed_1 => InputAutomationJFrame_jm_subscriptionJMenuItemActionPerformed_1
    procedure :: jm_updatesJMenuItemActionPerformed_1 => InputAutomationJFrame_jm_updatesJMenuItemActionPerformed_1
    procedure :: jm_aboutJMenuItemActionPerformed_1 => InputAutomationJFrame_jm_aboutJMenuItemActionPerformed_1
    procedure :: jm_modulesJMenuItemActionPerformed_1 => InputAutomationJFrame_jm_modulesJMenuItemActionPerformed_1
    procedure :: jm_helpJMenuItemActionPerformed_1 => InputAutomationJFrame_jm_helpJMenuItemActionPerformed_1
    procedure :: jm_stopOnFocusJCheckBoxMenuItemActionPerformed_1 => InputAutomationJFrame_jm_stopOnFocusJCheckBoxMenuItemA_9441caf3
    procedure :: jm_optionsJMenuActionPerformed_1 => InputAutomationJFrame_jm_optionsJMenuActionPerformed_1
    procedure :: jm_formWindowLostFocus_1 => InputAutomationJFrame_jm_formWindowLostFocus_1
    procedure :: jm_formWindowGainedFocus_1 => InputAutomationJFrame_jm_formWindowGainedFocus_1
    procedure :: jm_formFocusLost_1 => InputAutomationJFrame_jm_formFocusLost_1
    procedure :: jm_formFocusGained_1 => InputAutomationJFrame_jm_formFocusGained_1
    procedure :: jm_inputAutomationModuleJListValueChanged_1 => InputAutomationJFrame_jm_inputAutomationModuleJListVal_95365051
    procedure :: jm_stopJMenuItemActionPerformed_1 => InputAutomationJFrame_jm_stopJMenuItemActionPerformed_1
    procedure :: jm_startJMenuItemActionPerformed_1 => InputAutomationJFrame_jm_startJMenuItemActionPerformed_1
    procedure :: jm_getAutomationModuleConfigurationJPanel_0 => InputAutomationJFrame_jm_getAutomationModuleConfigurat_e5d2ae49
    procedure :: jm_setAutomationModuleConfigurationJPanel_1 => InputAutomationJFrame_jm_setAutomationModuleConfigurat_fb39f8be
    procedure :: jm_onAdd_1 => InputAutomationJFrame_jm_onAdd_1
    procedure :: jm_onRemove_1 => InputAutomationJFrame_jm_onRemove_1
    procedure :: jm_onAdd_1b => InputAutomationJFrame_jm_onAdd_1b
    procedure :: jm_onRemove_1b => InputAutomationJFrame_jm_onRemove_1b
  end type

  ! InputAutomationJFrame used as a InputAutomationConfigurationModuleChangeListener
  type, extends(InputAutomationConfigurationModuleChangeListener) :: InputAutomationJFrame_jas_InputAutomationConfiguration_37362e03
    class(InputAutomationJFrame), pointer :: jtarget => null()
  contains
    procedure :: jm_onAdd_1 => InputAutomationJFrame_jas_InputAutomationConfiguration_121bce34
    procedure :: jm_onRemove_1 => InputAutomationJFrame_jas_InputAutomationConfiguration_7cf94575
    procedure :: jm_onAdd_1b => InputAutomationJFrame_jas_InputAutomationConfiguration_315df8ae
    procedure :: jm_onRemove_1b => InputAutomationJFrame_jas_InputAutomationConfiguration_222f698d
  end type

  ! InputAutomationJFrame used as a InputAutomationRobotChangeListener
  type, extends(InputAutomationRobotChangeListener) :: InputAutomationJFrame_jas_InputAutomationRobotChangeListener
    class(InputAutomationJFrame), pointer :: jtarget => null()
  contains
    procedure :: jm_onAdd_1 => InputAutomationJFrame_jas_InputAutomationRobotChangeLi_b7aef10c
    procedure :: jm_onRemove_1 => InputAutomationJFrame_jas_InputAutomationRobotChangeLi_9a5d139d
    procedure :: jm_onAdd_1b => InputAutomationJFrame_jas_InputAutomationRobotChangeLi_3e2f30d6
    procedure :: jm_onRemove_1b => InputAutomationJFrame_jas_InputAutomationRobotChangeLi_b1456065
  end type

  class(InputAutomationJFrame), pointer, save :: InputAutomationJFrame_jcell_INPUTAUTOMATION_JFRAME => null()
  logical, save :: InputAutomationJFrame_jset_INPUTAUTOMATION_JFRAME = .false.

contains

  function InputAutomationJFrame_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InputAutomationJFrame), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InputAutomationJFrame)
      jresult => object
    class is (InputAutomationJFrame_jas_InputAutomationConfiguration_37362e03)
      jresult => object%jtarget
    class is (InputAutomationJFrame_jas_InputAutomationRobotChangeListener)
      jresult => object%jtarget
    end select
  end function

  function InputAutomationJFrame_jas_InputAutomationConfiguration_6401adb2(object) result(jresult)
    class(InputAutomationJFrame), target :: object
    class(InputAutomationJFrame_jas_InputAutomationConfiguration_37362e03), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'InputAutomationJFrame'
    jresult%jtarget => object
  end function

  recursive subroutine InputAutomationJFrame_jas_InputAutomationConfiguration_121bce34(this, j_inputAutomationConfigurationChangeEvent)
    class(InputAutomationJFrame_jas_InputAutomationConfiguration_37362e03), target :: this
    class(InputAutomationRobotChangeEvent), target, optional :: j_inputAutomationConfigurationChangeEvent
    call this%jtarget%jm_onAdd_1(j_inputAutomationConfigurationChangeEvent)
  end subroutine

  recursive subroutine InputAutomationJFrame_jas_InputAutomationConfiguration_7cf94575(this, j_inputAutomationConfigurationChangeEvent)
    class(InputAutomationJFrame_jas_InputAutomationConfiguration_37362e03), target :: this
    class(InputAutomationRobotChangeEvent), target, optional :: j_inputAutomationConfigurationChangeEvent
    call this%jtarget%jm_onRemove_1(j_inputAutomationConfigurationChangeEvent)
  end subroutine

  recursive subroutine InputAutomationJFrame_jas_InputAutomationConfiguration_315df8ae(this, j_inputAutomationConfigurationChangeEvent)
    class(InputAutomationJFrame_jas_InputAutomationConfiguration_37362e03), target :: this
    class(InputAutomationConfigurationModuleChangeEvent), target, optional :: j_inputAutomationConfigurationChangeEvent
    call this%jtarget%jm_onAdd_1b(j_inputAutomationConfigurationChangeEvent)
  end subroutine

  recursive subroutine InputAutomationJFrame_jas_InputAutomationConfiguration_222f698d(this, j_inputAutomationConfigurationChangeEvent)
    class(InputAutomationJFrame_jas_InputAutomationConfiguration_37362e03), target :: this
    class(InputAutomationConfigurationModuleChangeEvent), target, optional :: j_inputAutomationConfigurationChangeEvent
    call this%jtarget%jm_onRemove_1b(j_inputAutomationConfigurationChangeEvent)
  end subroutine

  function InputAutomationJFrame_jas_InputAutomationRobotChangeLi_f3fdd28a(object) result(jresult)
    class(InputAutomationJFrame), target :: object
    class(InputAutomationJFrame_jas_InputAutomationRobotChangeListener), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'InputAutomationJFrame'
    jresult%jtarget => object
  end function

  recursive subroutine InputAutomationJFrame_jas_InputAutomationRobotChangeLi_b7aef10c(this, j_inputAutomationRobotChangeEvent)
    class(InputAutomationJFrame_jas_InputAutomationRobotChangeListener), target :: this
    class(InputAutomationRobotChangeEvent), target, optional :: j_inputAutomationRobotChangeEvent
    call this%jtarget%jm_onAdd_1(j_inputAutomationRobotChangeEvent)
  end subroutine

  recursive subroutine InputAutomationJFrame_jas_InputAutomationRobotChangeLi_9a5d139d(this, j_inputAutomationRobotChangeEvent)
    class(InputAutomationJFrame_jas_InputAutomationRobotChangeListener), target :: this
    class(InputAutomationRobotChangeEvent), target, optional :: j_inputAutomationRobotChangeEvent
    call this%jtarget%jm_onRemove_1(j_inputAutomationRobotChangeEvent)
  end subroutine

  recursive subroutine InputAutomationJFrame_jas_InputAutomationRobotChangeLi_3e2f30d6(this, j_inputAutomationRobotChangeEvent)
    class(InputAutomationJFrame_jas_InputAutomationRobotChangeListener), target :: this
    class(InputAutomationConfigurationModuleChangeEvent), target, optional :: j_inputAutomationRobotChangeEvent
    call this%jtarget%jm_onAdd_1b(j_inputAutomationRobotChangeEvent)
  end subroutine

  recursive subroutine InputAutomationJFrame_jas_InputAutomationRobotChangeLi_b1456065(this, j_inputAutomationRobotChangeEvent)
    class(InputAutomationJFrame_jas_InputAutomationRobotChangeListener), target :: this
    class(InputAutomationConfigurationModuleChangeEvent), target, optional :: j_inputAutomationRobotChangeEvent
    call this%jtarget%jm_onRemove_1b(j_inputAutomationRobotChangeEvent)
  end subroutine

  function InputAutomationJFrame_jstatic_INPUTAUTOMATION_JFRAME() result(jresult)
    class(InputAutomationJFrame), pointer :: jresult
    if (.not. InputAutomationJFrame_jset_INPUTAUTOMATION_JFRAME) then
      InputAutomationJFrame_jset_INPUTAUTOMATION_JFRAME = .true.
    end if
    jresult => InputAutomationJFrame_jcell_INPUTAUTOMATION_JFRAME
  end function

  subroutine InputAutomationJFrame_jsetstatic_INPUTAUTOMATION_JFRAME(jvalue)
    class(InputAutomationJFrame), target, optional :: jvalue
    InputAutomationJFrame_jset_INPUTAUTOMATION_JFRAME = .true.
    if (present(jvalue)) then
      InputAutomationJFrame_jcell_INPUTAUTOMATION_JFRAME => jvalue
    else
      InputAutomationJFrame_jcell_INPUTAUTOMATION_JFRAME => null()
    end if
  end subroutine

  recursive function InputAutomationJFrame_jnew_0() result(this)
    class(InputAutomationJFrame), pointer :: this
    class(URL), pointer :: j_url
    class(ImageIcon), pointer :: j_imageIcon
    character(len=:), allocatable :: jtemp1
    class(JavaHelpUtil), pointer :: jtemp2
    character(len=:), allocatable :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'InputAutomationJFrame'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_inputAutomationModuleConfigurations => InputAutomationModuleConfigurations_jnew_0()
    
    
    
    
    
    this%f_uri => URI_jnew_1('http://geocities.com/allbinary/')
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
        call this%jm_initComponents_0()
        jtemp1 = JR_className(this)
        j_url => jtemp1%jm_getResource_1('/help/Help.hs')
        call this%f_logUtil%jm_putF_3(('URL: ' // JR_toString(j_url)), this, this%f_commonStrings%f_CONSTRUCTOR)
        jtemp2 => JavaHelpUtil_jm_getInstance_0()
        this%f_helpSet => jtemp2%jm_getHelpSet_1(j_url)
        jtemp3 = JR_className(this)
        j_url => jtemp3%jm_getResource_1('/resources/allbinaryicon8bit.jpg')
        j_imageIcon => ImageIcon_jnew_1(j_url)
        call this%jm_setIconImage_1(j_imageIcon%jm_getImage_0())
        call this%jm_init_0()
  end function

  recursive subroutine InputAutomationJFrame_jm_helpSetAdded_1(this, j_helpSetEvent)
    class(InputAutomationJFrame), target :: this
    class(HelpSetEvent), target, optional :: j_helpSetEvent
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_helpSet%jm_add_1(j_helpSetEvent%jm_getHelpSet_0())
  end subroutine

  recursive subroutine InputAutomationJFrame_jm_helpSetRemoved_1(this, j_helpSetEvent)
    class(InputAutomationJFrame), target :: this
    class(HelpSetEvent), target, optional :: j_helpSetEvent
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardRef => this%f_helpSet%jm_remove_1(j_helpSetEvent%jm_getHelpSet_0())
  end subroutine

  recursive subroutine InputAutomationJFrame_jm_init_0(this)
    class(InputAutomationJFrame), target :: this
    class(InputAutomationConfigurationFactory), pointer :: j_inputAutomationConfigurationFactory
    class(JObject), pointer :: j_inputAutomationModuleConfigurationList
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_inputAutomationConfigurationFactory => InputAutomationConfigurationFactory_jm_getInstance_0()
        call j_inputAutomationConfigurationFactory%jm_init_1(InputAutomationClientInformationFactory_jm_getInstance_0())
        j_inputAutomationModuleConfigurationList => j_inputAutomationConfigurationFactory%f_inputAutomationConfiguration%jm_getInputAutomationModuleConfigurationList_0()
        if ((.not. associated(j_inputAutomationModuleConfigurationList))) then
            continue
        else
            this%f_inputAutomationModuleConfigurations => InputAutomationModuleConfigurations_jnew_1(j_inputAutomationModuleConfigurationList)
        end if
        this%f_inputAutomationModuleFactory => InputAutomationModuleFactoryFactory_jnew_2(this%f_inputAutomationModuleConfigurations, this)
        call JListSwingWorker_jnew_2(this%f_inputAutomationModuleJList, this%f_inputAutomationModuleFactory%jm_getListModel_0())%jm_execute_0()
        call this%f_gameRobotJTabbedPane%jm_setEnabledAt_2(1, .false.)
        call this%f_gameRobotJTabbedPane%jm_setSelectedIndex_1(0)
  end subroutine

  recursive subroutine InputAutomationJFrame_jm_initComponents_0(this)
    class(InputAutomationJFrame), target :: this
    class(GroupLayout), pointer :: j_noModuleSelectedJDialogLayout
    class(GroupLayout), pointer :: j_inputAutomationModuleJPanelLayout
    class(GroupLayout), pointer :: j_automationModuleConfigurationJPanelLayout
    class(GroupLayout), pointer :: j_layout
    class(JObject), pointer :: jtemp4
    class(JObject), pointer :: jtemp5
    class(JObject), pointer :: jtemp6
    class(JObject), pointer :: jtemp7
    class(JObject), pointer :: jtemp8
    class(JObject), pointer :: jtemp9
    class(JObject), pointer :: jtemp10
    class(JObject), pointer :: jtemp11
    class(JObject), pointer :: jtemp12
    class(JObject), pointer :: jtemp13
    class(JObject), pointer :: jtemp14
    class(JObject), pointer :: jtemp15
    class(JObject), pointer :: jtemp16
    class(JObject), pointer :: jtemp17
    class(JObject), pointer :: jtemp18
    class(JObject), pointer :: jtemp19
    class(JObject), pointer :: jtemp20
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_noModuleSelectedJDialog => JDialog_jnew_0()
        this%f_noModuleSelectedJLabel => JLabel_jnew_0()
        this%f_gameRobotJTabbedPane => JTabbedPane_jnew_0()
        this%f_inputAutomationModuleJPanel => JPanel_jnew_0()
        this%f_jScrollPane1 => JScrollPane_jnew_0()
        this%f_inputAutomationModuleJList => JList_jnew_0()
        this%f_automationModuleConfigurationJPanel => JPanel_jnew_0()
        this%f_mainJMenuBar => JMenuBar_jnew_0()
        this%f_processingJMenu => JMenu_jnew_0()
        this%f_startJMenuItem => JMenuItem_jnew_0()
        this%f_stopJMenuItem => JMenuItem_jnew_0()
        this%f_optionsJMenu => JMenu_jnew_0()
        this%f_stopOnFocusJCheckBoxMenuItem => JCheckBoxMenuItem_jnew_0()
        this%f_toolsJMenu => JMenu_jnew_0()
        this%f_helpJMenuItem => JMenuItem_jnew_0()
        this%f_updatesJMenuItem => JMenuItem_jnew_0()
        this%f_subscriptionJMenuItem => JMenuItem_jnew_0()
        this%f_modulesJMenuItem => JMenuItem_jnew_0()
        this%f_aboutJMenuItem => JMenuItem_jnew_0()
        call this%f_noModuleSelectedJDialog%jm_setMinimumSize_1(Dimension_jnew_2(200, 100))
        call this%f_noModuleSelectedJLabel%jm_setText_1('Please Select A Module')
        j_noModuleSelectedJDialogLayout => GroupLayout_jnew_1(this%f_noModuleSelectedJDialog%jm_getContentPane_0())
        jtemp4 => this%f_noModuleSelectedJDialog%jm_getContentPane_0()
        call jtemp4%jm_setLayout_1(j_noModuleSelectedJDialogLayout)
        associate (jstatic_N87395 => GroupLayout_jstatic_Alignment())
        jtemp8 => j_noModuleSelectedJDialogLayout%jm_createSequentialGroup_0()
        jtemp7 => jtemp8%jm_addContainerGap_0()
        jtemp6 => jtemp7%jm_addComponent_1(this%f_noModuleSelectedJLabel)
        jtemp5 => j_noModuleSelectedJDialogLayout%jm_createParallelGroup_1(jstatic_N87395%f_LEADING)
        call j_noModuleSelectedJDialogLayout%jm_setHorizontalGroup_1(jtemp5%jm_addGroup_1(jtemp6%jm_addContainerGap_2(GroupLayout_jstatic_DEFAULT_SIZE(), Short_jstatic_MAX_VALUE())))
        end associate
        associate (jstatic_N87558 => GroupLayout_jstatic_Alignment(), jstatic_N87594 => GroupLayout_jstatic_Alignment())
        jtemp9 => j_noModuleSelectedJDialogLayout%jm_createParallelGroup_1(jstatic_N87558%f_LEADING)
        call j_noModuleSelectedJDialogLayout%jm_setVerticalGroup_1(jtemp9%jm_addComponent_5(this%f_noModuleSelectedJLabel, jstatic_N87594%f_TRAILING, GroupLayout_jstatic_DEFAULT_SIZE(), 48, Short_jstatic_MAX_VALUE()))
        end associate
        call this%jm_setDefaultCloseOperation_1(WindowConstants_jstatic_EXIT_ON_CLOSE())
        call this%jm_setMinimumSize_1(Dimension_jnew_2(325, 215))
        call this%jm_setResizable_1(.false.)
        call this%jm_addWindowFocusListener_1(WindowFocusListener_jnew_0())
        call this%jm_addFocusListener_1(FocusAdapter_jnew_0())
        call this%f_gameRobotJTabbedPane%jm_setMinimumSize_1(Dimension_jnew_2(320, 200))
        call this%f_inputAutomationModuleJList%jm_setMinimumSize_1(Dimension_jnew_2(200, 0))
        call this%f_inputAutomationModuleJList%jm_addListSelectionListener_1(ListSelectionListener_jnew_0())
        call this%f_jScrollPane1%jm_setViewportView_1(this%f_inputAutomationModuleJList)
        j_inputAutomationModuleJPanelLayout => GroupLayout_jnew_1(this%f_inputAutomationModuleJPanel)
        call this%f_inputAutomationModuleJPanel%jm_setLayout_1(j_inputAutomationModuleJPanelLayout)
        associate (jstatic_N88457 => GroupLayout_jstatic_Alignment())
        jtemp12 => j_inputAutomationModuleJPanelLayout%jm_createSequentialGroup_0()
        jtemp11 => jtemp12%jm_addComponent_4(this%f_jScrollPane1, GroupLayout_jstatic_PREFERRED_SIZE(), 199, GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp10 => j_inputAutomationModuleJPanelLayout%jm_createParallelGroup_1(jstatic_N88457%f_LEADING)
        call j_inputAutomationModuleJPanelLayout%jm_setHorizontalGroup_1(jtemp10%jm_addGroup_1(jtemp11%jm_addContainerGap_2(367, Short_jstatic_MAX_VALUE())))
        end associate
        associate (jstatic_N88636 => GroupLayout_jstatic_Alignment())
        jtemp15 => j_inputAutomationModuleJPanelLayout%jm_createSequentialGroup_0()
        jtemp14 => jtemp15%jm_addComponent_4(this%f_jScrollPane1, GroupLayout_jstatic_PREFERRED_SIZE(), 330, GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp13 => j_inputAutomationModuleJPanelLayout%jm_createParallelGroup_1(jstatic_N88636%f_LEADING)
        call j_inputAutomationModuleJPanelLayout%jm_setVerticalGroup_1(jtemp13%jm_addGroup_1(jtemp14%jm_addContainerGap_2(GroupLayout_jstatic_DEFAULT_SIZE(), Short_jstatic_MAX_VALUE())))
        end associate
        call this%f_gameRobotJTabbedPane%jm_addTab_2('Modules', this%f_inputAutomationModuleJPanel)
        j_automationModuleConfigurationJPanelLayout => GroupLayout_jnew_1(this%f_automationModuleConfigurationJPanel)
        call this%f_automationModuleConfigurationJPanel%jm_setLayout_1(j_automationModuleConfigurationJPanelLayout)
        associate (jstatic_N88952 => GroupLayout_jstatic_Alignment())
        jtemp16 => j_automationModuleConfigurationJPanelLayout%jm_createParallelGroup_1(jstatic_N88952%f_LEADING)
        call j_automationModuleConfigurationJPanelLayout%jm_setHorizontalGroup_1(jtemp16%jm_addGap_3(0, 566, Short_jstatic_MAX_VALUE()))
        end associate
        associate (jstatic_N89053 => GroupLayout_jstatic_Alignment())
        jtemp17 => j_automationModuleConfigurationJPanelLayout%jm_createParallelGroup_1(jstatic_N89053%f_LEADING)
        call j_automationModuleConfigurationJPanelLayout%jm_setVerticalGroup_1(jtemp17%jm_addGap_3(0, 334, Short_jstatic_MAX_VALUE()))
        end associate
        call this%f_gameRobotJTabbedPane%jm_addTab_2('Configuration', this%f_automationModuleConfigurationJPanel)
        call this%f_processingJMenu%jm_setText_1('Processing')
        call this%f_processingJMenu%jm_setToolTipText_1('Set module processing state')
        call this%f_startJMenuItem%jm_setText_1(this%f_commonStrings%f_START)
        call this%f_startJMenuItem%jm_addActionListener_1(ActionListener_jnew_0())
        jdiscardBoolean = this%f_processingJMenu%jm_add_1(this%f_startJMenuItem)
        call this%f_stopJMenuItem%jm_setText_1('Stop')
        call this%f_stopJMenuItem%jm_addActionListener_1(ActionListener_jnew_0())
        jdiscardBoolean = this%f_processingJMenu%jm_add_1(this%f_stopJMenuItem)
        jdiscardBoolean = this%f_mainJMenuBar%jm_add_1(this%f_processingJMenu)
        call this%f_optionsJMenu%jm_setText_1('Options')
        call this%f_optionsJMenu%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_stopOnFocusJCheckBoxMenuItem%jm_setSelected_1(.true.)
        call this%f_stopOnFocusJCheckBoxMenuItem%jm_setEnabled_1(.false.)
        call this%f_stopOnFocusJCheckBoxMenuItem%jm_setLabel_1('Stop Module On Focus')
        call this%f_stopOnFocusJCheckBoxMenuItem%jm_addActionListener_1(ActionListener_jnew_0())
        jdiscardBoolean = this%f_optionsJMenu%jm_add_1(this%f_stopOnFocusJCheckBoxMenuItem)
        jdiscardBoolean = this%f_mainJMenuBar%jm_add_1(this%f_optionsJMenu)
        call this%f_toolsJMenu%jm_setText_1('Help')
        call this%f_helpJMenuItem%jm_setText_1('Help')
        call this%f_helpJMenuItem%jm_addActionListener_1(ActionListener_jnew_0())
        jdiscardBoolean = this%f_toolsJMenu%jm_add_1(this%f_helpJMenuItem)
        call this%f_updatesJMenuItem%jm_setText_1('Updates')
        call this%f_updatesJMenuItem%jm_addActionListener_1(ActionListener_jnew_0())
        jdiscardBoolean = this%f_toolsJMenu%jm_add_1(this%f_updatesJMenuItem)
        call this%f_subscriptionJMenuItem%jm_setText_1('Subscription')
        call this%f_subscriptionJMenuItem%jm_addActionListener_1(ActionListener_jnew_0())
        jdiscardBoolean = this%f_toolsJMenu%jm_add_1(this%f_subscriptionJMenuItem)
        call this%f_modulesJMenuItem%jm_setText_1('Module Manager')
        call this%f_modulesJMenuItem%jm_addActionListener_1(ActionListener_jnew_0())
        jdiscardBoolean = this%f_toolsJMenu%jm_add_1(this%f_modulesJMenuItem)
        call this%f_aboutJMenuItem%jm_setText_1('About')
        call this%f_aboutJMenuItem%jm_addActionListener_1(ActionListener_jnew_0())
        jdiscardBoolean = this%f_toolsJMenu%jm_add_1(this%f_aboutJMenuItem)
        jdiscardBoolean = this%f_mainJMenuBar%jm_add_1(this%f_toolsJMenu)
        call this%jm_setJMenuBar_1(this%f_mainJMenuBar)
        j_layout => GroupLayout_jnew_1(this%jm_getContentPane_0())
        jtemp18 => this%jm_getContentPane_0()
        call jtemp18%jm_setLayout_1(j_layout)
        associate (jstatic_N91122 => GroupLayout_jstatic_Alignment(), jstatic_N91158 => GroupLayout_jstatic_Alignment())
        jtemp19 => j_layout%jm_createParallelGroup_1(jstatic_N91122%f_LEADING)
        call j_layout%jm_setHorizontalGroup_1(jtemp19%jm_addComponent_5(this%f_gameRobotJTabbedPane, jstatic_N91158%f_TRAILING, GroupLayout_jstatic_DEFAULT_SIZE(), 571, Short_jstatic_MAX_VALUE()))
        end associate
        associate (jstatic_N91267 => GroupLayout_jstatic_Alignment(), jstatic_N91303 => GroupLayout_jstatic_Alignment())
        jtemp20 => j_layout%jm_createParallelGroup_1(jstatic_N91267%f_LEADING)
        call j_layout%jm_setVerticalGroup_1(jtemp20%jm_addComponent_5(this%f_gameRobotJTabbedPane, jstatic_N91303%f_TRAILING, GroupLayout_jstatic_DEFAULT_SIZE(), 359, Short_jstatic_MAX_VALUE()))
        end associate
        call this%jm_pack_0()
  end subroutine

  recursive subroutine InputAutomationJFrame_jm_subscriptionJMenuItemActionPerformed_1(this, j_evt)
    class(InputAutomationJFrame), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(Desktop), pointer :: jtemp21
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp21 => Desktop_jm_getDesktop_0()
            call jtemp21%jm_browse_1(this%f_uri)
  end subroutine

  recursive subroutine InputAutomationJFrame_jm_updatesJMenuItemActionPerformed_1(this, j_evt)
    class(InputAutomationJFrame), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(Desktop), pointer :: jtemp22
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp22 => Desktop_jm_getDesktop_0()
            call jtemp22%jm_browse_1(this%f_uri)
  end subroutine

  recursive subroutine InputAutomationJFrame_jm_aboutJMenuItemActionPerformed_1(this, j_evt)
    class(InputAutomationJFrame), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JDialog), pointer :: j_textJDialog
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_textJDialog => BasicTextJDialog_jnew_1('Copyright (c) 2002-2007 AllBinary')
        call j_textJDialog%jm_setVisible_1(.true.)
        call j_textJDialog%jm_setLocationRelativeTo_1(this)
  end subroutine

  recursive subroutine InputAutomationJFrame_jm_modulesJMenuItemActionPerformed_1(this, j_evt)
    class(InputAutomationJFrame), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(DesktopBundle), pointer :: jtemp23
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp23 => DesktopBundle_jnew_0()
            call jtemp23%jm_start_0()
  end subroutine

  recursive subroutine InputAutomationJFrame_jm_helpJMenuItemActionPerformed_1(this, j_evt)
    class(InputAutomationJFrame), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JavaHelpUtil), pointer :: jtemp24
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp24 => JavaHelpUtil_jm_getInstance_0()
        call jtemp24%jm_show_1(this%f_helpSet)
  end subroutine

  recursive subroutine InputAutomationJFrame_jm_stopOnFocusJCheckBoxMenuItemA_9441caf3(this, j_evt)
    class(InputAutomationJFrame), target :: this
    class(ActionEvent), target, optional :: j_evt
    continue
  end subroutine

  recursive subroutine InputAutomationJFrame_jm_optionsJMenuActionPerformed_1(this, j_evt)
    class(InputAutomationJFrame), target :: this
    class(ActionEvent), target, optional :: j_evt
    continue
  end subroutine

  recursive subroutine InputAutomationJFrame_jm_formWindowLostFocus_1(this, j_evt)
    class(InputAutomationJFrame), target :: this
    class(WindowEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3('Nothing', this, 'focusLost')
  end subroutine

  recursive subroutine InputAutomationJFrame_jm_formWindowGainedFocus_1(this, j_evt)
    class(InputAutomationJFrame), target :: this
    class(WindowEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (this%f_stopOnFocusJCheckBoxMenuItem%jm_isSelected_0()) then
            call this%f_logUtil%jm_putF_3('Stopping', this, 'focusGained')
            if (associated(this%f_runnableInterface)) then
                call this%f_runnableInterface%jm_setRunning_1(.false.)
            end if
        end if
  end subroutine

  recursive subroutine InputAutomationJFrame_jm_formFocusLost_1(this, j_evt)
    class(InputAutomationJFrame), target :: this
    class(FocusEvent), target, optional :: j_evt
    continue
  end subroutine

  recursive subroutine InputAutomationJFrame_jm_formFocusGained_1(this, j_evt)
    class(InputAutomationJFrame), target :: this
    class(FocusEvent), target, optional :: j_evt
    continue
  end subroutine

  recursive subroutine InputAutomationJFrame_jm_inputAutomationModuleJListVal_95365051(this, j_evt)
    class(InputAutomationJFrame), target :: this
    class(ListSelectionEvent), target, optional :: j_evt
    character(len=:), allocatable :: j_gameAutomationRobotModuleNameString
    class(GroupLayout), pointer :: j_layout
    class(JPanel), pointer :: jtemp25
    class(JPanel), pointer :: jtemp26
    class(JObject), pointer :: jtemp27
    class(JObject), pointer :: jtemp28
    class(JObject), pointer :: jtemp29
    class(JObject), pointer :: jtemp30
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_gameAutomationRobotModuleNameString = JR_toString(this%f_inputAutomationModuleJList%jm_getSelectedValue_0())
            if (.true.) then
                this%f_inputAutomationModuleInterface => this%f_inputAutomationModuleFactory%jm_getInstance_1(j_gameAutomationRobotModuleNameString)
                jtemp25 => this%jm_getAutomationModuleConfigurationJPanel_0()
                call jtemp25%jm_removeAll_0()
                jtemp26 => this%jm_getAutomationModuleConfigurationJPanel_0()
                j_layout => GroupLayout_jcast(jtemp26%jm_getLayout_0())
                associate (jstatic_N93183 => GroupLayout_jstatic_Alignment())
                jtemp28 => j_layout%jm_createParallelGroup_1(jstatic_N93183%f_LEADING)
                jtemp27 => jtemp28%jm_addGap_3(0, 395, Short_jstatic_MAX_VALUE())
                call j_layout%jm_setHorizontalGroup_1(jtemp27%jm_addComponent_4(this%f_inputAutomationModuleInterface%jm_getConfigurationJPanel_0(), GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE()))
                end associate
                associate (jstatic_N93362 => GroupLayout_jstatic_Alignment())
                jtemp30 => j_layout%jm_createParallelGroup_1(jstatic_N93362%f_LEADING)
                jtemp29 => jtemp30%jm_addGap_3(0, 256, Short_jstatic_MAX_VALUE())
                call j_layout%jm_setVerticalGroup_1(jtemp29%jm_addComponent_4(this%f_inputAutomationModuleInterface%jm_getConfigurationJPanel_0(), GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE()))
                end associate
                call this%f_gameRobotJTabbedPane%jm_setEnabledAt_2(1, .true.)
                call this%f_logUtil%jm_putF_3((('Setting Module: ' // j_gameAutomationRobotModuleNameString) // ' and Configuration JPanel'), this, 'gameAutomationRobotModuleJListValueChanged')
            else
                call this%f_logUtil%jm_putF_3('Module name was null', this, 'gameAutomationRobotModuleJListValueChanged')
                call this%f_gameRobotJTabbedPane%jm_setEnabledAt_2(1, .false.)
            end if
  end subroutine

  recursive subroutine InputAutomationJFrame_jm_stopJMenuItemActionPerformed_1(this, j_evt)
    class(InputAutomationJFrame), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (associated(this%f_runnableInterface)) then
            call this%f_runnableInterface%jm_setRunning_1(.false.)
        else
            call this%f_noModuleSelectedJDialog%jm_setVisible_1(.true.)
            call this%f_noModuleSelectedJDialog%jm_setLocationRelativeTo_1(this)
        end if
  end subroutine

  recursive subroutine InputAutomationJFrame_jm_startJMenuItemActionPerformed_1(this, j_evt)
    class(InputAutomationJFrame), target :: this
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
            call this%f_logUtil%jm_putF_3('Starting', this, 'startJMenuItemActionPerformed')
            if (associated(this%f_inputAutomationModuleInterface)) then
                this%f_runnableInterface => this%f_inputAutomationModuleInterface%jm_getInstance_0()
                if (associated(this%f_runnableInterface)) then
                    this%f_thread => Thread_jnew_1(this%f_runnableInterface)
                    call this%f_thread%jm_setPriority_1((Thread_jstatic_MIN_PRIORITY() + 1))
                    call this%f_thread%jm_start_0()
                else
                    call this%f_logUtil%jm_putF_3('Runnnable was null', this, 'startJMenuItemActionPerformed')
                    call this%f_noModuleSelectedJDialog%jm_setVisible_1(.true.)
                    call this%f_noModuleSelectedJDialog%jm_setLocationRelativeTo_1(this)
                end if
            else
                call this%f_logUtil%jm_putF_3('InputAutomationModuleInterface was null', this, 'startJMenuItemActionPerformed')
                call this%f_noModuleSelectedJDialog%jm_setVisible_1(.true.)
                call this%f_noModuleSelectedJDialog%jm_setLocationRelativeTo_1(this)
            end if
  end subroutine

  recursive function InputAutomationJFrame_jm_getInstance_0() result(jresult)
    class(InputAutomationJFrame), pointer :: jresult
        jresult => InputAutomationJFrame_jstatic_INPUTAUTOMATION_JFRAME()
        return
  end function

  recursive subroutine InputAutomationJFrame_jm_destroy_0()
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N94666 => InputAutomationJFrame_jstatic_INPUTAUTOMATION_JFRAME())
        call jstatic_N94666%jm_setVisible_1(.false.)
        end associate
  end subroutine

  recursive subroutine InputAutomationJFrame_jm_create_1(j_inputAutomationBundleActivatorListenerInterface)
    class(InputAutomationBundleActivatorListenerInterface), target, optional :: j_inputAutomationBundleActivatorListenerInterface
    class(AppUrlGlobals), pointer :: j_appUrlGlobals
    class(LogUtil), pointer :: j_logUtil
    class(CommonStrings), pointer :: j_commonStrings
    character(len=:), allocatable :: jtemp31
    class(InputRobotFactory), pointer :: jtemp32
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call LogConfigTypeFactory_jm_getInstance_0()
        j_appUrlGlobals => AppUrlGlobals_jnew_0()
        call j_appUrlGlobals%jm_setWebappPath_1('G:/mnt/bc/mydev/work_automation/automation/run/')
        call URLGLOBALS_jm_init_1(j_appUrlGlobals)
        jtemp31 = JR_className(j_appUrlGlobals)
        call WebappClassLoaderInfo_jm_setLoader_1(jtemp31%jm_getClassLoader_0())
        call EventQueue_jm_invokeLater_1(ARunnable_jnew_0())
  end subroutine

  recursive subroutine InputAutomationJFrame_jm_main_1(j_args)
    type(JString) :: j_args(:)
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call InputAutomationJFrame_jm_create_1(null())
  end subroutine

  recursive function InputAutomationJFrame_jm_getAutomationModuleConfigurat_e5d2ae49(this) result(jresult)
    class(InputAutomationJFrame), target :: this
    class(JPanel), pointer :: jresult
        jresult => this%f_automationModuleConfigurationJPanel
        return
  end function

  recursive subroutine InputAutomationJFrame_jm_setAutomationModuleConfigurat_fb39f8be(this, j_automationModuleConfigurationJPanel)
    class(InputAutomationJFrame), target :: this
    class(JPanel), target, optional :: j_automationModuleConfigurationJPanel
        this%f_automationModuleConfigurationJPanel => j_automationModuleConfigurationJPanel
  end subroutine

  recursive subroutine InputAutomationJFrame_jm_onAdd_1(this, j_inputAutomationRobotChangeEvent)
    class(InputAutomationJFrame), target :: this
    class(InputAutomationRobotChangeEvent), target, optional :: j_inputAutomationRobotChangeEvent
    class(InputRobotFactory), pointer :: jtemp33
    class(InputAutomationRobotInterfaceWrapper), pointer :: jtemp34
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'onAdd')
            jtemp34 => j_inputAutomationRobotChangeEvent%jm_getInputAutomationRobotInterfaceWrapper_0()
            jtemp33 => InputRobotFactory_jm_getInstance_0()
            call jtemp33%jm_add_1(jtemp34%jm_getInputRobotInterface_0())
  end subroutine

  recursive subroutine InputAutomationJFrame_jm_onRemove_1(this, j_inputAutomationRobotChangeEvent)
    class(InputAutomationJFrame), target :: this
    class(InputAutomationRobotChangeEvent), target, optional :: j_inputAutomationRobotChangeEvent
    class(InputRobotFactory), pointer :: jtemp35
    class(InputAutomationRobotInterfaceWrapper), pointer :: jtemp36
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'onRemove')
            jtemp36 => j_inputAutomationRobotChangeEvent%jm_getInputAutomationRobotInterfaceWrapper_0()
            jtemp35 => InputRobotFactory_jm_getInstance_0()
            call jtemp35%jm_add_1(jtemp36%jm_getInputRobotInterface_0())
  end subroutine

  recursive subroutine InputAutomationJFrame_jm_onAdd_1b(this, j_inputAutomationConfigurationChangeEvent)
    class(InputAutomationJFrame), target :: this
    class(InputAutomationConfigurationModuleChangeEvent), target, optional :: j_inputAutomationConfigurationChangeEvent
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'onAdd')
            call this%f_inputAutomationModuleConfigurations%jm_add_1(j_inputAutomationConfigurationChangeEvent%jm_getInputAutomationModuleConfiguration_0())
            call this%jm_init_0()
  end subroutine

  recursive subroutine InputAutomationJFrame_jm_onRemove_1b(this, j_inputAutomationConfigurationChangeEvent)
    class(InputAutomationJFrame), target :: this
    class(InputAutomationConfigurationModuleChangeEvent), target, optional :: j_inputAutomationConfigurationChangeEvent
    class(InputAutomationConfiguration), pointer :: j_inputAutomationConfiguration
    class(JObject), pointer :: j_inputAutomationModuleConfigurationList
    class(LogUtil), pointer :: j_logUtil
    class(CommonStrings), pointer :: j_commonStrings
    class(InputAutomationModuleConfigurations), pointer :: j_inputAutomationModuleConfigurations
    class(InputAutomationConfigurationFactory), pointer :: jtemp37
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'onRemove')
            jtemp37 => InputAutomationConfigurationFactory_jm_getInstance_0()
            j_inputAutomationConfiguration => jtemp37%f_inputAutomationConfiguration
            j_inputAutomationModuleConfigurationList => j_inputAutomationConfiguration%jm_getInputAutomationModuleConfigurationList_0()
            if ((.not. associated(j_inputAutomationModuleConfigurationList))) then
                j_logUtil => LogUtil_jm_getInstance_0()
                j_commonStrings => CommonStrings_jm_getInstance_0()
                call j_logUtil%jm_putF_3(('inputAutomationModuleConfigurationList: ' // JR_toString(j_inputAutomationModuleConfigurationList)), this, j_commonStrings%f_INIT)
                error stop JR_toString(JR_newJObject('Exception'))
            end if
            j_inputAutomationModuleConfigurations => InputAutomationModuleConfigurations_jnew_1(j_inputAutomationConfiguration%jm_getInputAutomationModuleConfigurationList_0())
            call j_inputAutomationModuleConfigurations%jm_remove_1(j_inputAutomationConfigurationChangeEvent%jm_getInputAutomationModuleConfiguration_0())
            call this%jm_init_0()
  end subroutine
end module InputAutomationJFrame_m

function InputAutomationJFrame_jnew_0_jext() result(this)
  use InputAutomationJFrame_m, only: JObject, InputAutomationJFrame_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => InputAutomationJFrame_jnew_0()
end function

