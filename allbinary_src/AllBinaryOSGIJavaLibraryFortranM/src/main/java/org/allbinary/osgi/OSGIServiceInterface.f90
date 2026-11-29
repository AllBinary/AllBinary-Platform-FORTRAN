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
! package org.allbinary.osgi
module OSGIServiceInterface_m
  use JR_m
  implicit none

  type, extends(JObject) :: OSGIServiceInterface
  end type


contains

  function OSGIServiceInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OSGIServiceInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OSGIServiceInterface)
      jresult => object
    end select
  end function

  function OSGIServiceInterface_jnew_0() result(this)
    class(OSGIServiceInterface), pointer :: this
    allocate(this)
    this%jclass = 'OSGIServiceInterface'
  end function
end module OSGIServiceInterface_m

