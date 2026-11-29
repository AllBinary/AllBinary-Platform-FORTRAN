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
! package org.allbinary.media.image.comparison.motion
module ConstrainedMotionRectanglesResultsCacheSingleton_m
  use JR_m
  use LogUtil_m
  use CacheInterface_m
  use CacheInterfaceFactory_m
  use CachePolicyFactory_m
  use CacheTypeFactory_m
  use CommonStrings_m
  implicit none

  type, extends(JObject) :: ConstrainedMotionRectanglesResultsCacheSingleton
    class(LogUtil), pointer :: f_logUtil => null()
  end type

  class(CacheInterface), pointer, save :: ConstrainedMotionRectanglesResultsCacheSingleton_jcell_1eb9d15a => null()
  logical, save :: ConstrainedMotionRectanglesResultsCacheSingleton_jset__7c83ab8e = .false.

contains

  function ConstrainedMotionRectanglesResultsCacheSingleton_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ConstrainedMotionRectanglesResultsCacheSingleton), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ConstrainedMotionRectanglesResultsCacheSingleton)
      jresult => object
    end select
  end function

  function ConstrainedMotionRectanglesResultsCacheSingleton_jstat_7957294e() result(jresult)
    class(CacheInterface), pointer :: jresult
    if (.not. ConstrainedMotionRectanglesResultsCacheSingleton_jset__7c83ab8e) then
      ConstrainedMotionRectanglesResultsCacheSingleton_jset__7c83ab8e = .true.
      ConstrainedMotionRectanglesResultsCacheSingleton_jcell_1eb9d15a => null()
    end if
    jresult => ConstrainedMotionRectanglesResultsCacheSingleton_jcell_1eb9d15a
  end function

  subroutine ConstrainedMotionRectanglesResultsCacheSingleton_jsets_c102e160(jvalue)
    class(CacheInterface), target, optional :: jvalue
    ConstrainedMotionRectanglesResultsCacheSingleton_jset__7c83ab8e = .true.
    if (present(jvalue)) then
      ConstrainedMotionRectanglesResultsCacheSingleton_jcell_1eb9d15a => jvalue
    else
      ConstrainedMotionRectanglesResultsCacheSingleton_jcell_1eb9d15a => null()
    end if
  end subroutine

  recursive function ConstrainedMotionRectanglesResultsCacheSingleton_jnew_0() result(this)
    class(ConstrainedMotionRectanglesResultsCacheSingleton), pointer :: this
    allocate(this)
    this%jclass = 'ConstrainedMotionRectanglesResultsCacheSingleton'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function ConstrainedMotionRectanglesResultsCacheSingleton_jm_ge_b5daf6b0() result(jresult)
    class(CacheInterface), pointer :: jresult
        jresult => ConstrainedMotionRectanglesResultsCacheSingleton_jstat_7957294e()
        return
  end function
end module ConstrainedMotionRectanglesResultsCacheSingleton_m

