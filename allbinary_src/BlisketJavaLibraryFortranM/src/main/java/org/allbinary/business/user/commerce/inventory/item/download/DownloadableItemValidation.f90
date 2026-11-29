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
! package org.allbinary.business.user.commerce.inventory.item.download
module DownloadableItemValidation_m
  use JR_m
  use LogUtil_m
  use AbSqlData_m
  use Validation_m
  use StringMaker_m
  use StringValidationUtil_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use DownloadableItem_m
  use String_m
  use Long_m
  implicit none

  type, extends(Validation) :: DownloadableItemValidation
    class(LogUtil), pointer :: f_logUtil => null()
    class(DownloadableItem), pointer :: f_downloadableItem => null()
  contains
    procedure :: jm_isValid_0 => DownloadableItemValidation_jm_isValid_0
    procedure :: jm_validationInfo_0 => DownloadableItemValidation_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => DownloadableItemValidation_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => DownloadableItemValidation_jm_toValidationInfoNode_1
  end type


contains

  function DownloadableItemValidation_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DownloadableItemValidation), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DownloadableItemValidation)
      jresult => object
    end select
  end function

  recursive function DownloadableItemValidation_jnew_1(j_downloadableItem) result(this)
    class(DownloadableItem), target, optional :: j_downloadableItem
    class(DownloadableItemValidation), pointer :: this
    allocate(this)
    this%jclass = 'DownloadableItemValidation'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        this%f_downloadableItem => j_downloadableItem
  end function

  recursive function DownloadableItemValidation_jm_isValid_0(this) result(jresult)
    class(DownloadableItemValidation), target :: this
    logical :: jresult
    character(len=:), allocatable :: j_size
    character(len=:), allocatable :: jtemp1
    character(len=:), allocatable :: jtemp2
    class(StringValidationUtil), pointer :: jtemp3
    character(len=:), allocatable :: jtemp4
    character(len=:), allocatable :: jtemp5
    character(len=:), allocatable :: jtemp6
    character(len=:), allocatable :: jtemp7
    character(len=:), allocatable :: jtemp8
    character(len=:), allocatable :: jtemp9
    character(len=:), allocatable :: jtemp10
    character(len=:), allocatable :: jtemp11
    character(len=:), allocatable :: jtemp12
    character(len=:), allocatable :: jtemp13
    integer(8) :: jtemp14
    integer(8) :: jtemp15
    character(len=:), allocatable :: jtemp16
    class(LogConfigTypeFactory), pointer :: jtemp17
    logical :: jsc_N69797
    logical :: jsc_N69801
    logical :: jsc_N69949
    logical :: jsc_N70063
    logical :: jsc_N70067
    logical :: jsc_N70215
    logical :: jsc_N70219
    logical :: jsc_N70367
    logical :: jsc_N70371
    logical :: jsc_N70519
    logical :: jsc_N70523
    logical :: jsc_N70671
    logical :: jsc_N70675
    logical :: jsc_N70912
    logical :: jsc_N71133
    logical :: jsc_N71350
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jsc_N69801 = .false.
            if (.not. jsc_N69801) then
                jtemp1 = this%f_downloadableItem%jm_getId_0()
                jsc_N69801 = (len(jtemp1) < 1)
            end if
            jsc_N69797 = jsc_N69801
            if (.not. jsc_N69797) then
                jtemp2 = this%f_downloadableItem%jm_getId_0()
                jsc_N69797 = (len(jtemp2) > AbSqlData_jstatic_MAXNUM())
            end if
            if (jsc_N69797) then
                jresult = .false.
                return
            end if
            jsc_N69949 = .true.
            if (jsc_N69949) then
                jtemp3 => StringValidationUtil_jm_getInstance_0()
                jsc_N69949 = (.not. jtemp3%jm_isNumber_1(this%f_downloadableItem%jm_getId_0()))
            end if
            if (jsc_N69949) then
                jresult = .false.
                return
            end if
            jsc_N70067 = .false.
            if (.not. jsc_N70067) then
                jtemp4 = this%f_downloadableItem%jm_getSystem_0()
                jsc_N70067 = (len(jtemp4) < 1)
            end if
            jsc_N70063 = jsc_N70067
            if (.not. jsc_N70063) then
                jtemp5 = this%f_downloadableItem%jm_getSystem_0()
                jsc_N70063 = (len(jtemp5) > AbSqlData_jstatic_MAXSTRING())
            end if
            if (jsc_N70063) then
                jresult = .false.
                return
            end if
            jsc_N70219 = .false.
            if (.not. jsc_N70219) then
                jtemp6 = this%f_downloadableItem%jm_getPlatform_0()
                jsc_N70219 = (len(jtemp6) < 1)
            end if
            jsc_N70215 = jsc_N70219
            if (.not. jsc_N70215) then
                jtemp7 = this%f_downloadableItem%jm_getPlatform_0()
                jsc_N70215 = (len(jtemp7) > AbSqlData_jstatic_MAXSTRING())
            end if
            if (jsc_N70215) then
                jresult = .false.
                return
            end if
            jsc_N70371 = .false.
            if (.not. jsc_N70371) then
                jtemp8 = this%f_downloadableItem%jm_getSpecialName_0()
                jsc_N70371 = (len(jtemp8) < 0)
            end if
            jsc_N70367 = jsc_N70371
            if (.not. jsc_N70367) then
                jtemp9 = this%f_downloadableItem%jm_getSpecialName_0()
                jsc_N70367 = (len(jtemp9) > AbSqlData_jstatic_MAXSTRING())
            end if
            if (jsc_N70367) then
                jresult = .false.
                return
            end if
            jsc_N70523 = .false.
            if (.not. jsc_N70523) then
                jtemp10 = this%f_downloadableItem%jm_getVersion_0()
                jsc_N70523 = (len(jtemp10) < 1)
            end if
            jsc_N70519 = jsc_N70523
            if (.not. jsc_N70519) then
                jtemp11 = this%f_downloadableItem%jm_getVersion_0()
                jsc_N70519 = (len(jtemp11) > AbSqlData_jstatic_MAXSTRING())
            end if
            if (jsc_N70519) then
                jresult = .false.
                return
            end if
            jsc_N70675 = .false.
            if (.not. jsc_N70675) then
                jtemp12 = this%f_downloadableItem%jm_getChanges_0()
                jsc_N70675 = (len(jtemp12) < 1)
            end if
            jsc_N70671 = jsc_N70675
            if (.not. jsc_N70671) then
                jtemp13 = this%f_downloadableItem%jm_getChanges_0()
                jsc_N70671 = (len(jtemp13) > AbSqlData_jstatic_MAXBLOB())
            end if
            if (jsc_N70671) then
                jresult = .false.
                return
            end if
            if ((.not. associated(this%f_downloadableItem%jm_getSize_0()))) then
                jresult = .false.
                return
            else
                jtemp14 = this%f_downloadableItem%jm_getSize_0()
                j_size = JR_toString(jtemp14)
                jsc_N70912 = (len(j_size) < 1)
                if (.not. jsc_N70912) then
                    jsc_N70912 = (len(j_size) > AbSqlData_jstatic_MAXNUM())
                end if
                if (jsc_N70912) then
                    jresult = .false.
                    return
                end if
            end if
            if ((.not. associated(this%f_downloadableItem%jm_getValidTime_0()))) then
                jresult = .false.
                return
            else
                jtemp15 = this%f_downloadableItem%jm_getValidTime_0()
                j_size = JR_toString(jtemp15)
                jsc_N71133 = (len(j_size) < 1)
                if (.not. jsc_N71133) then
                    jsc_N71133 = (len(j_size) > AbSqlData_jstatic_MAXNUM())
                end if
                if (jsc_N71133) then
                    jresult = .false.
                    return
                end if
            end if
            if (.false.) then
                jresult = .false.
                return
            else
                jtemp16 = this%f_downloadableItem%jm_getRetries_0()
                j_size = jtemp16
                jsc_N71350 = (len(j_size) < 1)
                if (.not. jsc_N71350) then
                    jsc_N71350 = (len(j_size) > AbSqlData_jstatic_MAXNUM())
                end if
                if (jsc_N71350) then
                    jresult = .false.
                    return
                end if
            end if
            jresult = .true.
            return
  end function

  recursive function DownloadableItemValidation_jm_validationInfo_0(this) result(jresult)
    class(DownloadableItemValidation), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_size
    character(len=:), allocatable :: jtemp18
    character(len=:), allocatable :: jtemp19
    class(StringValidationUtil), pointer :: jtemp20
    character(len=:), allocatable :: jtemp21
    character(len=:), allocatable :: jtemp22
    character(len=:), allocatable :: jtemp23
    character(len=:), allocatable :: jtemp24
    character(len=:), allocatable :: jtemp25
    character(len=:), allocatable :: jtemp26
    character(len=:), allocatable :: jtemp27
    character(len=:), allocatable :: jtemp28
    character(len=:), allocatable :: jtemp29
    character(len=:), allocatable :: jtemp30
    integer(8) :: jtemp31
    integer(8) :: jtemp32
    character(len=:), allocatable :: jtemp33
    class(LogConfigTypeFactory), pointer :: jtemp34
    logical :: jsc_N71751
    logical :: jsc_N71755
    logical :: jsc_N71976
    logical :: jsc_N72097
    logical :: jsc_N72101
    logical :: jsc_N72322
    logical :: jsc_N72326
    logical :: jsc_N72547
    logical :: jsc_N72551
    logical :: jsc_N72772
    logical :: jsc_N72776
    logical :: jsc_N72997
    logical :: jsc_N73001
    logical :: jsc_N73311
    logical :: jsc_N73612
    logical :: jsc_N73909
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_stringBuffer => StringMaker_jnew_0()
            jsc_N71755 = .false.
            if (.not. jsc_N71755) then
                jtemp18 = this%f_downloadableItem%jm_getId_0()
                jsc_N71755 = (len(jtemp18) < 1)
            end if
            jsc_N71751 = jsc_N71755
            if (.not. jsc_N71751) then
                jtemp19 = this%f_downloadableItem%jm_getId_0()
                jsc_N71751 = (len(jtemp19) > AbSqlData_jstatic_MAXNUM())
            end if
            if (jsc_N71751) then
                jdiscardRef => j_stringBuffer%jm_append_1('Id is invalid. Must be number < ')
                jdiscardRef => j_stringBuffer%jm_appendint_1(AbSqlData_jstatic_MAXNUM())
                jdiscardRef => j_stringBuffer%jm_append_1(' and > 0 digits.<br/>')
            end if
            jsc_N71976 = .true.
            if (jsc_N71976) then
                jtemp20 => StringValidationUtil_jm_getInstance_0()
                jsc_N71976 = (.not. jtemp20%jm_isNumber_1(this%f_downloadableItem%jm_getId_0()))
            end if
            if (jsc_N71976) then
                jdiscardRef => j_stringBuffer%jm_append_1('Id is invalid. Must be > 0.<br/>')
            end if
            jsc_N72101 = .false.
            if (.not. jsc_N72101) then
                jtemp21 = this%f_downloadableItem%jm_getSystem_0()
                jsc_N72101 = (len(jtemp21) < 1)
            end if
            jsc_N72097 = jsc_N72101
            if (.not. jsc_N72097) then
                jtemp22 = this%f_downloadableItem%jm_getSystem_0()
                jsc_N72097 = (len(jtemp22) > AbSqlData_jstatic_MAXSTRING())
            end if
            if (jsc_N72097) then
                jdiscardRef => j_stringBuffer%jm_append_1('System value is invalid. Must be < ')
                jdiscardRef => j_stringBuffer%jm_appendint_1(AbSqlData_jstatic_MAXSTRING())
                jdiscardRef => j_stringBuffer%jm_append_1(' and > 0 characters long.<br/>')
            end if
            jsc_N72326 = .false.
            if (.not. jsc_N72326) then
                jtemp23 = this%f_downloadableItem%jm_getPlatform_0()
                jsc_N72326 = (len(jtemp23) < 1)
            end if
            jsc_N72322 = jsc_N72326
            if (.not. jsc_N72322) then
                jtemp24 = this%f_downloadableItem%jm_getPlatform_0()
                jsc_N72322 = (len(jtemp24) > AbSqlData_jstatic_MAXSTRING())
            end if
            if (jsc_N72322) then
                jdiscardRef => j_stringBuffer%jm_append_1('Platform value is invalid. Must be < ')
                jdiscardRef => j_stringBuffer%jm_appendint_1(AbSqlData_jstatic_MAXSTRING())
                jdiscardRef => j_stringBuffer%jm_append_1(' and > 0 characters long.<br/>')
            end if
            jsc_N72551 = .false.
            if (.not. jsc_N72551) then
                jtemp25 = this%f_downloadableItem%jm_getSpecialName_0()
                jsc_N72551 = (len(jtemp25) < 0)
            end if
            jsc_N72547 = jsc_N72551
            if (.not. jsc_N72547) then
                jtemp26 = this%f_downloadableItem%jm_getSpecialName_0()
                jsc_N72547 = (len(jtemp26) > AbSqlData_jstatic_MAXSTRING())
            end if
            if (jsc_N72547) then
                jdiscardRef => j_stringBuffer%jm_append_1('Special Name value is invalid. Must be < ')
                jdiscardRef => j_stringBuffer%jm_appendint_1(AbSqlData_jstatic_MAXSTRING())
                jdiscardRef => j_stringBuffer%jm_append_1(' and > 0 characters long.<br/>')
            end if
            jsc_N72776 = .false.
            if (.not. jsc_N72776) then
                jtemp27 = this%f_downloadableItem%jm_getVersion_0()
                jsc_N72776 = (len(jtemp27) < 1)
            end if
            jsc_N72772 = jsc_N72776
            if (.not. jsc_N72772) then
                jtemp28 = this%f_downloadableItem%jm_getVersion_0()
                jsc_N72772 = (len(jtemp28) > AbSqlData_jstatic_MAXSTRING())
            end if
            if (jsc_N72772) then
                jdiscardRef => j_stringBuffer%jm_append_1('Version value is invalid. Must be < ')
                jdiscardRef => j_stringBuffer%jm_appendint_1(AbSqlData_jstatic_MAXSTRING())
                jdiscardRef => j_stringBuffer%jm_append_1(' and > 0 characters long.<br/>')
            end if
            jsc_N73001 = .false.
            if (.not. jsc_N73001) then
                jtemp29 = this%f_downloadableItem%jm_getChanges_0()
                jsc_N73001 = (len(jtemp29) < 0)
            end if
            jsc_N72997 = jsc_N73001
            if (.not. jsc_N72997) then
                jtemp30 = this%f_downloadableItem%jm_getChanges_0()
                jsc_N72997 = (len(jtemp30) > AbSqlData_jstatic_MAXBLOB())
            end if
            if (jsc_N72997) then
                jdiscardRef => j_stringBuffer%jm_append_1('Changes value is invalid. Must be < ')
                jdiscardRef => j_stringBuffer%jm_appendint_1(AbSqlData_jstatic_MAXBLOB())
                jdiscardRef => j_stringBuffer%jm_append_1(' and >= 0 characters long.<br/>')
            end if
            if ((.not. associated(this%f_downloadableItem%jm_getSize_0()))) then
                jdiscardRef => j_stringBuffer%jm_append_1('File Size is null')
            else
                jtemp31 = this%f_downloadableItem%jm_getSize_0()
                j_size = JR_toString(jtemp31)
                jsc_N73311 = (len(j_size) < 1)
                if (.not. jsc_N73311) then
                    jsc_N73311 = (len(j_size) > AbSqlData_jstatic_MAXNUM())
                end if
                if (jsc_N73311) then
                    jdiscardRef => j_stringBuffer%jm_append_1('File Size is invalid. Must be number < ')
                    jdiscardRef => j_stringBuffer%jm_appendint_1(AbSqlData_jstatic_MAXNUM())
                    jdiscardRef => j_stringBuffer%jm_append_1(' and > 0 digits.<br/>')
                end if
            end if
            if ((.not. associated(this%f_downloadableItem%jm_getValidTime_0()))) then
                jdiscardRef => j_stringBuffer%jm_append_1('Valid Time is null')
            else
                jtemp32 = this%f_downloadableItem%jm_getValidTime_0()
                j_size = JR_toString(jtemp32)
                jsc_N73612 = (len(j_size) < 1)
                if (.not. jsc_N73612) then
                    jsc_N73612 = (len(j_size) > AbSqlData_jstatic_MAXNUM())
                end if
                if (jsc_N73612) then
                    jdiscardRef => j_stringBuffer%jm_append_1('Valid Time is invalid. Must be number < ')
                    jdiscardRef => j_stringBuffer%jm_appendint_1(AbSqlData_jstatic_MAXNUM())
                    jdiscardRef => j_stringBuffer%jm_append_1(' and > 0 digits.<br/>')
                end if
            end if
            if (.false.) then
                jdiscardRef => j_stringBuffer%jm_append_1('Retries is null')
            else
                jtemp33 = this%f_downloadableItem%jm_getRetries_0()
                j_size = jtemp33
                jsc_N73909 = (len(j_size) < 1)
                if (.not. jsc_N73909) then
                    jsc_N73909 = (len(j_size) > AbSqlData_jstatic_MAXNUM())
                end if
                if (jsc_N73909) then
                    jdiscardRef => j_stringBuffer%jm_append_1('Retries is invalid. Must be number < ')
                    jdiscardRef => j_stringBuffer%jm_appendint_1(AbSqlData_jstatic_MAXNUM())
                    jdiscardRef => j_stringBuffer%jm_append_1(' and > 0 digits.<br/>')
                end if
            end if
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function DownloadableItemValidation_jm_toValidationInfoDoc_0(this) result(jresult)
    class(DownloadableItemValidation), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function DownloadableItemValidation_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(DownloadableItemValidation), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function
end module DownloadableItemValidation_m

