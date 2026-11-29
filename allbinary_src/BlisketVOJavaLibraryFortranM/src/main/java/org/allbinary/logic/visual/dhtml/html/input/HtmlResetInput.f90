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
! package org.allbinary.logic.visual.dhtml.html.input
module HtmlResetInput_m
  use JR_m
  implicit none

  type, extends(JObject) :: HtmlResetInput
  end type


contains

  function HtmlResetInput_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HtmlResetInput), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HtmlResetInput)
      jresult => object
    end select
  end function

  recursive function HtmlResetInput_jnew_0() result(this)
    class(HtmlResetInput), pointer :: this
    allocate(this)
    this%jclass = 'HtmlResetInput'
        continue
  end function
end module HtmlResetInput_m

