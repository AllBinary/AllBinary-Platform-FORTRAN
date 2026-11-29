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
module GraphicsException_m
  use JR_m
  use GuiLog_m
  use LogUtil_m
  implicit none

  type, extends(JObject) :: GraphicsException
    class(LogUtil), pointer :: f_logUtil => null()
    class(GuiLog), pointer :: f_guiLog => null()
  end type


contains

  function GraphicsException_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GraphicsException), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GraphicsException)
      jresult => object
    end select
  end function

  recursive function GraphicsException_jnew_3(j_msg, j_obj, j_method) result(this)
    character(len=*), intent(in) :: j_msg
    class(JObject), target, optional :: j_obj
    character(len=*), intent(in) :: j_method
    class(GraphicsException), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'GraphicsException'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_guiLog => GuiLog_jm_getInstance_0()
        continue ! super()
        continue ! try
            call this%f_guiLog%jm_showDialog_1(j_msg)
            call this%f_logUtil%jm_put_4(j_msg, j_obj, j_method, this)
  end function

  recursive function GraphicsException_jnew_3b(j_msg, j_className, j_method) result(this)
    character(len=*), intent(in) :: j_msg
    character(len=*), intent(in) :: j_className
    character(len=*), intent(in) :: j_method
    class(GraphicsException), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'GraphicsException'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_guiLog => GuiLog_jm_getInstance_0()
        continue ! super()
        continue ! try
            call this%f_guiLog%jm_showDialog_1(j_msg)
            call this%f_logUtil%jm_put_4(j_msg, JR_boxString(j_className), j_method, this)
  end function
end module GraphicsException_m

