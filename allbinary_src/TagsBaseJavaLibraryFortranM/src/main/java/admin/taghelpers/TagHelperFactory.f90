! 
! AllBinary Open License Version 1 
! Copyright (c) 2025 AllBinary 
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
module TagHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use CommonStrings_m
  use TagHelperFactoryInterface_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: TagHelperFactory
    class(CommonStrings), pointer :: f_commonStrings => null()
  contains
    procedure :: jm_getInstance_2 => TagHelperFactory_jm_getInstance_2
  end type


contains

  function TagHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TagHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TagHelperFactory)
      jresult => object
    end select
  end function

  function TagHelperFactory_jnew_0() result(this)
    class(TagHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'TagHelperFactory'
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
  end function

  recursive function TagHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(TagHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function
end module TagHelperFactory_m

