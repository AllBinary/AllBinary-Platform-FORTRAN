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
module BasicGroupItemsTag_m
  use JR_m
  use HashMap_m
  use BasicGroupItemsHelperFactory_m
  use BasicGroupItemsRequestHelperFactory_m
  use TableTag_m
  implicit none

  type, extends(TableTag) :: BasicGroupItemsTag
  end type


contains

  function BasicGroupItemsTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicGroupItemsTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicGroupItemsTag)
      jresult => object
    end select
  end function

  recursive function BasicGroupItemsTag_jnew_0() result(this)
    class(BasicGroupItemsTag), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'BasicGroupItemsTag'
    
        call this%jm_setTagHelperFactory_1(BasicGroupItemsHelperFactory_jas_TagHelperFactoryInterface_jnew(BasicGroupItemsHelperFactory_jnew_0()))
        call this%jm_setTagRequestHelperFactory_1(BasicGroupItemsRequestHelperFactory_jas_TagHelperFacto_2e35bda4(BasicGroupItemsRequestHelperFactory_jnew_0()))
  end function
end module BasicGroupItemsTag_m

function BasicGroupItemsTag_jnew_0_jext() result(this)
  use BasicGroupItemsTag_m, only: JObject, BasicGroupItemsTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => BasicGroupItemsTag_jnew_0()
end function

