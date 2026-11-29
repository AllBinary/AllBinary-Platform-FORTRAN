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
module WorkFlowTag_m
  use JR_m
  use WorkFlowHelperFactory_m
  use TableTag_m
  implicit none

  type, extends(TableTag) :: WorkFlowTag
  end type


contains

  function WorkFlowTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(WorkFlowTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (WorkFlowTag)
      jresult => object
    end select
  end function

  recursive function WorkFlowTag_jnew_0() result(this)
    class(WorkFlowTag), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'WorkFlowTag'
        call this%jm_setTagHelperFactory_1(WorkFlowHelperFactory_jas_TagHelperFactoryInterface_jnew(WorkFlowHelperFactory_jnew_0()))
        call this%jm_setTagRequestHelperFactory_1(WorkFlowHelperFactory_jas_TagHelperFactoryInterface_jnew(WorkFlowHelperFactory_jnew_0()))
  end function
end module WorkFlowTag_m

function WorkFlowTag_jnew_0_jext() result(this)
  use WorkFlowTag_m, only: JObject, WorkFlowTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => WorkFlowTag_jnew_0()
end function

