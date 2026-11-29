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
module SpecialItemsTag_m
  use JR_m
  use SpecialItemsHelperFactory_m
  use SpecialItemsRequestHelperFactory_m
  use TableTag_m
  implicit none

  type, extends(TableTag) :: SpecialItemsTag
  end type


contains

  function SpecialItemsTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SpecialItemsTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SpecialItemsTag)
      jresult => object
    end select
  end function

  recursive function SpecialItemsTag_jnew_0() result(this)
    class(SpecialItemsTag), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'SpecialItemsTag'
        call this%jm_setTagHelperFactory_1(SpecialItemsHelperFactory_jas_TagHelperFactoryInterface_jnew(SpecialItemsHelperFactory_jnew_0()))
        call this%jm_setTagRequestHelperFactory_1(SpecialItemsRequestHelperFactory_jas_TagHelperFactoryI_d182df2c(SpecialItemsRequestHelperFactory_jnew_0()))
  end function
end module SpecialItemsTag_m

function SpecialItemsTag_jnew_0_jext() result(this)
  use SpecialItemsTag_m, only: JObject, SpecialItemsTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => SpecialItemsTag_jnew_0()
end function

