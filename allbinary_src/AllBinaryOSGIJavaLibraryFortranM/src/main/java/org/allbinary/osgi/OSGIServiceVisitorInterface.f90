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
module OSGIServiceVisitorInterface_m
  use JR_m
  use VisitorInterface_m
  use Boolean_m
  use OSGIServiceInterface_m
  implicit none

  type, extends(VisitorInterface) :: OSGIServiceVisitorInterface
  contains
    procedure :: jm_visit_1b => OSGIServiceVisitorInterface_jm_visit_1b
  end type


contains

  function OSGIServiceVisitorInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OSGIServiceVisitorInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OSGIServiceVisitorInterface)
      jresult => object
    end select
  end function

  function OSGIServiceVisitorInterface_jnew_0() result(this)
    class(OSGIServiceVisitorInterface), pointer :: this
    allocate(this)
    this%jclass = 'OSGIServiceVisitorInterface'
  end function

  recursive function OSGIServiceVisitorInterface_jm_visit_1b(this, j_anyType) result(jresult)
    class(OSGIServiceVisitorInterface), target :: this
    class(OSGIServiceInterface), target, optional :: j_anyType
    logical :: jresult
    error stop 'AbstractMethodError: OSGIServiceVisitorInterface.visit'
  end function
end module OSGIServiceVisitorInterface_m

