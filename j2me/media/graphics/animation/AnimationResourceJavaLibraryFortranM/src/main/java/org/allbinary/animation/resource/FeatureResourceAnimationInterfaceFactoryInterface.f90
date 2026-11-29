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
! package org.allbinary.animation.resource
module FeatureResourceAnimationInterfaceFactoryInterface_m
  use JR_m
  use GameFeatureControlledInterface_m
  use RectangleResourceFactoryInterface_m
  use ABHashtable_m
  use ResourceAnimationInterfaceFactoryInterface_m
  use Rectangle_m
  implicit none

  type, extends(ResourceAnimationInterfaceFactoryInterface) :: FeatureResourceAnimationInterfaceFactoryInterface
  contains
    procedure :: jm_getHashtable_0 => FeatureResourceAnimationInterfaceFactoryInterface_jm_g_b5c84fa0
    procedure :: jm_getRectangle_1 => FeatureResourceAnimationInterfaceFactoryInterface_jm_g_1b8349d0
    procedure :: jm_getRectangleArrayOfArrays_1 => FeatureResourceAnimationInterfaceFactoryInterface_jm_g_3322f71e
    procedure :: jm_init_1 => FeatureResourceAnimationInterfaceFactoryInterface_jm_init_1
    procedure :: jm_isFeature_0 => FeatureResourceAnimationInterfaceFactoryInterface_jm_i_d7f7e398
    procedure :: jm_isLoadingLevel_1 => FeatureResourceAnimationInterfaceFactoryInterface_jm_i_b72c8d89
  end type

  ! FeatureResourceAnimationInterfaceFactoryInterface used as a RectangleResourceFactoryInterface
  type, extends(RectangleResourceFactoryInterface) :: FeatureResourceAnimationInterfaceFactoryInterface_jas__4b118b32
    class(FeatureResourceAnimationInterfaceFactoryInterface), pointer :: jtarget => null()
  contains
    procedure :: jm_getRectangle_1 => FeatureResourceAnimationInterfaceFactoryInterface_jas__3122feda
    procedure :: jm_getRectangleArrayOfArrays_1 => FeatureResourceAnimationInterfaceFactoryInterface_jas__1a1b4254
  end type

  ! FeatureResourceAnimationInterfaceFactoryInterface used as a GameFeatureControlledInterface
  type, extends(GameFeatureControlledInterface) :: FeatureResourceAnimationInterfaceFactoryInterface_jas__9ef252a1
    class(FeatureResourceAnimationInterfaceFactoryInterface), pointer :: jtarget => null()
  contains
    procedure :: jm_init_1 => FeatureResourceAnimationInterfaceFactoryInterface_jas__9edbb320
    procedure :: jm_isFeature_0 => FeatureResourceAnimationInterfaceFactoryInterface_jas__68c0e77f
    procedure :: jm_isLoadingLevel_1 => FeatureResourceAnimationInterfaceFactoryInterface_jas__e4bce202
  end type


