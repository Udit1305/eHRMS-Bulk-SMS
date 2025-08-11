*** Settings ***
Library                 Selenium2Library

*** Variables ***
${URL}                                      https://hrms.mp.gov.in/
${Browser}                                  Chrome
${User_Name}                                Mapit_Root_Admin
${Password}                                 Mapit@123
${Dashboard_Name}                           css:.breadcrumb-elements
${Panel_Name}                               css:.col-lg-6
${Approver_Chkbox}                          (//span[normalize-space()='Approver'])
${Employee_Chkbox}                          (//span[normalize-space()='Employee'])
${OfficeAdmin_Chkbox}                       (//span[normalize-space()='Office Admin'])
${SelectOfficeAdminCredentials_Button}      xpath:(//*[@ng-class="{active: selectedTab == 2}" and @ng-click="ResetRootAdminForm(2)"])
${Select_Checkbox}                          xpath:(//*[@type="checkbox" and @ng-model="val"])
${SelectAll_Checkbox}                       xpath:(//*[@type="checkbox" and @ng-change="SelectAll(isCheck)"])
${Search_Button}                            xpath:(//*[@value="Search" and @class="btn btn-primary btn-sm"])
#${Department_Id}                            number:33
#${SubDepartment_Id}                         number:901
${Popup_Window}                             xpath:(//*[@role="dialog" and @class="swal2-popup swal2-modal swal2-show"])
${Success_Title}                            xpath:(//*[@class="swal2-title" and @id="swal2-title"])
${Success_Message}                          xpath:(//*[@class="swal2-content" and @style="display: block;"])
${Popup_OK_Button}                          xpath:(//*[@type = "button" and @class="swal2-confirm swal2-styled"])

#css:#HolidayModal > div > div > div.modal-header > button
#xpath:./html/body/div[1]/div[5]/div/div/div/main/div[3]/div/div/div[1]/button


*** Keywords ***
Open the browser with the eHRMS url
    open browser   ${URL}   ${Browser}
    Maximize Browser Window

Close the Browser Session
    close browser