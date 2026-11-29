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
! package org.allbinary.logic.system.security.licensing
module TestClientInformation_m
  use JR_m
  use AbeClientInformation_m
  implicit none

  type, extends(AbeClientInformation) :: TestClientInformation
  end type


contains

  function TestClientInformation_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TestClientInformation), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TestClientInformation)
      jresult => object
    end select
  end function

  recursive function TestClientInformation_jnew_0() result(this)
    class(TestClientInformation), pointer :: this
    allocate(this)
    this%jclass = 'TestClientInformation'
        continue ! super()
  end function
end module TestClientInformation_m

function TestClientInformation_jnew_0_jext() result(this)
  use TestClientInformation_m, only: JObject, TestClientInformation_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => TestClientInformation_jnew_0()
end function

