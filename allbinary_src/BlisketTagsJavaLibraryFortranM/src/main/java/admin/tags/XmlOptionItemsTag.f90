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
module XmlOptionItemsTag_m
  use JR_m
  use XmlOptionItemsHelperFactory_m
  use XmlOptionItemsRequestHelperFactory_m
  use TableTag_m
  implicit none

  type, extends(TableTag) :: XmlOptionItemsTag
  end type


contains

  function XmlOptionItemsTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(XmlOptionItemsTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (XmlOptionItemsTag)
      jresult => object
    end select
  end function

  recursive function XmlOptionItemsTag_jnew_0() result(this)
    class(XmlOptionItemsTag), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'XmlOptionItemsTag'
        call this%jm_setTagHelperFactory_1(XmlOptionItemsHelperFactory_jas_TagHelperFactoryInterface_jnew(XmlOptionItemsHelperFactory_jnew_0()))
        call this%jm_setTagRequestHelperFactory_1(XmlOptionItemsRequestHelperFactory_jas_TagHelperFactor_7225f75f(XmlOptionItemsRequestHelperFactory_jnew_0()))
  end function
end module XmlOptionItemsTag_m

function XmlOptionItemsTag_jnew_0_jext() result(this)
  use XmlOptionItemsTag_m, only: JObject, XmlOptionItemsTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => XmlOptionItemsTag_jnew_0()
end function

