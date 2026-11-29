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
! package org.allbinary.gui.dialog
module BasicTextJDialog_m
  use JR_m
  use ARunnable_m
  use EventQueue_m
  use Frame_m
  use ActionEvent_m
  use ActionListener_m
  use Short_m
  use CloseJDialogListenerInterface_m
  implicit none

  type, extends(JDialog) :: BasicTextJDialog
    class(CloseJDialogListenerInterface), pointer :: f_closeListenerInterface => null()
    class(JButton), pointer :: f_jButton1 => null()
    class(JLabel), pointer :: f_textJLabel => null()
  contains
    procedure :: jm_setText_1 => BasicTextJDialog_jm_setText_1
    procedure :: jm_addCloseListener_1 => BasicTextJDialog_jm_addCloseListener_1
    procedure :: jm_initComponents_0 => BasicTextJDialog_jm_initComponents_0
    procedure :: jm_jButton1ActionPerformed_1 => BasicTextJDialog_jm_jButton1ActionPerformed_1
  end type


contains

  function BasicTextJDialog_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicTextJDialog), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicTextJDialog)
      jresult => object
    end select
  end function

  recursive function BasicTextJDialog_jnew_3(j_parent, j_modal, j_text) result(this)
    class(Frame), target, optional :: j_parent
    logical, value :: j_modal
    character(len=*), intent(in) :: j_text
    class(BasicTextJDialog), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'BasicTextJDialog'
    
    
    
        continue ! super()
        call this%jm_initComponents_0()
        call this%jm_setText_1(j_text)
  end function

  recursive function BasicTextJDialog_jnew_1(j_text) result(this)
    character(len=*), intent(in) :: j_text
    class(BasicTextJDialog), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'BasicTextJDialog'
    
    
    
        call this%jm_initComponents_0()
        call this%f_textJLabel%jm_setText_1(j_text)
  end function

  recursive subroutine BasicTextJDialog_jm_setText_1(this, j_text)
    class(BasicTextJDialog), target :: this
    character(len=*), intent(in) :: j_text
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_textJLabel%jm_setText_1(j_text)
  end subroutine

  recursive subroutine BasicTextJDialog_jm_addCloseListener_1(this, j_closeListenerInterface)
    class(BasicTextJDialog), target :: this
    class(CloseJDialogListenerInterface), target, optional :: j_closeListenerInterface
        this%f_closeListenerInterface => j_closeListenerInterface
  end subroutine

  recursive subroutine BasicTextJDialog_jm_initComponents_0(this)
    class(BasicTextJDialog), target :: this
    class(GroupLayout), pointer :: j_layout
    class(JObject), pointer :: jtemp1
    class(JObject), pointer :: jtemp2
    class(JObject), pointer :: jtemp3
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
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_jButton1 => JButton_jnew_0()
        this%f_textJLabel => JLabel_jnew_0()
        call this%jm_setDefaultCloseOperation_1(WindowConstants_jstatic_DISPOSE_ON_CLOSE())
        call this%f_jButton1%jm_setText_1('OK')
        call this%f_jButton1%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_textJLabel%jm_setText_1('No Text Set')
        j_layout => GroupLayout_jnew_1(this%jm_getContentPane_0())
        jtemp1 => this%jm_getContentPane_0()
        call jtemp1%jm_setLayout_1(j_layout)
        associate (jstatic_N70798 => GroupLayout_jstatic_Alignment(), jstatic_N70889 => GroupLayout_jstatic_Alignment())
        jtemp8 => j_layout%jm_createSequentialGroup_0()
        jtemp7 => jtemp8%jm_addGap_3(80, 80, 80)
        jtemp10 => j_layout%jm_createSequentialGroup_0()
        jtemp9 => jtemp10%jm_addContainerGap_0()
        jtemp6 => j_layout%jm_createParallelGroup_1(jstatic_N70889%f_LEADING)
        jtemp5 => jtemp6%jm_addGroup_1(jtemp7%jm_addComponent_1(this%f_jButton1))
        jtemp4 => j_layout%jm_createSequentialGroup_0()
        jtemp3 => jtemp4%jm_addGroup_1(jtemp5%jm_addGroup_1(jtemp9%jm_addComponent_4(this%f_textJLabel, GroupLayout_jstatic_DEFAULT_SIZE(), 184, Short_jstatic_MAX_VALUE())))
        jtemp2 => j_layout%jm_createParallelGroup_1(jstatic_N70798%f_LEADING)
        call j_layout%jm_setHorizontalGroup_1(jtemp2%jm_addGroup_1(jtemp3%jm_addContainerGap_0()))
        end associate
        associate (jstatic_N71112 => GroupLayout_jstatic_Alignment())
        jtemp15 => j_layout%jm_createSequentialGroup_0()
        jtemp14 => jtemp15%jm_addGap_3(20, 20, 20)
        jtemp13 => jtemp14%jm_addComponent_4(this%f_textJLabel, GroupLayout_jstatic_PREFERRED_SIZE(), 20, GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp12 => jtemp13%jm_addGap_3(30, 30, 30)
        jtemp11 => j_layout%jm_createParallelGroup_1(jstatic_N71112%f_LEADING)
        call j_layout%jm_setVerticalGroup_1(jtemp11%jm_addGroup_1(jtemp12%jm_addComponent_1(this%f_jButton1)))
        end associate
        call this%jm_pack_0()
  end subroutine

  recursive subroutine BasicTextJDialog_jm_jButton1ActionPerformed_1(this, j_evt)
    class(BasicTextJDialog), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_setVisible_1(.false.)
        if (associated(this%f_closeListenerInterface)) then
            call this%f_closeListenerInterface%jm_onClose_0()
        end if
  end subroutine

  recursive subroutine BasicTextJDialog_jm_main_1(j_args)
    type(JString) :: j_args(:)
    class(BasicTextJDialog), pointer :: jtemp16
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call EventQueue_jm_invokeLater_1(ARunnable_jnew_0())
  end subroutine
end module BasicTextJDialog_m

function BasicTextJDialog_jnew_1_jext(p1) result(this)
  use BasicTextJDialog_m, only: JObject, BasicTextJDialog_jnew_1
  implicit none
      character(len=*), intent(in) :: p1
  class(JObject), pointer :: this
  this => BasicTextJDialog_jnew_1(p1)
end function

