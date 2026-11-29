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
module TransformInfoHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: TransformInfoHelperFactory
  contains
    procedure :: jm_getInstance_2 => TransformInfoHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: TransformInfoHelperFactory_jcell_CLASSNAME
  logical, save :: TransformInfoHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: TransformInfoHelperFactory_jcell_FACTORYNAME
  logical, save :: TransformInfoHelperFactory_jset_FACTORYNAME = .false.

contains

  function TransformInfoHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoHelperFactory)
      jresult => object
    end select
  end function

  function TransformInfoHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. TransformInfoHelperFactory_jset_CLASSNAME) then
      TransformInfoHelperFactory_jset_CLASSNAME = .true.
      TransformInfoHelperFactory_jcell_CLASSNAME = 'taghelpers.transform.info.TransformInfoHelper'
    end if
    jresult = TransformInfoHelperFactory_jcell_CLASSNAME
  end function

  subroutine TransformInfoHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    TransformInfoHelperFactory_jset_CLASSNAME = .true.
    TransformInfoHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function TransformInfoHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. TransformInfoHelperFactory_jset_FACTORYNAME) then
      TransformInfoHelperFactory_jset_FACTORYNAME = .true.
      TransformInfoHelperFactory_jcell_FACTORYNAME = 'TransformInfoHelperFactory'
    end if
    jresult = TransformInfoHelperFactory_jcell_FACTORYNAME
  end function

  subroutine TransformInfoHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    TransformInfoHelperFactory_jset_FACTORYNAME = .true.
    TransformInfoHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function TransformInfoHelperFactory_jnew_0() result(this)
    class(TransformInfoHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'TransformInfoHelperFactory'
        continue
  end function

  recursive function TransformInfoHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(TransformInfoHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(TransformInfoHelperFactory_jstatic_FACTORYNAME(), TransformInfoHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module TransformInfoHelperFactory_m

