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
! package org.allbinary.logic.visual.transform.info
module TransformInfoInterface_m
  use JR_m
  use HashMap_m
  use TableMappingInterface_m
  use AbPath_m
  use TransformInfoObjectConfigInterface_m
  use Document_m
  implicit none

  type, extends(TableMappingInterface) :: TransformInfoInterface
  contains
    procedure :: jm_log_0 => TransformInfoInterface_jm_log_0
    procedure :: jm_override_1 => TransformInfoInterface_jm_override_1
    procedure :: jm_getName_0 => TransformInfoInterface_jm_getName_0
    procedure :: jm_setStoreName_1 => TransformInfoInterface_jm_setStoreName_1
    procedure :: jm_getStoreName_0 => TransformInfoInterface_jm_getStoreName_0
    procedure :: jm_getObjectFile_0 => TransformInfoInterface_jm_getObjectFile_0
    procedure :: jm_getObject_0 => TransformInfoInterface_jm_getObject_0
    procedure :: jm_getTemplateFilePath_0 => TransformInfoInterface_jm_getTemplateFilePath_0
    procedure :: jm_getTemplateFile_0 => TransformInfoInterface_jm_getTemplateFile_0
    procedure :: jm_getTemplate_0 => TransformInfoInterface_jm_getTemplate_0
    procedure :: jm_getDataFilePath_0 => TransformInfoInterface_jm_getDataFilePath_0
    procedure :: jm_getDataFile_0 => TransformInfoInterface_jm_getDataFile_0
    procedure :: jm_getDataDocument_0 => TransformInfoInterface_jm_getDataDocument_0
    procedure :: jm_setName_1 => TransformInfoInterface_jm_setName_1
    procedure :: jm_setObjectFile_1 => TransformInfoInterface_jm_setObjectFile_1
    procedure :: jm_setObject_1 => TransformInfoInterface_jm_setObject_1
    procedure :: jm_setObjectConfigInterface_1 => TransformInfoInterface_jm_setObjectConfigInterface_1
    procedure :: jm_getObjectConfigInterface_0 => TransformInfoInterface_jm_getObjectConfigInterface_0
    procedure :: jm_setTemplateFile_1 => TransformInfoInterface_jm_setTemplateFile_1
    procedure :: jm_setTemplate_1 => TransformInfoInterface_jm_setTemplate_1
    procedure :: jm_setDataFile_1 => TransformInfoInterface_jm_setDataFile_1
    procedure :: jm_setData_1 => TransformInfoInterface_jm_setData_1
    procedure :: jm_setChild_0 => TransformInfoInterface_jm_setChild_0
    procedure :: jm_isChild_0 => TransformInfoInterface_jm_isChild_0
  end type


