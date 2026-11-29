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
module BasicOptionItemsTag_m
  use JR_m
  use HashMap_m
  use BasicOptionItemsHelperFactory_m
  use BasicOptionItemsRequestHelperFactory_m
  use TableTag_m
  implicit none

  type, extends(TableTag) :: BasicOptionItemsTag
  end type


contains

  function BasicOptionItemsTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicOptionItemsTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicOptionItemsTag)
      jresult => object
    end select
  end function

  recursive function BasicOptionItemsTag_jnew_0() result(this)
    class(BasicOptionItemsTag), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'BasicOptionItemsTag'
    
        call this%jm_setTagHelperFactory_1(BasicOptionItemsHelperFactory_jas_TagHelperFactoryInte_b2ad86a1(BasicOptionItemsHelperFactory_jnew_0()))
        call this%jm_setTagRequestHelperFactory_1(BasicOptionItemsRequestHelperFactory_jas_TagHelperFact_d883a1b6(BasicOptionItemsRequestHelperFactory_jnew_0()))
  end function
end module BasicOptionItemsTag_m

function BasicOptionItemsTag_jnew_0_jext() result(this)
  use BasicOptionItemsTag_m, only: JObject, BasicOptionItemsTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => BasicOptionItemsTag_jnew_0()
end function

