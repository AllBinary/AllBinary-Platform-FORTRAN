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
module InputAutomationClientInformation_m
  use JR_m
  use AbeClientInformation_m
  implicit none

  type, extends(AbeClientInformation) :: InputAutomationClientInformation
  end type


contains

  function InputAutomationClientInformation_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InputAutomationClientInformation), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InputAutomationClientInformation)
      jresult => object
    end select
  end function

  recursive function InputAutomationClientInformation_jnew_0() result(this)
    class(InputAutomationClientInformation), pointer :: this
    allocate(this)
    this%jclass = 'InputAutomationClientInformation'
        continue ! super()
  end function
end module InputAutomationClientInformation_m

function InputAutomationClientInformation_jnew_0_jext() result(this)
  use InputAutomationClientInformation_m, only: JObject, InputAutomationClientInformation_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => InputAutomationClientInformation_jnew_0()
end function

