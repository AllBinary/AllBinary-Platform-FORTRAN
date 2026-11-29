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
! package bundle.input.automation
module ServiceReferenceMap_m
  use JR_m
  use Collection_m
  use Map_m
  use Set_m
  use ServiceReference_m
  use StringMaker_m
  implicit none

  type, extends(JObject) :: ServiceReferenceMap
    class(ServiceReference), pointer :: f_serviceReference => null()
  contains
    procedure :: jm_size_0 => ServiceReferenceMap_jm_size_0
    procedure :: jm_isEmpty_0 => ServiceReferenceMap_jm_isEmpty_0
    procedure :: jm_containsKey_1 => ServiceReferenceMap_jm_containsKey_1
    procedure :: jm_containsValue_1 => ServiceReferenceMap_jm_containsValue_1
    procedure :: jm_get_1 => ServiceReferenceMap_jm_get_1
    procedure :: jm_put_2 => ServiceReferenceMap_jm_put_2
    procedure :: jm_remove_1 => ServiceReferenceMap_jm_remove_1
    procedure :: jm_putAll_1 => ServiceReferenceMap_jm_putAll_1
    procedure :: jm_clear_0 => ServiceReferenceMap_jm_clear_0
    procedure :: jm_keySet_0 => ServiceReferenceMap_jm_keySet_0
    procedure :: jm_values_0 => ServiceReferenceMap_jm_values_0
    procedure :: jm_entrySet_0 => ServiceReferenceMap_jm_entrySet_0
  end type


contains

  function ServiceReferenceMap_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ServiceReferenceMap), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ServiceReferenceMap)
      jresult => object
    end select
  end function

  recursive function ServiceReferenceMap_jnew_1(j_serviceReference) result(this)
    class(ServiceReference), target, optional :: j_serviceReference
    class(ServiceReferenceMap), pointer :: this
    allocate(this)
    this%jclass = 'ServiceReferenceMap'
    
        this%f_serviceReference => j_serviceReference
  end function

  recursive function ServiceReferenceMap_jm_size_0(this) result(jresult)
    class(ServiceReferenceMap), target :: this
    integer(4) :: jresult
        jresult = (-1)
        return
  end function

  recursive function ServiceReferenceMap_jm_isEmpty_0(this) result(jresult)
    class(ServiceReferenceMap), target :: this
    logical :: jresult
        jresult = .false.
        return
  end function

  recursive function ServiceReferenceMap_jm_containsKey_1(this, j_key) result(jresult)
    class(ServiceReferenceMap), target :: this
    class(JObject), target, optional :: j_key
    logical :: jresult
        jresult = .false.
        return
  end function

  recursive function ServiceReferenceMap_jm_containsValue_1(this, j_value) result(jresult)
    class(ServiceReferenceMap), target :: this
    class(JObject), target, optional :: j_value
    logical :: jresult
        jresult = .false.
        return
  end function

  recursive function ServiceReferenceMap_jm_get_1(this, j_key) result(jresult)
    class(ServiceReferenceMap), target :: this
    class(JObject), target, optional :: j_key
    class(JObject), pointer :: jresult
        jresult => this%f_serviceReference%jm_getProperty_1(j_key)
        return
  end function

  recursive function ServiceReferenceMap_jm_put_2(this, j_key, j_value) result(jresult)
    class(ServiceReferenceMap), target :: this
    class(JObject), target, optional :: j_key
    class(JObject), target, optional :: j_value
    class(JObject), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function ServiceReferenceMap_jm_remove_1(this, j_key) result(jresult)
    class(ServiceReferenceMap), target :: this
    class(JObject), target, optional :: j_key
    class(JObject), pointer :: jresult
        jresult => null()
        return
  end function

  recursive subroutine ServiceReferenceMap_jm_putAll_1(this, j_m)
    class(ServiceReferenceMap), target :: this
    class(JObject), target, optional :: j_m
    continue
  end subroutine

  recursive subroutine ServiceReferenceMap_jm_clear_0(this)
    class(ServiceReferenceMap), target :: this
    continue
  end subroutine

  recursive function ServiceReferenceMap_jm_keySet_0(this) result(jresult)
    class(ServiceReferenceMap), target :: this
    class(JObject), pointer :: jresult
    type(JString), allocatable :: j_keyStringArray(:)
        j_keyStringArray = this%f_serviceReference%jm_getPropertyKeys_0()
        jresult => null()
        return
  end function

  recursive function ServiceReferenceMap_jm_values_0(this) result(jresult)
    class(ServiceReferenceMap), target :: this
    class(JObject), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function ServiceReferenceMap_jm_entrySet_0(this) result(jresult)
    class(ServiceReferenceMap), target :: this
    class(JObject), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function ServiceReferenceMap_jm_toString_1(j_map) result(jresult)
    class(JObject), target, optional :: j_map
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
        j_stringBuffer => StringMaker_jnew_0()
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function
end module ServiceReferenceMap_m

