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
module AllMotionRectanglesResultsCacheSingleton_m
  use JR_m
  use LogUtil_m
  use CacheInterface_m
  use CacheInterfaceFactory_m
  use CachePolicyFactory_m
  use CacheTypeFactory_m
  use CommonStrings_m
  implicit none

  type, extends(JObject) :: AllMotionRectanglesResultsCacheSingleton
    class(LogUtil), pointer :: f_logUtil => null()
  end type

  class(CacheInterface), pointer, save :: AllMotionRectanglesResultsCacheSingleton_jcell_cacheInterface => null()
  logical, save :: AllMotionRectanglesResultsCacheSingleton_jset_cacheInterface = .false.

contains

  function AllMotionRectanglesResultsCacheSingleton_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AllMotionRectanglesResultsCacheSingleton), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AllMotionRectanglesResultsCacheSingleton)
      jresult => object
    end select
  end function

  function AllMotionRectanglesResultsCacheSingleton_jstatic_cacheInterface() result(jresult)
    class(CacheInterface), pointer :: jresult
    if (.not. AllMotionRectanglesResultsCacheSingleton_jset_cacheInterface) then
      AllMotionRectanglesResultsCacheSingleton_jset_cacheInterface = .true.
      AllMotionRectanglesResultsCacheSingleton_jcell_cacheInterface => null()
    end if
    jresult => AllMotionRectanglesResultsCacheSingleton_jcell_cacheInterface
  end function

  subroutine AllMotionRectanglesResultsCacheSingleton_jsetstatic_ca_4370aeb5(jvalue)
    class(CacheInterface), target, optional :: jvalue
    AllMotionRectanglesResultsCacheSingleton_jset_cacheInterface = .true.
    if (present(jvalue)) then
      AllMotionRectanglesResultsCacheSingleton_jcell_cacheInterface => jvalue
    else
      AllMotionRectanglesResultsCacheSingleton_jcell_cacheInterface => null()
    end if
  end subroutine

  recursive function AllMotionRectanglesResultsCacheSingleton_jnew_0() result(this)
    class(AllMotionRectanglesResultsCacheSingleton), pointer :: this
    allocate(this)
    this%jclass = 'AllMotionRectanglesResultsCacheSingleton'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function AllMotionRectanglesResultsCacheSingleton_jm_getInstance_0() result(jresult)
    class(CacheInterface), pointer :: jresult
        jresult => AllMotionRectanglesResultsCacheSingleton_jstatic_cacheInterface()
        return
  end function
end module AllMotionRectanglesResultsCacheSingleton_m

