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
! package org.allbinary.business.user.commerce.inventory.item
module BasicItemValidation_m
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
  use ItemInterface_m
  use String_m
  use Money_m
  implicit none

  type, extends(Validation) :: BasicItemValidation
    class(LogUtil), pointer :: f_logUtil => null()
    integer(4) :: f_MAXWEIGHT = 0
    integer(4) :: f_MAXPRICE = 0
    class(ItemInterface), pointer :: f_itemInterface => null()
  contains
    procedure :: jm_isValid_0 => BasicItemValidation_jm_isValid_0
    procedure :: jm_validationInfo_0 => BasicItemValidation_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => BasicItemValidation_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => BasicItemValidation_jm_toValidationInfoNode_1
  end type


contains

  function BasicItemValidation_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicItemValidation), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicItemValidation)
      jresult => object
    end select
  end function

  recursive function BasicItemValidation_jnew_1(j_itemInterface) result(this)
    class(ItemInterface), target, optional :: j_itemInterface
    class(BasicItemValidation), pointer :: this
    allocate(this)
    this%jclass = 'BasicItemValidation'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_MAXWEIGHT = 14
    this%f_MAXPRICE = 14
    
        this%f_itemInterface => j_itemInterface
  end function

  recursive function BasicItemValidation_jm_isValid_0(this) result(jresult)
    class(BasicItemValidation), target :: this
    logical :: jresult
    class(StringValidationUtil), pointer :: j_stringValidationUtil
    character(len=:), allocatable :: jtemp1
    character(len=:), allocatable :: jtemp2
    character(len=:), allocatable :: jtemp3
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
    character(len=:), allocatable :: jtemp14
    character(len=:), allocatable :: jtemp15
    character(len=:), allocatable :: jtemp16
    character(len=:), allocatable :: jtemp17
    character(len=:), allocatable :: jtemp18
    character(len=:), allocatable :: jtemp19
    character(len=:), allocatable :: jtemp20
    character(len=:), allocatable :: jtemp21
    character(len=:), allocatable :: jtemp22
    class(Money), pointer :: jtemp23
    character(len=:), allocatable :: jtemp24
    character(len=:), allocatable :: jtemp25
    character(len=:), allocatable :: jtemp26
    character(len=:), allocatable :: jtemp27
    character(len=:), allocatable :: jtemp28
    character(len=:), allocatable :: jtemp29
    character(len=:), allocatable :: jtemp30
    character(len=:), allocatable :: jtemp31
    character(len=:), allocatable :: jtemp32
    character(len=:), allocatable :: jtemp33
    character(len=:), allocatable :: jtemp34
    character(len=:), allocatable :: jtemp35
    class(LogConfigTypeFactory), pointer :: jtemp36
    logical :: jsc_N70116
    logical :: jsc_N70120
    logical :: jsc_N70311
    logical :: jsc_N70417
    logical :: jsc_N70421
    logical :: jsc_N70569
    logical :: jsc_N70675
    logical :: jsc_N70679
    logical :: jsc_N70827
    logical :: jsc_N70933
    logical :: jsc_N70937
    logical :: jsc_N71080
    logical :: jsc_N71186
    logical :: jsc_N71190
    logical :: jsc_N71338
    logical :: jsc_N71342
    logical :: jsc_N71490
    logical :: jsc_N71494
    logical :: jsc_N71642
    logical :: jsc_N71646
    logical :: jsc_N71798
    logical :: jsc_N71802
    logical :: jsc_N71950
    logical :: jsc_N71954
    logical :: jsc_N72102
    logical :: jsc_N72106
    logical :: jsc_N72254
    logical :: jsc_N72353
    logical :: jsc_N72357
    logical :: jsc_N72509
    logical :: jsc_N72513
    logical :: jsc_N72661
    logical :: jsc_N72665
    logical :: jsc_N72813
    logical :: jsc_N72817
    logical :: jsc_N72965
    logical :: jsc_N72969
    logical :: jsc_N73117
    logical :: jsc_N73121
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jsc_N70120 = .false.
            if (.not. jsc_N70120) then
                jtemp1 = this%f_itemInterface%jm_getId_0()
                jsc_N70120 = (len(jtemp1) < 1)
            end if
            jsc_N70116 = jsc_N70120
            if (.not. jsc_N70116) then
                jtemp2 = this%f_itemInterface%jm_getId_0()
                jsc_N70116 = (len(jtemp2) > AbSqlData_jstatic_MAXNUM())
            end if
            if (jsc_N70116) then
                jresult = .false.
                return
            end if
            j_stringValidationUtil => StringValidationUtil_jm_getInstance_0()
            jsc_N70311 = .true.
            if (jsc_N70311) then
                jsc_N70311 = (.not. j_stringValidationUtil%jm_isNumber_1(this%f_itemInterface%jm_getId_0()))
            end if
            if (jsc_N70311) then
                jresult = .false.
                return
            end if
            jsc_N70421 = .false.
            if (.not. jsc_N70421) then
                jtemp3 = this%f_itemInterface%jm_getNumber_0()
                jsc_N70421 = (len(jtemp3) < 1)
            end if
            jsc_N70417 = jsc_N70421
            if (.not. jsc_N70417) then
                jtemp4 = this%f_itemInterface%jm_getNumber_0()
                jsc_N70417 = (len(jtemp4) > AbSqlData_jstatic_MAXNUM())
            end if
            if (jsc_N70417) then
                jresult = .false.
                return
            end if
            jsc_N70569 = .true.
            if (jsc_N70569) then
                jsc_N70569 = (.not. j_stringValidationUtil%jm_isNumber_1(this%f_itemInterface%jm_getNumber_0()))
            end if
            if (jsc_N70569) then
                jresult = .false.
                return
            end if
            jsc_N70679 = .false.
            if (.not. jsc_N70679) then
                jtemp5 = this%f_itemInterface%jm_getInBaskets_0()
                jsc_N70679 = (len(jtemp5) < 1)
            end if
            jsc_N70675 = jsc_N70679
            if (.not. jsc_N70675) then
                jtemp6 = this%f_itemInterface%jm_getInBaskets_0()
                jsc_N70675 = (len(jtemp6) > AbSqlData_jstatic_MAXNUM())
            end if
            if (jsc_N70675) then
                jresult = .false.
                return
            end if
            jsc_N70827 = .true.
            if (jsc_N70827) then
                jsc_N70827 = (.not. j_stringValidationUtil%jm_isNumber_1(this%f_itemInterface%jm_getInBaskets_0()))
            end if
            if (jsc_N70827) then
                jresult = .false.
                return
            end if
            jsc_N70937 = .false.
            if (.not. jsc_N70937) then
                jtemp7 = this%f_itemInterface%jm_getWeight_0()
                jsc_N70937 = (len(jtemp7) < 1)
            end if
            jsc_N70933 = jsc_N70937
            if (.not. jsc_N70933) then
                jtemp8 = this%f_itemInterface%jm_getWeight_0()
                jsc_N70933 = (len(jtemp8) > this%f_MAXWEIGHT)
            end if
            if (jsc_N70933) then
                jresult = .false.
                return
            end if
            jsc_N71080 = .true.
            if (jsc_N71080) then
                jsc_N71080 = (.not. j_stringValidationUtil%jm_isNumber_1(this%f_itemInterface%jm_getWeight_0()))
            end if
            if (jsc_N71080) then
                jresult = .false.
                return
            end if
            jsc_N71190 = .false.
            if (.not. jsc_N71190) then
                jtemp9 = this%f_itemInterface%jm_getEnabled_0()
                jsc_N71190 = (len(jtemp9) < 1)
            end if
            jsc_N71186 = jsc_N71190
            if (.not. jsc_N71186) then
                jtemp10 = this%f_itemInterface%jm_getEnabled_0()
                jsc_N71186 = (len(jtemp10) > AbSqlData_jstatic_MAXSTRING())
            end if
            if (jsc_N71186) then
                jresult = .false.
                return
            end if
            jsc_N71342 = .false.
            if (.not. jsc_N71342) then
                jtemp11 = this%f_itemInterface%jm_getNewOrUsed_0()
                jsc_N71342 = (len(jtemp11) < 1)
            end if
            jsc_N71338 = jsc_N71342
            if (.not. jsc_N71338) then
                jtemp12 = this%f_itemInterface%jm_getNewOrUsed_0()
                jsc_N71338 = (len(jtemp12) > AbSqlData_jstatic_MAXSTRING())
            end if
            if (jsc_N71338) then
                jresult = .false.
                return
            end if
            jsc_N71494 = .false.
            if (.not. jsc_N71494) then
                jtemp13 = this%f_itemInterface%jm_getSummary_0()
                jsc_N71494 = (len(jtemp13) < 1)
            end if
            jsc_N71490 = jsc_N71494
            if (.not. jsc_N71490) then
                jtemp14 = this%f_itemInterface%jm_getSummary_0()
                jsc_N71490 = (len(jtemp14) > AbSqlData_jstatic_MAXSTRING())
            end if
            if (jsc_N71490) then
                jresult = .false.
                return
            end if
            jsc_N71646 = .false.
            if (.not. jsc_N71646) then
                jtemp15 = this%f_itemInterface%jm_getDescription_0()
                jsc_N71646 = (len(jtemp15) < 1)
            end if
            jsc_N71642 = jsc_N71646
            if (.not. jsc_N71642) then
                jtemp16 = this%f_itemInterface%jm_getDescription_0()
                jsc_N71642 = (len(jtemp16) > AbSqlData_jstatic_MAXBLOB())
            end if
            if (jsc_N71642) then
                jresult = .false.
                return
            end if
            jsc_N71802 = .false.
            if (.not. jsc_N71802) then
                jtemp17 = this%f_itemInterface%jm_getKeywords_0()
                jsc_N71802 = (len(jtemp17) < 1)
            end if
            jsc_N71798 = jsc_N71802
            if (.not. jsc_N71798) then
                jtemp18 = this%f_itemInterface%jm_getKeywords_0()
                jsc_N71798 = (len(jtemp18) > AbSqlData_jstatic_MAXSTRING())
            end if
            if (jsc_N71798) then
                jresult = .false.
                return
            end if
            jsc_N71954 = .false.
            if (.not. jsc_N71954) then
                jtemp19 = this%f_itemInterface%jm_getCategory_0()
                jsc_N71954 = (len(jtemp19) < 1)
            end if
            jsc_N71950 = jsc_N71954
            if (.not. jsc_N71950) then
                jtemp20 = this%f_itemInterface%jm_getCategory_0()
                jsc_N71950 = (len(jtemp20) > AbSqlData_jstatic_MAXSTRING())
            end if
            if (jsc_N71950) then
                jresult = .false.
                return
            end if
            jsc_N72106 = .false.
            if (.not. jsc_N72106) then
                jtemp21 = this%f_itemInterface%jm_getType_0()
                jsc_N72106 = (len(jtemp21) < 1)
            end if
            jsc_N72102 = jsc_N72106
            if (.not. jsc_N72102) then
                jtemp22 = this%f_itemInterface%jm_getType_0()
                jsc_N72102 = (len(jtemp22) > AbSqlData_jstatic_MAXSTRING())
            end if
            if (jsc_N72102) then
                jresult = .false.
                return
            end if
            jsc_N72254 = (.not. associated(this%f_itemInterface%jm_getPrice_0()))
            if (.not. jsc_N72254) then
                jtemp23 => this%f_itemInterface%jm_getPrice_0()
                jsc_N72254 = (.not. jtemp23%jm_isValid_0())
            end if
            if (jsc_N72254) then
                jresult = .false.
                return
            end if
            jsc_N72357 = .false.
            if (.not. jsc_N72357) then
                jtemp24 = this%f_itemInterface%jm_getCustoms_0()
                jsc_N72357 = (len(jtemp24) < 1)
            end if
            jsc_N72353 = jsc_N72357
            if (.not. jsc_N72353) then
                jtemp25 = this%f_itemInterface%jm_getCustoms_0()
                jsc_N72353 = (len(jtemp25) > AbSqlData_jstatic_MAXNUM())
            end if
            if (jsc_N72353) then
                jresult = .false.
                return
            end if
            jsc_N72513 = .false.
            if (.not. jsc_N72513) then
                jtemp26 = this%f_itemInterface%jm_getDownloads_0()
                jsc_N72513 = (len(jtemp26) < 1)
            end if
            jsc_N72509 = jsc_N72513
            if (.not. jsc_N72509) then
                jtemp27 = this%f_itemInterface%jm_getDownloads_0()
                jsc_N72509 = (len(jtemp27) > AbSqlData_jstatic_MAXNUM())
            end if
            if (jsc_N72509) then
                jresult = .false.
                return
            end if
            jsc_N72665 = .false.
            if (.not. jsc_N72665) then
                jtemp28 = this%f_itemInterface%jm_getGroups_0()
                jsc_N72665 = (len(jtemp28) < 1)
            end if
            jsc_N72661 = jsc_N72665
            if (.not. jsc_N72661) then
                jtemp29 = this%f_itemInterface%jm_getGroups_0()
                jsc_N72661 = (len(jtemp29) > AbSqlData_jstatic_MAXNUM())
            end if
            if (jsc_N72661) then
                jresult = .false.
                return
            end if
            jsc_N72817 = .false.
            if (.not. jsc_N72817) then
                jtemp30 = this%f_itemInterface%jm_getOptions_0()
                jsc_N72817 = (len(jtemp30) < 1)
            end if
            jsc_N72813 = jsc_N72817
            if (.not. jsc_N72813) then
                jtemp31 = this%f_itemInterface%jm_getOptions_0()
                jsc_N72813 = (len(jtemp31) > AbSqlData_jstatic_MAXNUM())
            end if
            if (jsc_N72813) then
                jresult = .false.
                return
            end if
            jsc_N72969 = .false.
            if (.not. jsc_N72969) then
                jtemp32 = this%f_itemInterface%jm_getPermissions_0()
                jsc_N72969 = (len(jtemp32) < 1)
            end if
            jsc_N72965 = jsc_N72969
            if (.not. jsc_N72965) then
                jtemp33 = this%f_itemInterface%jm_getPermissions_0()
                jsc_N72965 = (len(jtemp33) > AbSqlData_jstatic_MAXNUM())
            end if
            if (jsc_N72965) then
                jresult = .false.
                return
            end if
            jsc_N73121 = .false.
            if (.not. jsc_N73121) then
                jtemp34 = this%f_itemInterface%jm_getSpecials_0()
                jsc_N73121 = (len(jtemp34) < 1)
            end if
            jsc_N73117 = jsc_N73121
            if (.not. jsc_N73117) then
                jtemp35 = this%f_itemInterface%jm_getSpecials_0()
                jsc_N73117 = (len(jtemp35) > AbSqlData_jstatic_MAXNUM())
            end if
            if (jsc_N73117) then
                jresult = .false.
                return
            end if
            jresult = .true.
            return
  end function

  recursive function BasicItemValidation_jm_validationInfo_0(this) result(jresult)
    class(BasicItemValidation), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(StringValidationUtil), pointer :: j_stringValidationUtil
    character(len=:), allocatable :: jtemp37
    character(len=:), allocatable :: jtemp38
    character(len=:), allocatable :: jtemp39
    character(len=:), allocatable :: jtemp40
    character(len=:), allocatable :: jtemp41
    character(len=:), allocatable :: jtemp42
    character(len=:), allocatable :: jtemp43
    character(len=:), allocatable :: jtemp44
    character(len=:), allocatable :: jtemp45
    character(len=:), allocatable :: jtemp46
    character(len=:), allocatable :: jtemp47
    character(len=:), allocatable :: jtemp48
    character(len=:), allocatable :: jtemp49
    character(len=:), allocatable :: jtemp50
    character(len=:), allocatable :: jtemp51
    character(len=:), allocatable :: jtemp52
    character(len=:), allocatable :: jtemp53
    character(len=:), allocatable :: jtemp54
    character(len=:), allocatable :: jtemp55
    character(len=:), allocatable :: jtemp56
    character(len=:), allocatable :: jtemp57
    character(len=:), allocatable :: jtemp58
    class(Money), pointer :: jtemp59
    character(len=:), allocatable :: jtemp60
    character(len=:), allocatable :: jtemp61
    character(len=:), allocatable :: jtemp62
    character(len=:), allocatable :: jtemp63
    character(len=:), allocatable :: jtemp64
    character(len=:), allocatable :: jtemp65
    character(len=:), allocatable :: jtemp66
    character(len=:), allocatable :: jtemp67
    character(len=:), allocatable :: jtemp68
    character(len=:), allocatable :: jtemp69
    character(len=:), allocatable :: jtemp70
    character(len=:), allocatable :: jtemp71
    class(LogConfigTypeFactory), pointer :: jtemp72
    logical :: jsc_N73542
    logical :: jsc_N73546
    logical :: jsc_N73774
    logical :: jsc_N73887
    logical :: jsc_N73891
    logical :: jsc_N74076
    logical :: jsc_N74189
    logical :: jsc_N74193
    logical :: jsc_N74378
    logical :: jsc_N74491
    logical :: jsc_N74495
    logical :: jsc_N74670
    logical :: jsc_N74783
    logical :: jsc_N74787
    logical :: jsc_N74972
    logical :: jsc_N74976
    logical :: jsc_N75161
    logical :: jsc_N75165
    logical :: jsc_N75350
    logical :: jsc_N75354
    logical :: jsc_N75543
    logical :: jsc_N75547
    logical :: jsc_N75732
    logical :: jsc_N75736
    logical :: jsc_N75925
    logical :: jsc_N75929
    logical :: jsc_N76114
    logical :: jsc_N76245
    logical :: jsc_N76249
    logical :: jsc_N76438
    logical :: jsc_N76442
    logical :: jsc_N76627
    logical :: jsc_N76631
    logical :: jsc_N76816
    logical :: jsc_N76820
    logical :: jsc_N77005
    logical :: jsc_N77009
    logical :: jsc_N77194
    logical :: jsc_N77198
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
            jsc_N73546 = .false.
            if (.not. jsc_N73546) then
                jtemp37 = this%f_itemInterface%jm_getId_0()
                jsc_N73546 = (len(jtemp37) < 1)
            end if
            jsc_N73542 = jsc_N73546
            if (.not. jsc_N73542) then
                jtemp38 = this%f_itemInterface%jm_getId_0()
                jsc_N73542 = (len(jtemp38) > AbSqlData_jstatic_MAXNUM())
            end if
            if (jsc_N73542) then
                jdiscardRef => j_stringBuffer%jm_append_1((('Id is invalid. Must be number < ' // JR_intString(AbSqlData_jstatic_MAXNUM())) // ' and > 0 digits.<br />'))
            end if
            j_stringValidationUtil => StringValidationUtil_jm_getInstance_0()
            jsc_N73774 = .true.
            if (jsc_N73774) then
                jsc_N73774 = (.not. j_stringValidationUtil%jm_isNumber_1(this%f_itemInterface%jm_getId_0()))
            end if
            if (jsc_N73774) then
                jdiscardRef => j_stringBuffer%jm_append_1('Id is invalid. Must be > 0.<br />')
            end if
            jsc_N73891 = .false.
            if (.not. jsc_N73891) then
                jtemp39 = this%f_itemInterface%jm_getNumber_0()
                jsc_N73891 = (len(jtemp39) < 1)
            end if
            jsc_N73887 = jsc_N73891
            if (.not. jsc_N73887) then
                jtemp40 = this%f_itemInterface%jm_getNumber_0()
                jsc_N73887 = (len(jtemp40) > AbSqlData_jstatic_MAXNUM())
            end if
            if (jsc_N73887) then
                jdiscardRef => j_stringBuffer%jm_append_1((('Number of items is invalid. Must be number < ' // JR_intString(AbSqlData_jstatic_MAXNUM())) // ' and > 0 digits.<br />'))
            end if
            jsc_N74076 = .true.
            if (jsc_N74076) then
                jsc_N74076 = (.not. j_stringValidationUtil%jm_isNumber_1(this%f_itemInterface%jm_getNumber_0()))
            end if
            if (jsc_N74076) then
                jdiscardRef => j_stringBuffer%jm_append_1('Number of items value is not a valid number.<br />')
            end if
            jsc_N74193 = .false.
            if (.not. jsc_N74193) then
                jtemp41 = this%f_itemInterface%jm_getInBaskets_0()
                jsc_N74193 = (len(jtemp41) < 1)
            end if
            jsc_N74189 = jsc_N74193
            if (.not. jsc_N74189) then
                jtemp42 = this%f_itemInterface%jm_getInBaskets_0()
                jsc_N74189 = (len(jtemp42) > AbSqlData_jstatic_MAXNUM())
            end if
            if (jsc_N74189) then
                jdiscardRef => j_stringBuffer%jm_append_1((('Number in baskets is invalid. Must be < ' // JR_intString(AbSqlData_jstatic_MAXNUM())) // ' and > 0 digits.<br />'))
            end if
            jsc_N74378 = .true.
            if (jsc_N74378) then
                jsc_N74378 = (.not. j_stringValidationUtil%jm_isNumber_1(this%f_itemInterface%jm_getInBaskets_0()))
            end if
            if (jsc_N74378) then
                jdiscardRef => j_stringBuffer%jm_append_1('In Baskets value is not a valid number.<br />')
            end if
            jsc_N74495 = .false.
            if (.not. jsc_N74495) then
                jtemp43 = this%f_itemInterface%jm_getWeight_0()
                jsc_N74495 = (len(jtemp43) < 1)
            end if
            jsc_N74491 = jsc_N74495
            if (.not. jsc_N74491) then
                jtemp44 = this%f_itemInterface%jm_getWeight_0()
                jsc_N74491 = (len(jtemp44) > this%f_MAXWEIGHT)
            end if
            if (jsc_N74491) then
                jdiscardRef => j_stringBuffer%jm_append_1((('Weight value is invalid. Must be < ' // JR_intString(this%f_MAXWEIGHT)) // ' and > 0 digits.<br />'))
            end if
            jsc_N74670 = .true.
            if (jsc_N74670) then
                jsc_N74670 = (.not. j_stringValidationUtil%jm_isNumber_1(this%f_itemInterface%jm_getWeight_0()))
            end if
            if (jsc_N74670) then
                jdiscardRef => j_stringBuffer%jm_append_1('Weight value is not a valid number.<br />')
            end if
            jsc_N74787 = .false.
            if (.not. jsc_N74787) then
                jtemp45 = this%f_itemInterface%jm_getEnabled_0()
                jsc_N74787 = (len(jtemp45) < 1)
            end if
            jsc_N74783 = jsc_N74787
            if (.not. jsc_N74783) then
                jtemp46 = this%f_itemInterface%jm_getEnabled_0()
                jsc_N74783 = (len(jtemp46) > AbSqlData_jstatic_MAXSTRING())
            end if
            if (jsc_N74783) then
                jdiscardRef => j_stringBuffer%jm_append_1((('For Sale value is invalid. Must be < ' // JR_intString(AbSqlData_jstatic_MAXSTRING())) // ' and > 0 characters long.<br />'))
            end if
            jsc_N74976 = .false.
            if (.not. jsc_N74976) then
                jtemp47 = this%f_itemInterface%jm_getNewOrUsed_0()
                jsc_N74976 = (len(jtemp47) < 1)
            end if
            jsc_N74972 = jsc_N74976
            if (.not. jsc_N74972) then
                jtemp48 = this%f_itemInterface%jm_getNewOrUsed_0()
                jsc_N74972 = (len(jtemp48) > AbSqlData_jstatic_MAXSTRING())
            end if
            if (jsc_N74972) then
                jdiscardRef => j_stringBuffer%jm_append_1((('New Or Used value is invalid. Must be < ' // JR_intString(AbSqlData_jstatic_MAXSTRING())) // ' and > 0 characters long.<br />'))
            end if
            jsc_N75165 = .false.
            if (.not. jsc_N75165) then
                jtemp49 = this%f_itemInterface%jm_getSummary_0()
                jsc_N75165 = (len(jtemp49) < 1)
            end if
            jsc_N75161 = jsc_N75165
            if (.not. jsc_N75161) then
                jtemp50 = this%f_itemInterface%jm_getSummary_0()
                jsc_N75161 = (len(jtemp50) > AbSqlData_jstatic_MAXSTRING())
            end if
            if (jsc_N75161) then
                jdiscardRef => j_stringBuffer%jm_append_1((('Summary value is invalid. Must be < ' // JR_intString(AbSqlData_jstatic_MAXSTRING())) // ' and > 0 characters long.<br />'))
            end if
            jsc_N75354 = .false.
            if (.not. jsc_N75354) then
                jtemp51 = this%f_itemInterface%jm_getDescription_0()
                jsc_N75354 = (len(jtemp51) < 1)
            end if
            jsc_N75350 = jsc_N75354
            if (.not. jsc_N75350) then
                jtemp52 = this%f_itemInterface%jm_getDescription_0()
                jsc_N75350 = (len(jtemp52) > AbSqlData_jstatic_MAXBLOB())
            end if
            if (jsc_N75350) then
                jdiscardRef => j_stringBuffer%jm_append_1((('Description value is invalid. Must be < ' // JR_intString(AbSqlData_jstatic_MAXBLOB())) // ' and > 0 characters long.<br />'))
            end if
            jsc_N75547 = .false.
            if (.not. jsc_N75547) then
                jtemp53 = this%f_itemInterface%jm_getKeywords_0()
                jsc_N75547 = (len(jtemp53) < 1)
            end if
            jsc_N75543 = jsc_N75547
            if (.not. jsc_N75543) then
                jtemp54 = this%f_itemInterface%jm_getKeywords_0()
                jsc_N75543 = (len(jtemp54) > AbSqlData_jstatic_MAXSTRING())
            end if
            if (jsc_N75543) then
                jdiscardRef => j_stringBuffer%jm_append_1((('Keywords value is invalid. Must be < ' // JR_intString(AbSqlData_jstatic_MAXSTRING())) // ' and > 0 characters long.<br />'))
            end if
            jsc_N75736 = .false.
            if (.not. jsc_N75736) then
                jtemp55 = this%f_itemInterface%jm_getCategory_0()
                jsc_N75736 = (len(jtemp55) < 1)
            end if
            jsc_N75732 = jsc_N75736
            if (.not. jsc_N75732) then
                jtemp56 = this%f_itemInterface%jm_getCategory_0()
                jsc_N75732 = (len(jtemp56) > AbSqlData_jstatic_MAXSTRING())
            end if
            if (jsc_N75732) then
                jdiscardRef => j_stringBuffer%jm_append_1((('Category value is invalid. Must be < ' // JR_intString(AbSqlData_jstatic_MAXSTRING())) // ' and > 0 characters long.<br />'))
            end if
            jsc_N75929 = .false.
            if (.not. jsc_N75929) then
                jtemp57 = this%f_itemInterface%jm_getType_0()
                jsc_N75929 = (len(jtemp57) < 1)
            end if
            jsc_N75925 = jsc_N75929
            if (.not. jsc_N75925) then
                jtemp58 = this%f_itemInterface%jm_getType_0()
                jsc_N75925 = (len(jtemp58) > AbSqlData_jstatic_MAXSTRING())
            end if
            if (jsc_N75925) then
                jdiscardRef => j_stringBuffer%jm_append_1((('Type value is invalid. Must be < ' // JR_intString(AbSqlData_jstatic_MAXSTRING())) // ' and > 0 characters long.<br />'))
            end if
            jsc_N76114 = (.not. associated(this%f_itemInterface%jm_getPrice_0()))
            if (.not. jsc_N76114) then
                jtemp59 => this%f_itemInterface%jm_getPrice_0()
                jsc_N76114 = (.not. jtemp59%jm_isValid_0())
            end if
            if (jsc_N76114) then
                jdiscardRef => j_stringBuffer%jm_append_1((('Price value is invalid. Must be < ' // JR_intString(this%f_MAXPRICE)) // ' and > 0 in length.<br />'))
            end if
            jsc_N76249 = .false.
            if (.not. jsc_N76249) then
                jtemp60 = this%f_itemInterface%jm_getCustoms_0()
                jsc_N76249 = (len(jtemp60) < 1)
            end if
            jsc_N76245 = jsc_N76249
            if (.not. jsc_N76245) then
                jtemp61 = this%f_itemInterface%jm_getCustoms_0()
                jsc_N76245 = (len(jtemp61) > AbSqlData_jstatic_MAXNUM())
            end if
            if (jsc_N76245) then
                jdiscardRef => j_stringBuffer%jm_append_1((('Custom items value is invalid. Must be number < ' // JR_intString(AbSqlData_jstatic_MAXNUM())) // ' and > 0 digits.<br />'))
            end if
            jsc_N76442 = .false.
            if (.not. jsc_N76442) then
                jtemp62 = this%f_itemInterface%jm_getDownloads_0()
                jsc_N76442 = (len(jtemp62) < 1)
            end if
            jsc_N76438 = jsc_N76442
            if (.not. jsc_N76438) then
                jtemp63 = this%f_itemInterface%jm_getDownloads_0()
                jsc_N76438 = (len(jtemp63) > AbSqlData_jstatic_MAXNUM())
            end if
            if (jsc_N76438) then
                jdiscardRef => j_stringBuffer%jm_append_1((('Downloadable item value is invalid. Must be number < ' // JR_intString(AbSqlData_jstatic_MAXNUM())) // ' and > 0 digits.<br />'))
            end if
            jsc_N76631 = .false.
            if (.not. jsc_N76631) then
                jtemp64 = this%f_itemInterface%jm_getGroups_0()
                jsc_N76631 = (len(jtemp64) < 1)
            end if
            jsc_N76627 = jsc_N76631
            if (.not. jsc_N76627) then
                jtemp65 = this%f_itemInterface%jm_getGroups_0()
                jsc_N76627 = (len(jtemp65) > AbSqlData_jstatic_MAXNUM())
            end if
            if (jsc_N76627) then
                jdiscardRef => j_stringBuffer%jm_append_1((('Group item value is invalid. Must be number < ' // JR_intString(AbSqlData_jstatic_MAXNUM())) // ' and > 0 digits.<br />'))
            end if
            jsc_N76820 = .false.
            if (.not. jsc_N76820) then
                jtemp66 = this%f_itemInterface%jm_getOptions_0()
                jsc_N76820 = (len(jtemp66) < 1)
            end if
            jsc_N76816 = jsc_N76820
            if (.not. jsc_N76816) then
                jtemp67 = this%f_itemInterface%jm_getOptions_0()
                jsc_N76816 = (len(jtemp67) > AbSqlData_jstatic_MAXNUM())
            end if
            if (jsc_N76816) then
                jdiscardRef => j_stringBuffer%jm_append_1((('Option item value is invalid. Must be number < ' // JR_intString(AbSqlData_jstatic_MAXNUM())) // ' and > 0 digits.<br />'))
            end if
            jsc_N77009 = .false.
            if (.not. jsc_N77009) then
                jtemp68 = this%f_itemInterface%jm_getPermissions_0()
                jsc_N77009 = (len(jtemp68) < 1)
            end if
            jsc_N77005 = jsc_N77009
            if (.not. jsc_N77005) then
                jtemp69 = this%f_itemInterface%jm_getPermissions_0()
                jsc_N77005 = (len(jtemp69) > AbSqlData_jstatic_MAXNUM())
            end if
            if (jsc_N77005) then
                jdiscardRef => j_stringBuffer%jm_append_1((('Permission item value is invalid. Must be number < ' // JR_intString(AbSqlData_jstatic_MAXNUM())) // ' and > 0 digits.<br />'))
            end if
            jsc_N77198 = .false.
            if (.not. jsc_N77198) then
                jtemp70 = this%f_itemInterface%jm_getSpecials_0()
                jsc_N77198 = (len(jtemp70) < 1)
            end if
            jsc_N77194 = jsc_N77198
            if (.not. jsc_N77194) then
                jtemp71 = this%f_itemInterface%jm_getSpecials_0()
                jsc_N77194 = (len(jtemp71) > AbSqlData_jstatic_MAXNUM())
            end if
            if (jsc_N77194) then
                jdiscardRef => j_stringBuffer%jm_append_1((('Special item value is invalid. Must be number < ' // JR_intString(AbSqlData_jstatic_MAXNUM())) // ' and > 0 digits.<br />'))
            end if
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function BasicItemValidation_jm_toValidationInfoDoc_0(this) result(jresult)
    class(BasicItemValidation), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function BasicItemValidation_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(BasicItemValidation), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function
end module BasicItemValidation_m

