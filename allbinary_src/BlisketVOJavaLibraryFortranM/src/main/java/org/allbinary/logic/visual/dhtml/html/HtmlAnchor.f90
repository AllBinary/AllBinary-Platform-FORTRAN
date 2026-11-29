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
! package org.allbinary.logic.visual.dhtml.html
module HtmlAnchor_m
  use JR_m
  implicit none

  type, extends(JObject) :: HtmlAnchor
  end type


contains

  function HtmlAnchor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HtmlAnchor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HtmlAnchor)
      jresult => object
    end select
  end function

  recursive function HtmlAnchor_jnew_0() result(this)
    class(HtmlAnchor), pointer :: this
    allocate(this)
    this%jclass = 'HtmlAnchor'
        continue
  end function
end module HtmlAnchor_m

