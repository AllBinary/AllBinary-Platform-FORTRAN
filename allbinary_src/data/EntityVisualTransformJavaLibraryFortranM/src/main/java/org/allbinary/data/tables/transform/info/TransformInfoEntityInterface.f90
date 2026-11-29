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
! package org.allbinary.data.tables.transform.info
module TransformInfoEntityInterface_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicDataTableInterface_m
  use TransformInfoInterface_m
  implicit none

  type, extends(BasicDataTableInterface) :: TransformInfoEntityInterface
  contains
    procedure :: jm_get_3 => TransformInfoEntityInterface_jm_get_3
    procedure :: jm_getObjectConfigs_1 => TransformInfoEntityInterface_jm_getObjectConfigs_1
    procedure :: jm_getNames_1 => TransformInfoEntityInterface_jm_getNames_1
    procedure :: jm_delete_1 => TransformInfoEntityInterface_jm_delete_1
    procedure :: jm_insert_1 => TransformInfoEntityInterface_jm_insert_1
    procedure :: jm_update_1 => TransformInfoEntityInterface_jm_update_1
  end type


contains

  function TransformInfoEntityInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoEntityInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoEntityInterface)
      jresult => object
    end select
  end function

  function TransformInfoEntityInterface_jnew_0() result(this)
    class(TransformInfoEntityInterface), pointer :: this
    allocate(this)
    this%jclass = 'TransformInfoEntityInterface'
  end function

  recursive function TransformInfoEntityInterface_jm_get_3(this, j_name, j_propertiesHashMap, j_pageContext) result(jresult)
    class(TransformInfoEntityInterface), target :: this
    character(len=*), intent(in) :: j_name
    class(HashMap), target, optional :: j_propertiesHashMap
    class(PageContext), target, optional :: j_pageContext
    class(TransformInfoInterface), pointer :: jresult
    error stop 'AbstractMethodError: TransformInfoEntityInterface.get'
  end function

  recursive function TransformInfoEntityInterface_jm_getObjectConfigs_1(this, j_storeName) result(jresult)
    class(TransformInfoEntityInterface), target :: this
    character(len=*), intent(in) :: j_storeName
    class(BasicArrayList), pointer :: jresult
    error stop 'AbstractMethodError: TransformInfoEntityInterface.getObjectConfigs'
  end function

  recursive function TransformInfoEntityInterface_jm_getNames_1(this, j_storeName) result(jresult)
    class(TransformInfoEntityInterface), target :: this
    character(len=*), intent(in) :: j_storeName
    class(BasicArrayList), pointer :: jresult
    error stop 'AbstractMethodError: TransformInfoEntityInterface.getNames'
  end function

  recursive subroutine TransformInfoEntityInterface_jm_delete_1(this, j_name)
    class(TransformInfoEntityInterface), target :: this
    character(len=*), intent(in) :: j_name
    error stop 'AbstractMethodError: TransformInfoEntityInterface.delete'
  end subroutine

  recursive subroutine TransformInfoEntityInterface_jm_insert_1(this, j_values)
    class(TransformInfoEntityInterface), target :: this
    class(BasicArrayList), target, optional :: j_values
    error stop 'AbstractMethodError: TransformInfoEntityInterface.insert'
  end subroutine

  recursive subroutine TransformInfoEntityInterface_jm_update_1(this, j_updatedValues)
    class(TransformInfoEntityInterface), target :: this
    class(HashMap), target, optional :: j_updatedValues
    error stop 'AbstractMethodError: TransformInfoEntityInterface.update'
  end subroutine
end module TransformInfoEntityInterface_m

