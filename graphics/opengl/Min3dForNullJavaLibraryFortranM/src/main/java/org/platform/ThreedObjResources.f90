! 
! AllBinary Open License Version 1 
! Copyright (c) 2025 AllBinary 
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
! package org.platform
module ThreedObjResources_m
  use JR_m
  use StdUtil_m
  use ABHashtable_m
  implicit none

  type, extends(JObject) :: ThreedObjResources
    class(ABHashtable), pointer :: f_hashtable => null()
  contains
    procedure :: jm_get_1 => ThreedObjResources_jm_get_1
  end type

  class(ThreedObjResources), pointer, save :: ThreedObjResources_jcell_instance => null()
  logical, save :: ThreedObjResources_jset_instance = .false.

contains

  function ThreedObjResources_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ThreedObjResources), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ThreedObjResources)
      jresult => object
    end select
  end function

  function ThreedObjResources_jstatic_instance() result(jresult)
    class(ThreedObjResources), pointer :: jresult
    if (.not. ThreedObjResources_jset_instance) then
      ThreedObjResources_jset_instance = .true.
      ThreedObjResources_jcell_instance => ThreedObjResources_jnew_0()
    end if
    jresult => ThreedObjResources_jcell_instance
  end function

  subroutine ThreedObjResources_jsetstatic_instance(jvalue)
    class(ThreedObjResources), target, optional :: jvalue
    ThreedObjResources_jset_instance = .true.
    if (present(jvalue)) then
      ThreedObjResources_jcell_instance => jvalue
    else
      ThreedObjResources_jcell_instance => null()
    end if
  end subroutine

  function ThreedObjResources_jnew_0() result(this)
    class(ThreedObjResources), pointer :: this
    class(StdUtil), pointer :: jtemp1
    allocate(this)
    this%jclass = 'ThreedObjResources'
    jtemp1 => StdUtil_jm_getInstance_0()
    this%f_hashtable => jtemp1%jm_createHashtable_0()
  end function

  recursive function ThreedObjResources_jm_getInstance_0() result(jresult)
    class(ThreedObjResources), pointer :: jresult
        jresult => ThreedObjResources_jstatic_instance()
        return
  end function

  recursive function ThreedObjResources_jm_get_1(this, j_resourceName) result(jresult)
    class(ThreedObjResources), target :: this
    character(len=*), intent(in) :: j_resourceName
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_resourceName2
        j_resourceName2 = JR_toString(this%f_hashtable%jm_get_1(JR_boxString(j_resourceName)))
        if (.true.) then
            jresult = j_resourceName2
            return
        end if
        jresult = j_resourceName
        return
  end function
end module ThreedObjResources_m