contains

  function FeatureResourceAnimationInterfaceFactoryInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(FeatureResourceAnimationInterfaceFactoryInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (FeatureResourceAnimationInterfaceFactoryInterface)
      jresult => object
    class is (FeatureResourceAnimationInterfaceFactoryInterface_jas__4b118b32)
      jresult => object%jtarget
    class is (FeatureResourceAnimationInterfaceFactoryInterface_jas__9ef252a1)
      jresult => object%jtarget
    end select
  end function

  function FeatureResourceAnimationInterfaceFactoryInterface_jas__83ec35e3(object) result(jresult)
    class(FeatureResourceAnimationInterfaceFactoryInterface), target :: object
    class(FeatureResourceAnimationInterfaceFactoryInterface_jas__4b118b32), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'FeatureResourceAnimationInterfaceFactoryInterface'
    jresult%jtarget => object
  end function

  recursive function FeatureResourceAnimationInterfaceFactoryInterface_jas__3122feda(this, j_resource) result(jresult)
    class(FeatureResourceAnimationInterfaceFactoryInterface_jas__4b118b32), target :: this
    character(len=*), intent(in) :: j_resource
    class(Rectangle), pointer :: jresult
    jresult => this%jtarget%jm_getRectangle_1(j_resource)
  end function

  recursive function FeatureResourceAnimationInterfaceFactoryInterface_jas__1a1b4254(this, j_resource) result(jresult)
    class(FeatureResourceAnimationInterfaceFactoryInterface_jas__4b118b32), target :: this
    character(len=*), intent(in) :: j_resource
    type(JRef), allocatable :: jresult(:,:)
    jresult = this%jtarget%jm_getRectangleArrayOfArrays_1(j_resource)
  end function

  function FeatureResourceAnimationInterfaceFactoryInterface_jas__edd9bbd4(object) result(jresult)
    class(FeatureResourceAnimationInterfaceFactoryInterface), target :: object
    class(FeatureResourceAnimationInterfaceFactoryInterface_jas__9ef252a1), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'FeatureResourceAnimationInterfaceFactoryInterface'
    jresult%jtarget => object
  end function

  recursive subroutine FeatureResourceAnimationInterfaceFactoryInterface_jas__9edbb320(this, j_level)
    class(FeatureResourceAnimationInterfaceFactoryInterface_jas__9ef252a1), target :: this
    integer(4), value :: j_level
    call this%jtarget%jm_init_1(j_level)
  end subroutine

  recursive function FeatureResourceAnimationInterfaceFactoryInterface_jas__68c0e77f(this) result(jresult)
    class(FeatureResourceAnimationInterfaceFactoryInterface_jas__9ef252a1), target :: this
    logical :: jresult
    jresult = this%jtarget%jm_isFeature_0()
  end function

  recursive function FeatureResourceAnimationInterfaceFactoryInterface_jas__e4bce202(this, j_level) result(jresult)
    class(FeatureResourceAnimationInterfaceFactoryInterface_jas__9ef252a1), target :: this
    integer(4), value :: j_level
    logical :: jresult
    jresult = this%jtarget%jm_isLoadingLevel_1(j_level)
  end function

  function FeatureResourceAnimationInterfaceFactoryInterface_jnew_0() result(this)
    class(FeatureResourceAnimationInterfaceFactoryInterface), pointer :: this
    allocate(this)
    this%jclass = 'FeatureResourceAnimationInterfaceFactoryInterface'
  end function

  recursive function FeatureResourceAnimationInterfaceFactoryInterface_jm_g_b5c84fa0(this) result(jresult)
    class(FeatureResourceAnimationInterfaceFactoryInterface), target :: this
    class(ABHashtable), pointer :: jresult
    error stop 'AbstractMethodError: FeatureResourceAnimationInterfaceFactoryInterface.getHashtable'
  end function

  recursive function FeatureResourceAnimationInterfaceFactoryInterface_jm_g_1b8349d0(this, j_resource) result(jresult)
    class(FeatureResourceAnimationInterfaceFactoryInterface), target :: this
    character(len=*), intent(in) :: j_resource
    class(Rectangle), pointer :: jresult
    error stop 'AbstractMethodError: FeatureResourceAnimationInterfaceFactoryInterface.getRectangle'
  end function

  recursive function FeatureResourceAnimationInterfaceFactoryInterface_jm_g_3322f71e(this, j_resource) result(jresult)
    class(FeatureResourceAnimationInterfaceFactoryInterface), target :: this
    character(len=*), intent(in) :: j_resource
    type(JRef), allocatable :: jresult(:,:)
    error stop 'AbstractMethodError: FeatureResourceAnimationInterfaceFactoryInterface.getRectangleArrayOfArrays'
  end function

  recursive subroutine FeatureResourceAnimationInterfaceFactoryInterface_jm_init_1(this, j_level)
    class(FeatureResourceAnimationInterfaceFactoryInterface), target :: this
    integer(4), value :: j_level
    error stop 'AbstractMethodError: FeatureResourceAnimationInterfaceFactoryInterface.init'
  end subroutine

  recursive function FeatureResourceAnimationInterfaceFactoryInterface_jm_i_d7f7e398(this) result(jresult)
    class(FeatureResourceAnimationInterfaceFactoryInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: FeatureResourceAnimationInterfaceFactoryInterface.isFeature'
  end function

  recursive function FeatureResourceAnimationInterfaceFactoryInterface_jm_i_b72c8d89(this, j_level) result(jresult)
    class(FeatureResourceAnimationInterfaceFactoryInterface), target :: this
    integer(4), value :: j_level
    logical :: jresult
    error stop 'AbstractMethodError: FeatureResourceAnimationInterfaceFactoryInterface.isLoadingLevel'
  end function
end module FeatureResourceAnimationInterfaceFactoryInterface_m

