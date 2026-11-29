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
module WorkFlowHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: WorkFlowHelperFactory
  contains
    procedure :: jm_getInstance_2 => WorkFlowHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: WorkFlowHelperFactory_jcell_CLASSNAME
  logical, save :: WorkFlowHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: WorkFlowHelperFactory_jcell_FACTORYNAME
  logical, save :: WorkFlowHelperFactory_jset_FACTORYNAME = .false.

contains

  function WorkFlowHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(WorkFlowHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (WorkFlowHelperFactory)
      jresult => object
    end select
  end function

  function WorkFlowHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. WorkFlowHelperFactory_jset_CLASSNAME) then
      WorkFlowHelperFactory_jset_CLASSNAME = .true.
      WorkFlowHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.WorkFlowHelper'
    end if
    jresult = WorkFlowHelperFactory_jcell_CLASSNAME
  end function

  subroutine WorkFlowHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    WorkFlowHelperFactory_jset_CLASSNAME = .true.
    WorkFlowHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function WorkFlowHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. WorkFlowHelperFactory_jset_FACTORYNAME) then
      WorkFlowHelperFactory_jset_FACTORYNAME = .true.
      WorkFlowHelperFactory_jcell_FACTORYNAME = 'WorkFlowHelperFactory'
    end if
    jresult = WorkFlowHelperFactory_jcell_FACTORYNAME
  end function

  subroutine WorkFlowHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    WorkFlowHelperFactory_jset_FACTORYNAME = .true.
    WorkFlowHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function WorkFlowHelperFactory_jnew_0() result(this)
    class(WorkFlowHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'WorkFlowHelperFactory'
        continue
  end function

  recursive function WorkFlowHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(WorkFlowHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(WorkFlowHelperFactory_jstatic_FACTORYNAME(), WorkFlowHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module WorkFlowHelperFactory_m

