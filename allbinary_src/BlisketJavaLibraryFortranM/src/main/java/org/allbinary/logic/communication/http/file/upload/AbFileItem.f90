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
! package org.allbinary.logic.communication.http.file.upload
module AbFileItem_m
  use JR_m
  use File_m
  use IOException_m
  use InputStream_m
  use OutputStream_m
  use UnsupportedEncodingException_m
  use ForcedLogUtil_m
  use LogUtil_m
  use AbFile_m
  use StringUtil_m
  use StringValidationUtil_m
  use CommonStrings_m
  use FileItem_m
  use FileItemHeaders_m
  use FileItemUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(FileItem) :: AbFileItem
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    character(len=:), allocatable :: f_name
    character(len=:), allocatable :: f_fieldName
    integer(4), allocatable :: f_byteArray(:)
  contains
    procedure :: jm_getInputStream_0 => AbFileItem_jm_getInputStream_0
    procedure :: jm_getContentType_0 => AbFileItem_jm_getContentType_0
    procedure :: jm_getName_0 => AbFileItem_jm_getName_0
    procedure :: jm_isInMemory_0 => AbFileItem_jm_isInMemory_0
    procedure :: jm_getSize_0 => AbFileItem_jm_getSize_0
    procedure :: jm_get_0 => AbFileItem_jm_get_0
    procedure :: jm_getString_1 => AbFileItem_jm_getString_1
    procedure :: jm_getString_0 => AbFileItem_jm_getString_0
    procedure :: jm_write_1 => AbFileItem_jm_write_1
    procedure :: jm_write_1b => AbFileItem_jm_write_1b
    procedure :: jm_delete_0 => AbFileItem_jm_delete_0
    procedure :: jm_getFieldName_0 => AbFileItem_jm_getFieldName_0
    procedure :: jm_setFieldName_1 => AbFileItem_jm_setFieldName_1
    procedure :: jm_isFormField_0 => AbFileItem_jm_isFormField_0
    procedure :: jm_setFormField_1 => AbFileItem_jm_setFormField_1
    procedure :: jm_getOutputStream_0 => AbFileItem_jm_getOutputStream_0
    procedure :: jm_getHeaders_0 => AbFileItem_jm_getHeaders_0
    procedure :: jm_setHeaders_1 => AbFileItem_jm_setHeaders_1
  end type


contains

  function AbFileItem_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AbFileItem), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AbFileItem)
      jresult => object
    end select
  end function

  recursive function AbFileItem_jnew_3(j_name, j_fieldName, j_byteArray) result(this)
    character(len=*), intent(in) :: j_name
    character(len=*), intent(in) :: j_fieldName
    integer(4) :: j_byteArray(:)
    class(AbFileItem), pointer :: this
    allocate(this)
    this%jclass = 'AbFileItem'
    this%f_name = ''
    this%f_fieldName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    
        this%f_name = j_name
        this%f_fieldName = j_fieldName
        this%f_byteArray = j_byteArray
  end function

  recursive function AbFileItem_jm_getInputStream_0(this) result(jresult)
    class(AbFileItem), target :: this
    class(InputStream), pointer :: jresult
        error stop JR_toString(JR_newJObject('IOException'))
  end function

  recursive function AbFileItem_jm_getContentType_0(this) result(jresult)
    class(AbFileItem), target :: this
    character(len=:), allocatable :: jresult
        jresult = null()
        return
  end function

  recursive function AbFileItem_jm_getName_0(this) result(jresult)
    class(AbFileItem), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_name
        return
  end function

  recursive function AbFileItem_jm_isInMemory_0(this) result(jresult)
    class(AbFileItem), target :: this
    logical :: jresult
        jresult = .true.
        return
  end function

  recursive function AbFileItem_jm_getSize_0(this) result(jresult)
    class(AbFileItem), target :: this
    integer(8) :: jresult
        jresult = int(size(this%f_byteArray, 1), 8)
        return
  end function

  recursive function AbFileItem_jm_get_0(this) result(jresult)
    class(AbFileItem), target :: this
    integer(4), allocatable :: jresult(:)
        jresult = this%f_byteArray
        return
  end function

  recursive function AbFileItem_jm_getString_1(this, j_encoding) result(jresult)
    class(AbFileItem), target :: this
    character(len=*), intent(in) :: j_encoding
    character(len=:), allocatable :: jresult
        jresult = JR_fromChars(this%f_byteArray, j_encoding)
        return
  end function

  recursive function AbFileItem_jm_getString_0(this) result(jresult)
    class(AbFileItem), target :: this
    character(len=:), allocatable :: jresult
    class(FileItemUtil), pointer :: jtemp1
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(StringUtil), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp1 => FileItemUtil_jm_getInstance_0()
            jresult = jtemp1%jm_getString_1(this%f_byteArray)
            return
  end function

  recursive subroutine AbFileItem_jm_write_1(this, j_file)
    class(AbFileItem), target :: this
    class(File), target, optional :: j_file
        error stop JR_toString(JR_newJObject('Exception'))
  end subroutine

  recursive subroutine AbFileItem_jm_write_1b(this, j_file)
    class(AbFileItem), target :: this
    class(AbFile), target, optional :: j_file
        error stop JR_toString(JR_newJObject('Exception'))
  end subroutine

  recursive subroutine AbFileItem_jm_delete_0(this)
    class(AbFileItem), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call ForcedLogUtil_jm_log_2(this%f_commonStrings%f_NOT_IMPLEMENTED, 'delete()')
  end subroutine

  recursive function AbFileItem_jm_getFieldName_0(this) result(jresult)
    class(AbFileItem), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_fieldName
        return
  end function

  recursive subroutine AbFileItem_jm_setFieldName_1(this, j_name)
    class(AbFileItem), target :: this
    character(len=*), intent(in) :: j_name
        this%f_fieldName = j_name
  end subroutine

  recursive function AbFileItem_jm_isFormField_0(this) result(jresult)
    class(AbFileItem), target :: this
    logical :: jresult
    class(StringValidationUtil), pointer :: jtemp4
        jtemp4 => StringValidationUtil_jm_getInstance_0()
        if (jtemp4%jm_isEmpty_1(this%f_fieldName)) then
            jresult = .false.
            return
        else
            jresult = .true.
            return
        end if
  end function

  recursive subroutine AbFileItem_jm_setFormField_1(this, j_state)
    class(AbFileItem), target :: this
    logical, value :: j_state
    continue
  end subroutine

  recursive function AbFileItem_jm_getOutputStream_0(this) result(jresult)
    class(AbFileItem), target :: this
    class(OutputStream), pointer :: jresult
        error stop JR_toString(JR_newJObject('IOException'))
  end function

  recursive function AbFileItem_jm_getHeaders_0(this) result(jresult)
    class(AbFileItem), target :: this
    class(FileItemHeaders), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive subroutine AbFileItem_jm_setHeaders_1(this, j_fih)
    class(AbFileItem), target :: this
    class(FileItemHeaders), target, optional :: j_fih
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine
end module AbFileItem_m

