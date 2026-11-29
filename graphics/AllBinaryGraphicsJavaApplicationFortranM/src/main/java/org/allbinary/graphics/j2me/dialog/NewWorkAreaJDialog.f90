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
! package org.allbinary.graphics.j2me.dialog
module NewWorkAreaJDialog_m
  use JR_m
  use ActionEvent_m
  use ActionListener_m
  use GraphicsException_m
  use MyFrame_m
  use WorkAreaJPanel_m
  use WorkAreaJPanelInterface_m
  use Frame_m
  use WindowAdapter_m
  use WindowEvent_m
  use Integer_m
  use Dimension_m
  use JTextField_m
  use JButton_m
  use GridLayout_m
  use JLabel_m
  implicit none

  type, extends(JDialog) :: NewWorkAreaJDialog
    class(MyFrame), pointer :: f_parent => null()
    class(Dimension), pointer :: f_dimension => null()
    class(JTextField), pointer :: f_xSizeJTextField => null()
    class(JTextField), pointer :: f_ySizeJTextField => null()
    class(JTextField), pointer :: f_nameJTextField => null()
  contains
    procedure :: jm_disposeNewDialog_0 => NewWorkAreaJDialog_jm_disposeNewDialog_0
    procedure :: jm_initComponents_0 => NewWorkAreaJDialog_jm_initComponents_0
    procedure :: jm_closeDialog_1 => NewWorkAreaJDialog_jm_closeDialog_1
  end type


contains

  function NewWorkAreaJDialog_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NewWorkAreaJDialog), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NewWorkAreaJDialog)
      jresult => object
    end select
  end function

  recursive function NewWorkAreaJDialog_jnew_4(j_parent, j_modal, j_dimension, j_newName) result(this)
    class(MyFrame), target, optional :: j_parent
    logical, value :: j_modal
    class(Dimension), target, optional :: j_dimension
    character(len=*), intent(in) :: j_newName
    class(NewWorkAreaJDialog), pointer :: this
    class(JButton), pointer :: j_submitButton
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
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'NewWorkAreaJDialog'
    
    
    
    
    
        continue ! super()
        continue ! try
            call this%jm_initComponents_0()
            this%f_parent => j_parent
            this%f_xSizeJTextField => JTextField_jnew_1('12')
            this%f_ySizeJTextField => JTextField_jnew_1('12')
            this%f_nameJTextField => JTextField_jnew_1(j_newName)
            this%f_dimension => j_dimension
            j_submitButton => JButton_jnew_1('Ok')
            call j_submitButton%jm_addActionListener_1(ActionListener_jnew_0())
            call this%jm_setSize_2(150, 100)
            jtemp1 => this%jm_getContentPane_0()
            call jtemp1%jm_setLayout_1(GridLayout_jnew_2(5, 2))
            jtemp2 => this%jm_getContentPane_0()
            call jtemp2%jm_add_1(JLabel_jnew_1('Please enter'))
            jtemp3 => this%jm_getContentPane_0()
            call jtemp3%jm_add_1(JLabel_jnew_1(' the size.'))
            jtemp4 => this%jm_getContentPane_0()
            call jtemp4%jm_add_1(JLabel_jnew_1('Name:'))
            jtemp5 => this%jm_getContentPane_0()
            call jtemp5%jm_add_1(this%f_nameJTextField)
            jtemp6 => this%jm_getContentPane_0()
            call jtemp6%jm_add_1(JLabel_jnew_1('X: '))
            jtemp7 => this%jm_getContentPane_0()
            call jtemp7%jm_add_1(this%f_xSizeJTextField)
            jtemp8 => this%jm_getContentPane_0()
            call jtemp8%jm_add_1(JLabel_jnew_1('Y: '))
            jtemp9 => this%jm_getContentPane_0()
            call jtemp9%jm_add_1(this%f_ySizeJTextField)
            jtemp10 => this%jm_getContentPane_0()
            call jtemp10%jm_add_1(j_submitButton)
            call this%jm_show_0()
  end function

  recursive subroutine NewWorkAreaJDialog_jm_disposeNewDialog_0(this)
    class(NewWorkAreaJDialog), target :: this
    integer(4) :: j_canvasWidth
    integer(4) :: j_canvasHeight
    character(len=:), allocatable :: j_newName
    class(WorkAreaJPanel), pointer :: j_workAreaJPanel
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_canvasWidth = this%f_xSizeJTextField%jm_getText_0()
            j_canvasHeight = this%f_ySizeJTextField%jm_getText_0()
            j_newName = this%f_nameJTextField%jm_getText_0()
            if (.false.) then
                error stop JR_toString(GraphicsException_jnew_3('No Name', this, 'disposeNewDialog'))
            end if
            j_workAreaJPanel => WorkAreaJPanel_jnew_4(j_newName, this%f_dimension, int(j_canvasWidth, 4), int(j_canvasHeight, 4))
            call j_workAreaJPanel%jm_setLayout_1(GridLayout_jnew_2(1, 1))
            call this%f_parent%jm_add_1(WorkAreaJPanelInterface_jcast(j_workAreaJPanel))
            call this%jm_dispose_0()
  end subroutine

  recursive subroutine NewWorkAreaJDialog_jm_initComponents_0(this)
    class(NewWorkAreaJDialog), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_addWindowListener_1(WindowAdapter_jnew_0())
        call this%jm_pack_0()
  end subroutine

  recursive subroutine NewWorkAreaJDialog_jm_closeDialog_1(this, j_evt)
    class(NewWorkAreaJDialog), target :: this
    class(WindowEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_setVisible_1(.false.)
        call this%jm_dispose_0()
  end subroutine

  recursive subroutine NewWorkAreaJDialog_jm_main_1(j_args)
    type(JString) :: j_args(:)
    class(NewWorkAreaJDialog), pointer :: jtemp11
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp11 => NewWorkAreaJDialog_jnew_4(MyFrame_jnew_0(), .true., Dimension_jnew_2(100, 100), 'testing')
            call jtemp11%jm_show_0()
  end subroutine
end module NewWorkAreaJDialog_m

