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
! package org.allbinary.logic.visual.transform.info.objectConfig
module TransformInfoObjectConfigInterface_m
  use JR_m
  use BasicArrayList_m
  use DomDocumentMappingInterface_m
  use TransformInfoInterface_m
  implicit none

  type, extends(DomDocumentMappingInterface) :: TransformInfoObjectConfigInterface
  contains
    procedure :: jm_containsView_1 => TransformInfoObjectConfigInterface_jm_containsView_1
    procedure :: jm_getName_0 => TransformInfoObjectConfigInterface_jm_getName_0
    procedure :: jm_getTransformsGroup_1 => TransformInfoObjectConfigInterface_jm_getTransformsGroup_1
    procedure :: jm_getTransforms_0 => TransformInfoObjectConfigInterface_jm_getTransforms_0
    procedure :: jm_getParentTransforms_0 => TransformInfoObjectConfigInterface_jm_getParentTransforms_0
    procedure :: jm_getGroupTransforms_0 => TransformInfoObjectConfigInterface_jm_getGroupTransforms_0
    procedure :: jm_getOutputTypeName_0 => TransformInfoObjectConfigInterface_jm_getOutputTypeName_0
    procedure :: jm_setOutputTypeName_1 => TransformInfoObjectConfigInterface_jm_setOutputTypeName_1
    procedure :: jm_getInputOutputTypeName_0 => TransformInfoObjectConfigInterface_jm_getInputOutputTypeName_0
    procedure :: jm_getInputOutputTypeFile_0 => TransformInfoObjectConfigInterface_jm_getInputOutputTypeFile_0
    procedure :: jm_getImportUriPath_0 => TransformInfoObjectConfigInterface_jm_getImportUriPath_0
    procedure :: jm_toString_0 => TransformInfoObjectConfigInterface_jm_toString_0
  end type


contains

  function TransformInfoObjectConfigInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoObjectConfigInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoObjectConfigInterface)
      jresult => object
    end select
  end function

  function TransformInfoObjectConfigInterface_jnew_0() result(this)
    class(TransformInfoObjectConfigInterface), pointer :: this
    allocate(this)
    this%jclass = 'TransformInfoObjectConfigInterface'
  end function

  recursive function TransformInfoObjectConfigInterface_jm_containsView_1(this, j_transformInfoInterface) result(jresult)
    class(TransformInfoObjectConfigInterface), target :: this
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    logical :: jresult
    error stop 'AbstractMethodError: TransformInfoObjectConfigInterface.containsView'
  end function

  recursive function TransformInfoObjectConfigInterface_jm_getName_0(this) result(jresult)
    class(TransformInfoObjectConfigInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: TransformInfoObjectConfigInterface.getName'
  end function

  recursive function TransformInfoObjectConfigInterface_jm_getTransformsGroup_1(this, j_group) result(jresult)
    class(TransformInfoObjectConfigInterface), target :: this
    character(len=*), intent(in) :: j_group
    class(BasicArrayList), pointer :: jresult
    error stop 'AbstractMethodError: TransformInfoObjectConfigInterface.getTransformsGroup'
  end function

  recursive function TransformInfoObjectConfigInterface_jm_getTransforms_0(this) result(jresult)
    class(TransformInfoObjectConfigInterface), target :: this
    class(BasicArrayList), pointer :: jresult
    error stop 'AbstractMethodError: TransformInfoObjectConfigInterface.getTransforms'
  end function

  recursive function TransformInfoObjectConfigInterface_jm_getParentTransforms_0(this) result(jresult)
    class(TransformInfoObjectConfigInterface), target :: this
    class(BasicArrayList), pointer :: jresult
    error stop 'AbstractMethodError: TransformInfoObjectConfigInterface.getParentTransforms'
  end function

  recursive function TransformInfoObjectConfigInterface_jm_getGroupTransforms_0(this) result(jresult)
    class(TransformInfoObjectConfigInterface), target :: this
    class(BasicArrayList), pointer :: jresult
    error stop 'AbstractMethodError: TransformInfoObjectConfigInterface.getGroupTransforms'
  end function

  recursive function TransformInfoObjectConfigInterface_jm_getOutputTypeName_0(this) result(jresult)
    class(TransformInfoObjectConfigInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: TransformInfoObjectConfigInterface.getOutputTypeName'
  end function

  recursive subroutine TransformInfoObjectConfigInterface_jm_setOutputTypeName_1(this, j_value)
    class(TransformInfoObjectConfigInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: TransformInfoObjectConfigInterface.setOutputTypeName'
  end subroutine

  recursive function TransformInfoObjectConfigInterface_jm_getInputOutputTypeName_0(this) result(jresult)
    class(TransformInfoObjectConfigInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: TransformInfoObjectConfigInterface.getInputOutputTypeName'
  end function

  recursive function TransformInfoObjectConfigInterface_jm_getInputOutputTypeFile_0(this) result(jresult)
    class(TransformInfoObjectConfigInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: TransformInfoObjectConfigInterface.getInputOutputTypeFile'
  end function

  recursive function TransformInfoObjectConfigInterface_jm_getImportUriPath_0(this) result(jresult)
    class(TransformInfoObjectConfigInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: TransformInfoObjectConfigInterface.getImportUriPath'
  end function

  recursive function TransformInfoObjectConfigInterface_jm_toString_0(this) result(jresult)
    class(TransformInfoObjectConfigInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: TransformInfoObjectConfigInterface.toString'
  end function
end module TransformInfoObjectConfigInterface_m

