from django.contrib import admin
from django.urls import path
from .import views
urlpatterns = [
  path('',views.index,name="index"),
  path('log/',views.log,name='log'),
  path("user_action/",views.user_action,name='user_action'),
  path("police_action/",views.police_action,name='police_action'),
  path("logout_view/",views.logout_view,name='logout_view'),
  path("login_action/",views.login_action,name='login_action'),
  path("police_home/",views.police_home,name='police_home'),
  path("user_home/",views.user_home,name='user_home'),
  path("admin_home/",views.admin_home,name='admin_home'),
  path("register/",views.register,name='register'),
  path("police_register/",views.police_register,name='police_register'),
  path("admin_index/",views.admin_index,name='admin_index'),
  path("about/",views.about,name='about'),
  path("vehicle_details/",views.vehicle_details,name='vehicle_details'),
  path("vehicle_delete/",views.vehicle_delete,name='vehicle_delete'),
   path("message/",views.message,name='message'),
   path("reply_message/",views.reply_message,name="reply_message"),
  path("e_request/",views.e_request,name="e_request"),
  path('safetypoint/',views.safetypoint, name='safetypoint'),
  path('safetypoint_view/', views.safetypoint_view, name='safetypoint_view'),
  path('add_emergency_contact/', views.add_emergency_contact, name='add_emergency_contact'),
  path('emergency_click/', views.emergency_click, name='emergency_click'),
  path('emergency_click_list/', views.emergency_click_list, name='emergency_click_list'),
  
  path('vehicle_list/',views.vehicle_list,name='vehicle_list'),
  path("user_complaint/", views.user_complaint, name="user_complaint"),
  path("reply_complaint/", views.reply_complaint, name="reply_complaint"),
  path("user_profile/", views.user_profile, name="user_profile"),
  path("police_profile/", views.police_profile, name="police_profile"),
  path("police_list/", views.police_list, name="police_list"),
  path("pdelete/", views.pdelete, name="pdelete"),
  path('emergency_requests/', views.emergency_requests, name='emergency_requests'),
  
  # path("uabout/",views.uabout,name="uabout"),
  path("contact/",views.contact,name="contact"),
  path("contact_list/",views.contact_list, name="contact_list"),
  path('contact/edit/<int:emergency_id>/', views.edit_contact, name='edit_contact'),
  path('delete_contact/<int:emergency_id>/', views.delete_contact, name='delete_contact'),
  path('send_email/', views.send_email, name='send_email'),
]

  


