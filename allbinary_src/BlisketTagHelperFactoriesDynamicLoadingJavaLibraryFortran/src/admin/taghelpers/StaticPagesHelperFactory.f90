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
module StaticPagesHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: StaticPagesHelperFactory
  contains
    procedure :: jm_getInstance_2 => StaticPagesHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: StaticPagesHelperFactory_jcell_CLASSNAME
  logical, save :: StaticPagesHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: StaticPagesHelperFactory_jcell_FACTORYNAME
  logical, save :: StaticPagesHelperFactory_jset_FACTORYNAME = .false.

contains

  function StaticPagesHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StaticPagesHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StaticPagesHelperFactory)
      jresult => object
    end select
  end function

  function StaticPagesHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. StaticPagesHelperFactory_jset_CLASSNAME) then
      StaticPagesHelperFactory_jset_CLASSNAME = .true.
      StaticPagesHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.StaticPagesHelper'
    end if
    jresult = StaticPagesHelperFactory_jcell_CLASSNAME
  end function

  subroutine StaticPagesHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    StaticPagesHelperFactory_jset_CLASSNAME = .true.
    StaticPagesHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function StaticPagesHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. StaticPagesHelperFactory_jset_FACTORYNAME) then
      StaticPagesHelperFactory_jset_FACTORYNAME = .true.
      StaticPagesHelperFactory_jcell_FACTORYNAME = 'StaticPagesHelperFactory'
    end if
    jresult = StaticPagesHelperFactory_jcell_FACTORYNAME
  end function

  subroutine StaticPagesHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    StaticPagesHelperFactory_jset_FACTORYNAME = .true.
    StaticPagesHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function StaticPagesHelperFactory_jnew_0() result(this)
    class(StaticPagesHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'StaticPagesHelperFactory'
        continue
  end function

  recursive function StaticPagesHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(StaticPagesHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(StaticPagesHelperFactory_jstatic_FACTORYNAME(), StaticPagesHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module StaticPagesHelperFactory_m

