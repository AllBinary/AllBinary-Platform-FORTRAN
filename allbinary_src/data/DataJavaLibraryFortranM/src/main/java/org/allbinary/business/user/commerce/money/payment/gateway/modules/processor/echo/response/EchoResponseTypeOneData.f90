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
! package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo.response
module EchoResponseTypeOneData_m
  use JR_m
  implicit none

  type, extends(JObject) :: EchoResponseTypeOneData
  end type

  character(len=:), allocatable, save :: EchoResponseTypeOneData_jcell_NAME
  logical, save :: EchoResponseTypeOneData_jset_NAME = .false.

contains

  function EchoResponseTypeOneData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(EchoResponseTypeOneData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (EchoResponseTypeOneData)
      jresult => object
    end select
  end function

  function EchoResponseTypeOneData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoResponseTypeOneData_jset_NAME) then
      EchoResponseTypeOneData_jset_NAME = .true.
      EchoResponseTypeOneData_jcell_NAME = 'ECHOTYPE1'
    end if
    jresult = EchoResponseTypeOneData_jcell_NAME
  end function

  subroutine EchoResponseTypeOneData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoResponseTypeOneData_jset_NAME = .true.
    EchoResponseTypeOneData_jcell_NAME = jvalue
  end subroutine

  recursive function EchoResponseTypeOneData_jnew_0() result(this)
    class(EchoResponseTypeOneData), pointer :: this
    allocate(this)
    this%jclass = 'EchoResponseTypeOneData'
        continue
  end function
end module EchoResponseTypeOneData_m

