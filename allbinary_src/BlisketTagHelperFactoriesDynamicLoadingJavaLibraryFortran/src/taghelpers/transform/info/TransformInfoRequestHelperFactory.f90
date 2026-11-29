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
! package taghelpers.transform.info
module TransformInfoRequestHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: TransformInfoRequestHelperFactory
  contains
    procedure :: jm_getInstance_2 => TransformInfoRequestHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: TransformInfoRequestHelperFactory_jcell_CLASSNAME
  logical, save :: TransformInfoRequestHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: TransformInfoRequestHelperFactory_jcell_FACTORYNAME
  logical, save :: TransformInfoRequestHelperFactory_jset_FACTORYNAME = .false.

contains

  function TransformInfoRequestHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoRequestHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoRequestHelperFactory)
      jresult => object
    end select
  end function

  function TransformInfoRequestHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. TransformInfoRequestHelperFactory_jset_CLASSNAME) then
      TransformInfoRequestHelperFactory_jset_CLASSNAME = .true.
      TransformInfoRequestHelperFactory_jcell_CLASSNAME = 'taghelpers.transform.info.TransformInfoRequestHelper'
    end if
    jresult = TransformInfoRequestHelperFactory_jcell_CLASSNAME
  end function

  subroutine TransformInfoRequestHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    TransformInfoRequestHelperFactory_jset_CLASSNAME = .true.
    TransformInfoRequestHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function TransformInfoRequestHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. TransformInfoRequestHelperFactory_jset_FACTORYNAME) then
      TransformInfoRequestHelperFactory_jset_FACTORYNAME = .true.
      TransformInfoRequestHelperFactory_jcell_FACTORYNAME = 'TransformInfoRequestHelperFactory'
    end if
    jresult = TransformInfoRequestHelperFactory_jcell_FACTORYNAME
  end function

  subroutine TransformInfoRequestHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    TransformInfoRequestHelperFactory_jset_FACTORYNAME = .true.
    TransformInfoRequestHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function TransformInfoRequestHelperFactory_jnew_0() result(this)
    class(TransformInfoRequestHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'TransformInfoRequestHelperFactory'
        continue
  end function

  recursive function TransformInfoRequestHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(TransformInfoRequestHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(TransformInfoRequestHelperFactory_jstatic_FACTORYNAME(), TransformInfoRequestHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module TransformInfoRequestHelperFactory_m

