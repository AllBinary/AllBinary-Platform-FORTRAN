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
! package org.allbinary.logic.communication.log
module GuiLog_m
  use JR_m
  use CommonStrings_m
  use System_m
  use LogFormatUtil_m
  use JDialog_m
  use GridLayout_m
  use PreLogUtil_m
  use Class_m
  implicit none

  type, extends(JObject) :: GuiLog
    class(LogFormatUtil), pointer :: f_logFormatUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
  contains
    procedure :: jm_showDialog_1 => GuiLog_jm_showDialog_1
    procedure :: jm_put_3 => GuiLog_jm_put_3
    procedure :: jm_put_4 => GuiLog_jm_put_4
    procedure :: jm_put_3b => GuiLog_jm_put_3b
    procedure :: jm_put_4b => GuiLog_jm_put_4b
  end type

  class(GuiLog), pointer, save :: GuiLog_jcell_instance => null()
  logical, save :: GuiLog_jset_instance = .false.

contains

  function GuiLog_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GuiLog), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GuiLog)
      jresult => object
    end select
  end function

  function GuiLog_jstatic_instance() result(jresult)
    class(GuiLog), pointer :: jresult
    if (.not. GuiLog_jset_instance) then
      GuiLog_jset_instance = .true.
      GuiLog_jcell_instance => GuiLog_jnew_0()
    end if
    jresult => GuiLog_jcell_instance
  end function

  subroutine GuiLog_jsetstatic_instance(jvalue)
    class(GuiLog), target, optional :: jvalue
    GuiLog_jset_instance = .true.
    if (present(jvalue)) then
      GuiLog_jcell_instance => jvalue
    else
      GuiLog_jcell_instance => null()
    end if
  end subroutine

  recursive function GuiLog_jnew_0() result(this)
    class(GuiLog), pointer :: this
    allocate(this)
    this%jclass = 'GuiLog'
    this%f_logFormatUtil => LogFormatUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
        continue
  end function

  recursive function GuiLog_jm_getInstance_0() result(jresult)
    class(GuiLog), pointer :: jresult
        jresult => GuiLog_jstatic_instance()
        return
  end function

  recursive subroutine GuiLog_jm_showDialog_1(this, j_msg)
    class(GuiLog), target :: this
    character(len=*), intent(in) :: j_msg
    class(JDialog), pointer :: j_error
    integer(4) :: j_size
    integer(4) :: j_x
    integer(4) :: j_y
    class(JObject), pointer :: jtemp1
    class(JObject), pointer :: jtemp2
    class(JObject), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_error => JDialog_jnew_0()
        j_size = (len(j_msg) * 9)
        j_x = j_size
        if ((j_x > 550)) then
            j_x = 550
        end if
        jtemp1 => j_error%jm_getContentPane_0()
        call jtemp1%jm_setLayout_1(GridLayout_jnew_2(1, 1))
        if ((j_size > 255)) then
            j_y = 550
            call j_error%jm_setSize_2(j_x, j_y)
            jtemp3 => j_error%jm_getContentPane_0()
            jdiscardBoolean = jtemp3%jm_add_1(JScrollPane_jnew_1(JTextArea_jnew_1(j_msg)))
        else if ((j_size > 0)) then
            j_y = 50
            call j_error%jm_setSize_2(j_x, j_y)
            jtemp2 => j_error%jm_getContentPane_0()
            jdiscardBoolean = jtemp2%jm_add_1(JScrollPane_jnew_1(JLabel_jnew_1(j_msg)))
        end if
        call j_error%jm_show_0()
  end subroutine

  recursive function GuiLog_jm_put_3(this, j_specialMessage, j_anyType, j_functionName) result(jresult)
    class(GuiLog), target :: this
    character(len=*), intent(in) :: j_specialMessage
    class(JObject), target, optional :: j_anyType
    character(len=*), intent(in) :: j_functionName
    character(len=:), allocatable :: jresult
        jresult = this%jm_put_4(j_specialMessage, j_anyType, j_functionName, null())
        return
  end function

  recursive function GuiLog_jm_put_4(this, j_specialMessage, j_anyType, j_functionName, j_exception) result(jresult)
    class(GuiLog), target :: this
    character(len=*), intent(in) :: j_specialMessage
    class(JObject), target, optional :: j_anyType
    character(len=*), intent(in) :: j_functionName
    class(JObject), target, optional :: j_exception
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_data
    character(len=:), allocatable :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp4 = JR_className(j_anyType)
            j_data = this%f_logFormatUtil%jm_get_4(j_specialMessage, jtemp4, j_functionName, j_exception)
            call this%jm_showDialog_1(j_data)
            call JR_println(j_data)
            jresult = j_data
            return
  end function

  recursive function GuiLog_jm_put_3b(this, j_specialMessage, j_className, j_functionName) result(jresult)
    class(GuiLog), target :: this
    character(len=*), intent(in) :: j_specialMessage
    character(len=*), intent(in) :: j_className
    character(len=*), intent(in) :: j_functionName
    character(len=:), allocatable :: jresult
        jresult = this%jm_put_4b(j_specialMessage, JR_boxString(j_className), j_functionName, null())
        return
  end function

  recursive function GuiLog_jm_put_4b(this, j_specialMessage, j_className, j_functionName, j_exception) result(jresult)
    class(GuiLog), target :: this
    character(len=*), intent(in) :: j_specialMessage
    character(len=*), intent(in) :: j_className
    character(len=*), intent(in) :: j_functionName
    class(JObject), target, optional :: j_exception
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_data
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_data = this%f_logFormatUtil%jm_get_4(j_specialMessage, j_className, j_functionName, j_exception)
            call this%jm_showDialog_1(j_data)
            call JR_println(j_data)
            jresult = j_data
            return
  end function
end module GuiLog_m

