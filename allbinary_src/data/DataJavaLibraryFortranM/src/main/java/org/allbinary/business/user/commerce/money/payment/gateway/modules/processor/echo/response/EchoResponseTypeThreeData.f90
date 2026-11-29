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
module EchoResponseTypeThreeData_m
  use JR_m
  implicit none

  type, extends(JObject) :: EchoResponseTypeThreeData
  end type

  character(len=:), allocatable, save :: EchoResponseTypeThreeData_jcell_NAME
  logical, save :: EchoResponseTypeThreeData_jset_NAME = .false.

contains

  function EchoResponseTypeThreeData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(EchoResponseTypeThreeData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (EchoResponseTypeThreeData)
      jresult => object
    end select
  end function

  function EchoResponseTypeThreeData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoResponseTypeThreeData_jset_NAME) then
      EchoResponseTypeThreeData_jset_NAME = .true.
      EchoResponseTypeThreeData_jcell_NAME = 'ECHOTYPE3'
    end if
    jresult = EchoResponseTypeThreeData_jcell_NAME
  end function

  subroutine EchoResponseTypeThreeData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoResponseTypeThreeData_jset_NAME = .true.
    EchoResponseTypeThreeData_jcell_NAME = jvalue
  end subroutine

  recursive function EchoResponseTypeThreeData_jnew_0() result(this)
    class(EchoResponseTypeThreeData), pointer :: this
    allocate(this)
    this%jclass = 'EchoResponseTypeThreeData'
        continue
  end function
end module EchoResponseTypeThreeData_m

