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
! package tags.transform.info
module TransformInfoTableTag_m
  use JR_m
  use TableTag_m
  use TransformInfoHelperFactory_m
  implicit none

  type, extends(TableTag) :: TransformInfoTableTag
  end type


contains

  function TransformInfoTableTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoTableTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoTableTag)
      jresult => object
    end select
  end function

  recursive function TransformInfoTableTag_jnew_0() result(this)
    class(TransformInfoTableTag), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'TransformInfoTableTag'
        call this%jm_setTagHelperFactory_1(TransformInfoHelperFactory_jas_TagHelperFactoryInterface_jnew(TransformInfoHelperFactory_jnew_0()))
  end function
end module TransformInfoTableTag_m

function TransformInfoTableTag_jnew_0_jext() result(this)
  use TransformInfoTableTag_m, only: JObject, TransformInfoTableTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => TransformInfoTableTag_jnew_0()
end function

