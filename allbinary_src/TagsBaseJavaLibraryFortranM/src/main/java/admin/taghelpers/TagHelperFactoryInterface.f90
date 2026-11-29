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
module TagHelperFactoryInterface_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  implicit none

  type, extends(JObject) :: TagHelperFactoryInterface
  contains
    procedure :: jm_getInstance_2 => TagHelperFactoryInterface_jm_getInstance_2
  end type


contains

  function TagHelperFactoryInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TagHelperFactoryInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TagHelperFactoryInterface)
      jresult => object
    end select
  end function

  function TagHelperFactoryInterface_jnew_0() result(this)
    class(TagHelperFactoryInterface), pointer :: this
    allocate(this)
    this%jclass = 'TagHelperFactoryInterface'
  end function

  recursive function TagHelperFactoryInterface_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(TagHelperFactoryInterface), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
    error stop 'AbstractMethodError: TagHelperFactoryInterface.getInstance'
  end function
end module TagHelperFactoryInterface_m

