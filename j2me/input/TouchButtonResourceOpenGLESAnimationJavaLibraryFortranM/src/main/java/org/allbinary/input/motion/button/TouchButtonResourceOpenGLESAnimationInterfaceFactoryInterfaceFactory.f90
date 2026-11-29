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
! package org.allbinary.input.motion.button
module TouchButtonResourceOpenGLESAnimationInterfaceFactoryIn_8fa6b498
  use JR_m
  use Features_m
  use OpenGLFeatureFactory_m
  use OpenGLImageCacheFactory_m
  use TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory_m
  implicit none

  type, extends(TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory) :: TouchButtonResourceOpenGLESAnimationInterfaceFactoryIn_c7accb2a
  contains
    procedure :: jm_init_1 => TouchButtonResourceOpenGLESAnimationInterfaceFactoryIn_8943d469
    procedure :: jm_isFeature_0 => TouchButtonResourceOpenGLESAnimationInterfaceFactoryIn_8bd72bd6
  end type


contains

  function TouchButtonResourceOpenGLESAnimationInterfaceFactoryIn_3d8edd54(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TouchButtonResourceOpenGLESAnimationInterfaceFactoryIn_c7accb2a), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TouchButtonResourceOpenGLESAnimationInterfaceFactoryIn_c7accb2a)
      jresult => object
    end select
  end function

  recursive function TouchButtonResourceOpenGLESAnimationInterfaceFactoryIn_74e9addc() result(this)
    class(TouchButtonResourceOpenGLESAnimationInterfaceFactoryIn_c7accb2a), pointer :: this
    allocate(this)
    this%jclass = 'TouchButtonResourceOpenGLESAnimationInterfaceFactoryIn_c7accb2a'
        continue ! super()
  end function

  recursive subroutine TouchButtonResourceOpenGLESAnimationInterfaceFactoryIn_8943d469(this, j_level)
    class(TouchButtonResourceOpenGLESAnimationInterfaceFactoryIn_c7accb2a), target :: this
    integer(4), value :: j_level
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory%jm_initImageCache_2(OpenGLImageCacheFactory_jm_getInstance_0(), j_level)
  end subroutine

  recursive function TouchButtonResourceOpenGLESAnimationInterfaceFactoryIn_8bd72bd6(this) result(jresult)
    class(TouchButtonResourceOpenGLESAnimationInterfaceFactoryIn_c7accb2a), target :: this
    logical :: jresult
    class(Features), pointer :: jtemp1
    class(OpenGLFeatureFactory), pointer :: jtemp2
        jtemp2 => OpenGLFeatureFactory_jm_getInstance_0()
        jtemp1 => Features_jm_getInstance_0()
        if (jtemp1%jm_isDefault_1(jtemp2%f_OPENGL)) then
            jresult = .true.
            return
        else
            jresult = .false.
            return
        end if
  end function
end module TouchButtonResourceOpenGLESAnimationInterfaceFactoryIn_8fa6b498

function TouchButtonResourceOpenGLESAnimationInterfaceFactoryIn_e7f10dfa() result(this)
  use TouchButtonResourceOpenGLESAnimationInterfaceFactoryIn_8fa6b498, only: JObject, TouchButtonResourceOpenGLESAnimationInterfaceFactoryIn_74e9addc
  implicit none
  class(JObject), pointer :: this
  this => TouchButtonResourceOpenGLESAnimationInterfaceFactoryIn_74e9addc()
end function

