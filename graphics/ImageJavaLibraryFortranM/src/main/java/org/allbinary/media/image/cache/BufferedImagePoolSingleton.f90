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
! package org.allbinary.media.image.cache
module BufferedImagePoolSingleton_m
  use JR_m
  use LogUtil_m
  use CachePolicyFactory_m
  use PoolInterface_m
  use PoolInterfaceFactory_m
  use PoolTypeFactory_m
  use CommonStrings_m
  use BufferedImageCacheableFactory_m
  implicit none

  type, extends(JObject) :: BufferedImagePoolSingleton
  end type

  class(PoolInterface), pointer, save :: BufferedImagePoolSingleton_jcell_poolInterface => null()
  logical, save :: BufferedImagePoolSingleton_jset_poolInterface = .false.

contains

  function BufferedImagePoolSingleton_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BufferedImagePoolSingleton), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BufferedImagePoolSingleton)
      jresult => object
    end select
  end function

  function BufferedImagePoolSingleton_jstatic_poolInterface() result(jresult)
    class(PoolInterface), pointer :: jresult
    if (.not. BufferedImagePoolSingleton_jset_poolInterface) then
      BufferedImagePoolSingleton_jset_poolInterface = .true.
      BufferedImagePoolSingleton_jcell_poolInterface => null()
    end if
    jresult => BufferedImagePoolSingleton_jcell_poolInterface
  end function

  subroutine BufferedImagePoolSingleton_jsetstatic_poolInterface(jvalue)
    class(PoolInterface), target, optional :: jvalue
    BufferedImagePoolSingleton_jset_poolInterface = .true.
    if (present(jvalue)) then
      BufferedImagePoolSingleton_jcell_poolInterface => jvalue
    else
      BufferedImagePoolSingleton_jcell_poolInterface => null()
    end if
  end subroutine

  recursive function BufferedImagePoolSingleton_jnew_0() result(this)
    class(BufferedImagePoolSingleton), pointer :: this
    allocate(this)
    this%jclass = 'BufferedImagePoolSingleton'
        continue
  end function

  recursive function BufferedImagePoolSingleton_jm_getInstance_0() result(jresult)
    class(PoolInterface), pointer :: jresult
        jresult => BufferedImagePoolSingleton_jstatic_poolInterface()
        return
  end function
end module BufferedImagePoolSingleton_m

