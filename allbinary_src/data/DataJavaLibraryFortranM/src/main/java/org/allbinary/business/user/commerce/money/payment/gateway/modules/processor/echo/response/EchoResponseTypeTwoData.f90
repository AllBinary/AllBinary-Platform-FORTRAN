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
module EchoResponseTypeTwoData_m
  use JR_m
  implicit none

  type, extends(JObject) :: EchoResponseTypeTwoData
  end type

  character(len=:), allocatable, save :: EchoResponseTypeTwoData_jcell_NAME
  logical, save :: EchoResponseTypeTwoData_jset_NAME = .false.

contains

  function EchoResponseTypeTwoData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(EchoResponseTypeTwoData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (EchoResponseTypeTwoData)
      jresult => object
    end select
  end function

  function EchoResponseTypeTwoData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoResponseTypeTwoData_jset_NAME) then
      EchoResponseTypeTwoData_jset_NAME = .true.
      EchoResponseTypeTwoData_jcell_NAME = 'ECHOTYPE2'
    end if
    jresult = EchoResponseTypeTwoData_jcell_NAME
  end function

  subroutine EchoResponseTypeTwoData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoResponseTypeTwoData_jset_NAME = .true.
    EchoResponseTypeTwoData_jcell_NAME = jvalue
  end subroutine

  recursive function EchoResponseTypeTwoData_jnew_0() result(this)
    class(EchoResponseTypeTwoData), pointer :: this
    allocate(this)
    this%jclass = 'EchoResponseTypeTwoData'
        continue
  end function
end module EchoResponseTypeTwoData_m

