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
module TransformInfoProperties_m
  use JR_m
  implicit none

  type, extends(JObject) :: TransformInfoProperties
    character(len=:), allocatable :: f_name
    character(len=:), allocatable :: f_label
    character(len=:), allocatable :: f_description
    character(len=:), allocatable :: f_objectFileName
    character(len=:), allocatable :: f_objectConfigFileName
    character(len=:), allocatable :: f_templateFileName
  contains
    procedure :: jm_setName_1 => TransformInfoProperties_jm_setName_1
    procedure :: jm_setDescription_1 => TransformInfoProperties_jm_setDescription_1
    procedure :: jm_setViewFile_1 => TransformInfoProperties_jm_setViewFile_1
    procedure :: jm_setTemplateFile_1 => TransformInfoProperties_jm_setTemplateFile_1
    procedure :: jm_setObjectConfigFile_1 => TransformInfoProperties_jm_setObjectConfigFile_1
    procedure :: jm_getName_0 => TransformInfoProperties_jm_getName_0
    procedure :: jm_getLabel_0 => TransformInfoProperties_jm_getLabel_0
    procedure :: jm_getDescription_0 => TransformInfoProperties_jm_getDescription_0
    procedure :: jm_getViewFile_0 => TransformInfoProperties_jm_getViewFile_0
    procedure :: jm_getTemplateFile_0 => TransformInfoProperties_jm_getTemplateFile_0
    procedure :: jm_getObjectConfigFile_0 => TransformInfoProperties_jm_getObjectConfigFile_0
  end type


contains

  function TransformInfoProperties_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoProperties), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoProperties)
      jresult => object
    end select
  end function

  recursive function TransformInfoProperties_jnew_6(j_name, j_label, j_description, j_objectFileName, j_objectConfigFileName, j_templateFileName) result(this)
    character(len=*), intent(in) :: j_name
    character(len=*), intent(in) :: j_label
    character(len=*), intent(in) :: j_description
    character(len=*), intent(in) :: j_objectFileName
    character(len=*), intent(in) :: j_objectConfigFileName
    character(len=*), intent(in) :: j_templateFileName
    class(TransformInfoProperties), pointer :: this
    allocate(this)
    this%jclass = 'TransformInfoProperties'
    this%f_name = ''
    this%f_label = ''
    this%f_description = ''
    this%f_objectFileName = ''
    this%f_objectConfigFileName = ''
    this%f_templateFileName = ''
    
    
    
    
    
    
        this%f_name = j_name
        this%f_label = j_label
        this%f_description = j_description
        this%f_objectFileName = j_objectFileName
        this%f_templateFileName = j_templateFileName
        this%f_objectConfigFileName = j_objectConfigFileName
  end function

  recursive subroutine TransformInfoProperties_jm_setName_1(this, j_value)
    class(TransformInfoProperties), target :: this
    character(len=*), intent(in) :: j_value
        this%f_name = j_value
  end subroutine

  recursive subroutine TransformInfoProperties_jm_setDescription_1(this, j_value)
    class(TransformInfoProperties), target :: this
    character(len=*), intent(in) :: j_value
        this%f_description = j_value
  end subroutine

  recursive subroutine TransformInfoProperties_jm_setViewFile_1(this, j_value)
    class(TransformInfoProperties), target :: this
    character(len=*), intent(in) :: j_value
        this%f_objectFileName = j_value
  end subroutine

  recursive subroutine TransformInfoProperties_jm_setTemplateFile_1(this, j_value)
    class(TransformInfoProperties), target :: this
    character(len=*), intent(in) :: j_value
        this%f_templateFileName = j_value
  end subroutine

  recursive subroutine TransformInfoProperties_jm_setObjectConfigFile_1(this, j_value)
    class(TransformInfoProperties), target :: this
    character(len=*), intent(in) :: j_value
        this%f_objectConfigFileName = j_value
  end subroutine

  recursive function TransformInfoProperties_jm_getName_0(this) result(jresult)
    class(TransformInfoProperties), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_name
        return
  end function

  recursive function TransformInfoProperties_jm_getLabel_0(this) result(jresult)
    class(TransformInfoProperties), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_label
        return
  end function

  recursive function TransformInfoProperties_jm_getDescription_0(this) result(jresult)
    class(TransformInfoProperties), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_description
        return
  end function

  recursive function TransformInfoProperties_jm_getViewFile_0(this) result(jresult)
    class(TransformInfoProperties), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_objectFileName
        return
  end function

  recursive function TransformInfoProperties_jm_getTemplateFile_0(this) result(jresult)
    class(TransformInfoProperties), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_templateFileName
        return
  end function

  recursive function TransformInfoProperties_jm_getObjectConfigFile_0(this) result(jresult)
    class(TransformInfoProperties), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_objectConfigFileName
        return
  end function
end module TransformInfoProperties_m

