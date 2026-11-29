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
! package admin.taghelpers
module TagHelperInterface_m
  use JR_m
  implicit none

  type, extends(JObject) :: TagHelperInterface
  end type


contains

  function TagHelperInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TagHelperInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TagHelperInterface)
      jresult => object
    end select
  end function

  function TagHelperInterface_jnew_0() result(this)
    class(TagHelperInterface), pointer :: this
    allocate(this)
    this%jclass = 'TagHelperInterface'
  end function
end module TagHelperInterface_m

