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
! package org.allbinary.input.media.image.capture
module CapturedBufferedImagesCacheSingleton_m
  use JR_m
  use LogUtil_m
  use AutomaticCacheInterface_m
  use CacheInterface_m
  use CacheInterfaceFactory_m
  use CachePolicyFactory_m
  use CacheTypeFactory_m
  use CommonStrings_m
  implicit none

  type, extends(JObject) :: CapturedBufferedImagesCacheSingleton
    class(LogUtil), pointer :: f_logUtil => null()
  end type

  class(AutomaticCacheInterface), pointer, save :: CapturedBufferedImagesCacheSingleton_jcell_cacheInterface => null()
  logical, save :: CapturedBufferedImagesCacheSingleton_jset_cacheInterface = .false.

contains

  function CapturedBufferedImagesCacheSingleton_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CapturedBufferedImagesCacheSingleton), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CapturedBufferedImagesCacheSingleton)
      jresult => object
    end select
  end function

  function CapturedBufferedImagesCacheSingleton_jstatic_cacheInterface() result(jresult)
    class(AutomaticCacheInterface), pointer :: jresult
    if (.not. CapturedBufferedImagesCacheSingleton_jset_cacheInterface) then
      CapturedBufferedImagesCacheSingleton_jset_cacheInterface = .true.
      CapturedBufferedImagesCacheSingleton_jcell_cacheInterface => null()
    end if
    jresult => CapturedBufferedImagesCacheSingleton_jcell_cacheInterface
  end function

  subroutine CapturedBufferedImagesCacheSingleton_jsetstatic_cacheInterface(jvalue)
    class(AutomaticCacheInterface), target, optional :: jvalue
    CapturedBufferedImagesCacheSingleton_jset_cacheInterface = .true.
    if (present(jvalue)) then
      CapturedBufferedImagesCacheSingleton_jcell_cacheInterface => jvalue
    else
      CapturedBufferedImagesCacheSingleton_jcell_cacheInterface => null()
    end if
  end subroutine

  recursive function CapturedBufferedImagesCacheSingleton_jnew_0() result(this)
    class(CapturedBufferedImagesCacheSingleton), pointer :: this
    allocate(this)
    this%jclass = 'CapturedBufferedImagesCacheSingleton'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function CapturedBufferedImagesCacheSingleton_jm_getInstance_0() result(jresult)
    class(CacheInterface), pointer :: jresult
        jresult => CapturedBufferedImagesCacheSingleton_jstatic_cacheInterface()
        return
  end function
end module CapturedBufferedImagesCacheSingleton_m

