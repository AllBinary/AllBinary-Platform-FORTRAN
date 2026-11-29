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
module ConsolidatedMotionRectanglesResultsCacheSingleton_m
  use JR_m
  use LogUtil_m
  use CacheInterface_m
  use CacheInterfaceFactory_m
  use CachePolicyFactory_m
  use CacheTypeFactory_m
  use CommonStrings_m
  implicit none

  type, extends(JObject) :: ConsolidatedMotionRectanglesResultsCacheSingleton
    class(LogUtil), pointer :: f_logUtil => null()
  end type

  class(CacheInterface), pointer, save :: ConsolidatedMotionRectanglesResultsCacheSingleton_jcel_392b02ff => null()
  logical, save :: ConsolidatedMotionRectanglesResultsCacheSingleton_jset_12033149 = .false.

contains

  function ConsolidatedMotionRectanglesResultsCacheSingleton_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ConsolidatedMotionRectanglesResultsCacheSingleton), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ConsolidatedMotionRectanglesResultsCacheSingleton)
      jresult => object
    end select
  end function

  function ConsolidatedMotionRectanglesResultsCacheSingleton_jsta_bc4285b3() result(jresult)
    class(CacheInterface), pointer :: jresult
    if (.not. ConsolidatedMotionRectanglesResultsCacheSingleton_jset_12033149) then
      ConsolidatedMotionRectanglesResultsCacheSingleton_jset_12033149 = .true.
      ConsolidatedMotionRectanglesResultsCacheSingleton_jcel_392b02ff => null()
    end if
    jresult => ConsolidatedMotionRectanglesResultsCacheSingleton_jcel_392b02ff
  end function

  subroutine ConsolidatedMotionRectanglesResultsCacheSingleton_jset_3c37eedb(jvalue)
    class(CacheInterface), target, optional :: jvalue
    ConsolidatedMotionRectanglesResultsCacheSingleton_jset_12033149 = .true.
    if (present(jvalue)) then
      ConsolidatedMotionRectanglesResultsCacheSingleton_jcel_392b02ff => jvalue
    else
      ConsolidatedMotionRectanglesResultsCacheSingleton_jcel_392b02ff => null()
    end if
  end subroutine

  recursive function ConsolidatedMotionRectanglesResultsCacheSingleton_jnew_0() result(this)
    class(ConsolidatedMotionRectanglesResultsCacheSingleton), pointer :: this
    allocate(this)
    this%jclass = 'ConsolidatedMotionRectanglesResultsCacheSingleton'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function ConsolidatedMotionRectanglesResultsCacheSingleton_jm_g_7208c2d5() result(jresult)
    class(CacheInterface), pointer :: jresult
        jresult => ConsolidatedMotionRectanglesResultsCacheSingleton_jsta_bc4285b3()
        return
  end function
end module ConsolidatedMotionRectanglesResultsCacheSingleton_m