contains

  function TransformInfoInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoInterface)
      jresult => object
    end select
  end function

  function TransformInfoInterface_jnew_0() result(this)
    class(TransformInfoInterface), pointer :: this
    allocate(this)
    this%jclass = 'TransformInfoInterface'
  end function

  recursive function TransformInfoInterface_jm_log_0(this) result(jresult)
    class(TransformInfoInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: TransformInfoInterface.log'
  end function

  recursive subroutine TransformInfoInterface_jm_override_1(this, j_hashMap)
    class(TransformInfoInterface), target :: this
    class(HashMap), target, optional :: j_hashMap
    error stop 'AbstractMethodError: TransformInfoInterface.override'
  end subroutine

  recursive function TransformInfoInterface_jm_getName_0(this) result(jresult)
    class(TransformInfoInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: TransformInfoInterface.getName'
  end function

  recursive subroutine TransformInfoInterface_jm_setStoreName_1(this, j_value)
    class(TransformInfoInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: TransformInfoInterface.setStoreName'
  end subroutine

  recursive function TransformInfoInterface_jm_getStoreName_0(this) result(jresult)
    class(TransformInfoInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: TransformInfoInterface.getStoreName'
  end function

  recursive function TransformInfoInterface_jm_getObjectFile_0(this) result(jresult)
    class(TransformInfoInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: TransformInfoInterface.getObjectFile'
  end function

  recursive function TransformInfoInterface_jm_getObject_0(this) result(jresult)
    class(TransformInfoInterface), target :: this
    class(JObject), pointer :: jresult
    error stop 'AbstractMethodError: TransformInfoInterface.getObject'
  end function

  recursive function TransformInfoInterface_jm_getTemplateFilePath_0(this) result(jresult)
    class(TransformInfoInterface), target :: this
    class(AbPath), pointer :: jresult
    error stop 'AbstractMethodError: TransformInfoInterface.getTemplateFilePath'
  end function

  recursive function TransformInfoInterface_jm_getTemplateFile_0(this) result(jresult)
    class(TransformInfoInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: TransformInfoInterface.getTemplateFile'
  end function

  recursive function TransformInfoInterface_jm_getTemplate_0(this) result(jresult)
    class(TransformInfoInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: TransformInfoInterface.getTemplate'
  end function

  recursive function TransformInfoInterface_jm_getDataFilePath_0(this) result(jresult)
    class(TransformInfoInterface), target :: this
    class(AbPath), pointer :: jresult
    error stop 'AbstractMethodError: TransformInfoInterface.getDataFilePath'
  end function

  recursive function TransformInfoInterface_jm_getDataFile_0(this) result(jresult)
    class(TransformInfoInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: TransformInfoInterface.getDataFile'
  end function

  recursive function TransformInfoInterface_jm_getDataDocument_0(this) result(jresult)
    class(TransformInfoInterface), target :: this
    class(Document), pointer :: jresult
    error stop 'AbstractMethodError: TransformInfoInterface.getDataDocument'
  end function

  recursive subroutine TransformInfoInterface_jm_setName_1(this, j_value)
    class(TransformInfoInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: TransformInfoInterface.setName'
  end subroutine

  recursive subroutine TransformInfoInterface_jm_setObjectFile_1(this, j_value)
    class(TransformInfoInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: TransformInfoInterface.setObjectFile'
  end subroutine

  recursive subroutine TransformInfoInterface_jm_setObject_1(this, j_anyType)
    class(TransformInfoInterface), target :: this
    class(JObject), target, optional :: j_anyType
    error stop 'AbstractMethodError: TransformInfoInterface.setObject'
  end subroutine

  recursive subroutine TransformInfoInterface_jm_setObjectConfigInterface_1(this, j_transformInfoObjectConfigInterface)
    class(TransformInfoInterface), target :: this
    class(TransformInfoObjectConfigInterface), target, optional :: j_transformInfoObjectConfigInterface
    error stop 'AbstractMethodError: TransformInfoInterface.setObjectConfigInterface'
  end subroutine

  recursive function TransformInfoInterface_jm_getObjectConfigInterface_0(this) result(jresult)
    class(TransformInfoInterface), target :: this
    class(TransformInfoObjectConfigInterface), pointer :: jresult
    error stop 'AbstractMethodError: TransformInfoInterface.getObjectConfigInterface'
  end function

  recursive subroutine TransformInfoInterface_jm_setTemplateFile_1(this, j_value)
    class(TransformInfoInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: TransformInfoInterface.setTemplateFile'
  end subroutine

  recursive subroutine TransformInfoInterface_jm_setTemplate_1(this, j_value)
    class(TransformInfoInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: TransformInfoInterface.setTemplate'
  end subroutine

  recursive subroutine TransformInfoInterface_jm_setDataFile_1(this, j_value)
    class(TransformInfoInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: TransformInfoInterface.setDataFile'
  end subroutine

  recursive subroutine TransformInfoInterface_jm_setData_1(this, j_value)
    class(TransformInfoInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: TransformInfoInterface.setData'
  end subroutine

  recursive subroutine TransformInfoInterface_jm_setChild_0(this)
    class(TransformInfoInterface), target :: this
    error stop 'AbstractMethodError: TransformInfoInterface.setChild'
  end subroutine

  recursive function TransformInfoInterface_jm_isChild_0(this) result(jresult)
    class(TransformInfoInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: TransformInfoInterface.isChild'
  end function
end module TransformInfoInterface_m

