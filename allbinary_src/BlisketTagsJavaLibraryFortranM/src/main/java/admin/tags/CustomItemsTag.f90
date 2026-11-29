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
! package admin.tags
module CustomItemsTag_m
  use JR_m
  use CustomItemsHelperFactory_m
  use CustomItemsRequestHelperFactory_m
  use TableTag_m
  implicit none

  type, extends(TableTag) :: CustomItemsTag
  end type


contains

  function CustomItemsTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CustomItemsTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CustomItemsTag)
      jresult => object
    end select
  end function

  recursive function CustomItemsTag_jnew_0() result(this)
    class(CustomItemsTag), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'CustomItemsTag'
        call this%jm_setTagHelperFactory_1(CustomItemsHelperFactory_jas_TagHelperFactoryInterface_jnew(CustomItemsHelperFactory_jnew_0()))
        call this%jm_setTagRequestHelperFactory_1(CustomItemsRequestHelperFactory_jas_TagHelperFactoryIn_f67efa24(CustomItemsRequestHelperFactory_jnew_0()))
  end function
end module CustomItemsTag_m

function CustomItemsTag_jnew_0_jext() result(this)
  use CustomItemsTag_m, only: JObject, CustomItemsTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => CustomItemsTag_jnew_0()
end function

