from django.shortcuts import render,redirect
from .models import*
from django.db.models import Q
from django.contrib import messages
from django.contrib.auth import authenticate
from datetime import date,datetime,timedelta
from django.contrib.auth import logout
from django.utils.timezone import now
from django.http import JsonResponse
from django.shortcuts import get_object_or_404
from django.contrib.auth.decorators import login_required

from django.core.mail import send_mail
from django.conf import settings
from django.shortcuts import render, redirect
from django.http import HttpResponse
import logging
# Create your views here.

def index(request):
    return render(request,'index.html')

def log(request):
    return render(request,'login.html')  

def about(request):
    return render(request,'about.html')  

# def uabout(request):
#     return render(request,'user/about.html')   

def contact(request):
    return render(request,'contact.html')          

def register(request):
    return render(request,'register.html')  

def police_register(request):
    return render(request,'master/police_register.html') 

def admin_index(request):
    return render(request,'master/index.html') 



def login_action(request):
    if request.method == 'POST':
        u = request.POST.get("username")
        p = request.POST.get("password")
        
        obj = authenticate(username=u, password=p)
        
        if obj is not None:
            if obj.is_superuser:
                request.session['aname'] = u
                request.session['slogid'] = obj.id
                return redirect('admin_home') 
            else:
                messages.add_message(request, messages.INFO, 'Invalid User.')
                return redirect('log')  # Redirect to login page

        else:
            try:
                obj1 = Login.objects.get(username=u, password=p)

                if obj1.Usertype == "User":
                    request.session['uname'] = u
                    request.session['slogid'] = obj1.login_id
                    return redirect('user_home') 

                elif obj1.Usertype == "Police":
                    request.session['pname'] = u
                    request.session['slogid'] = obj1.login_id
                    return redirect('police_home') 

                else:
                    messages.add_message(request, messages.INFO, 'Invalid User.')
                    return redirect('log') 
            except Login.DoesNotExist:
                messages.add_message(request, messages.INFO, 'Invalid User.')
                return redirect('log') 

    return render(request, 'login.html')




def user_action(request):
   
    username=request.POST.get("username")
    data = {
       'username_exists': Login.objects.filter(username=username).exists(),
        'error':"Username Already Exist"
    }
    if(data["username_exists"]==False):
        tbl1=Login()
        username=request.POST.get("username")
        tbl1.username=request.POST.get("username")
        password=request.POST.get("password")
        tbl1.password=password
        tbl1.Usertype="User"
        tbl1.status="Approved"
        tbl1.save()
        obj=Login.objects.get(username=username,password=password)

        u=UserRegister()

        u.login_id = obj.login_id
        u.Name=request.POST.get("name")
        u.phone_number =request.POST.get("phone")
        u.Email=request.POST.get("email")
        u.Address=request.POST.get("address")
        u.save()
        messages.add_message(request, messages.INFO, 'Registered successfully.')
        return redirect('register')
    else:
        messages.add_message(request, messages.INFO, 'User name is already Exist. Sorry Registration Failed.')
        return redirect('register')
    




def police_action(request):
    if request.method == 'POST':
        username = request.POST.get("username")
        data = {
            'username_exists': Login.objects.filter(username=username).exists(),
            'error': "Username Already Exists"
        }
        
        if not data["username_exists"]:
            password = request.POST.get("password")
            
            tbl1 = Login()
            tbl1.username = username
            tbl1.password = password 
            tbl1.Usertype = "Police"
            tbl1.save()
            
            obj = Login.objects.get(username=username)
            
            w = PoliceRegister()
            w.login = obj
            w.Name = request.POST.get("name")
            w.phone_number = request.POST.get("phone")
            w.Email = request.POST.get("email")
            w.Address = request.POST.get("address")
            w.save()
            
            messages.add_message(request, messages.INFO, 'Police registered successfully.')
            return redirect('police_action')
        else:
            messages.add_message(request, messages.INFO, 'Username already exists. Sorry, registration failed.')
            return redirect('police_action')
    return render(request, 'master/police_register.html')

def logout_view(request):
    logout(request)  
    request.session.delete()
    return redirect('log') 


def admin_home(request):
    if 'aname' in request.session:
     return render(request,'master/index.html')
    else:
      return redirect('log')
    
def police_home(request):
    if 'pname' in request.session:
     data=PoliceRegister.objects.get(login_id= request.session['slogid'])
     request.session['police_id']=data.police_id
     return render(request,'police/index.html')
    else:
      return redirect('log')
    
     
def user_home(request):
    if 'uname' in request.session:
     data=UserRegister.objects.get(login_id= request.session['slogid'])
     request.session['user_id']=data.user_id
     return render(request,'user/index.html')
    else:
      return redirect('log')

def vehicle_details(request):
    if request.method == "POST":
        plate_number = request.POST['plate_number']
        model = request.POST['model']
        assigned_officer = request.POST['assigned_officer']

       
        if Vehicle.objects.filter(plate_number=plate_number).exists():
            messages.add_message(request, messages.ERROR, 'Vehicle with this plate number already exists.')
            return redirect('vehicle_details')

        obj = Vehicle()
        obj.plate_number = plate_number
        obj.model = model
        
        
        if assigned_officer:
            try:
                obj.assigned_officer = PoliceRegister.objects.get(police_id=assigned_officer)
            except PoliceRegister.DoesNotExist:
                messages.add_message(request, messages.ERROR, 'Invalid officer selected.')
                return redirect('vehicle_details')

        

       
        obj.save()
        messages.add_message(request, messages.INFO, 'Vehicle added successfully.')
        return redirect('vehicle_details') 

    vehicles = Vehicle.objects.all()
    officers = PoliceRegister.objects.all()
    return render(request, 'master/add_vehicle.html', {'officers': officers ,'vehicles': vehicles})      


def vehicle_delete(request):
    obj = Vehicle.objects.get(vehicle_id=request.GET.get('vehicle_id'))
    obj.delete()
    return redirect('vehicle_details')

def vehicle_list(request):
    
    if 'pname' not in request.session:
        return redirect('police_login') 
    
    officer = PoliceRegister.objects.get(login_id=request.session['slogid'])

   
    vehicles = Vehicle.objects.filter(assigned_officer=officer)

   
    return render(request, 'police/vehicle_list.html', {'vehicles': vehicles})


def message(request):
    if 'uname' not in request.session:
        return redirect('user_login') 

    try:
       
        user = UserRegister.objects.get(login_id=request.session['slogid'])
    except UserRegister.DoesNotExist:
        messages.error(request, "User not found.")
        return redirect('user_login')  

    if request.method == 'POST':
        message_text = request.POST.get("message")
        police_id = request.POST.get("assigned_officer")

        if message_text:
            if police_id:
                try:
                    assigned_officer = PoliceRegister.objects.get(police_id=police_id)
                except PoliceRegister.DoesNotExist:
                    messages.error(request, 'Assigned officer not found.')
                    return redirect('message')

                
                Chat.objects.create(
                    message=message_text,
                    date=now(),
                    user=user,
                    assigned_officer=assigned_officer
                )
                messages.success(request, 'Message submitted successfully!')
            else:
                messages.error(request, 'Please select an officer.')
        else:
            messages.error(request, 'Message cannot be empty!')

        return redirect('message')  
   
    data = Chat.objects.filter(user=user).order_by('-date')

   
    officers = PoliceRegister.objects.all()

   
    return render(request, 'user/chat.html', {'data': data, 'officers': officers})




def reply_message(request):
    if 'pname' in request.session:
        try:
            police = PoliceRegister.objects.get(login_id=request.session['slogid'])
        except PoliceRegister.DoesNotExist:
            messages.error(request, "Officer not found.")
            return redirect('user_home')

        if request.method == "POST":
            chat_id = request.POST.get('chat_id')
            reply_text = request.POST.get('reply')

            if chat_id and reply_text:
                try:
                    chat = Chat.objects.get(chat_id=chat_id, assigned_officer=police)  # Ensure officer is assigned
                    chat.reply = reply_text
                    chat.save()
                    messages.success(request, 'Reply submitted successfully.')
                except Chat.DoesNotExist:
                    messages.error(request, 'Chat not found or you are not assigned to this chat.')
            else:
                messages.error(request, 'Invalid chat ID or reply message.')

            return redirect('reply_message')

        else:  # Handles GET request to show assigned chats
            data = Chat.objects.filter(assigned_officer=police).order_by('-date')
            return render(request, 'police/chat_replay.html', {'data': data})

    else:
        return redirect('user_home')

def e_request(request):
    data=UserRegister.objects.get(login_id= request.session['slogid'])
    if request.method == "POST":
        description = request.POST.get("description")
        latitude = request.POST.get("latitude")
        longitude = request.POST.get("longitude")

        
        EmergencyRequest.objects.create(
            user=data,
            description=description,
            latitude=latitude,
            longitude=longitude,
            created_at=now()
        )

        messages.success(request, "Emergency request submitted successfully.")
        return redirect('/e_request/')  

    return render(request, 'user/E_request.html')




def emergency_requests(request):
    emergency_data = EmergencyRequest.objects.all().order_by('created_at')
    return render(request, 'police/view_request.html', {'emergency_data': emergency_data})


def safetypoint(request):
    safe_places = SafetyPoint.objects.filter(is_dangerous=False)
    dangerous_places = SafetyPoint.objects.filter(is_dangerous=True)

    if request.method == 'POST':
        location = request.POST.get('location')
        description = request.POST.get('description', '')
        is_dangerous = 'is_dangerous' in request.POST  # Checkbox handling

        SafetyPoint.objects.create(
             location= location,
             description=description, is_dangerous=is_dangerous
        )
        return redirect('safetypoint')

    return render(request, 'police/safetypoint.html', {
        'safe_places': safe_places,
        'dangerous_places': dangerous_places
    })

def safetypoint_view(request):
    safe_places = SafetyPoint.objects.filter(is_dangerous=False)
    dangerous_places = SafetyPoint.objects.filter(is_dangerous=True)

    return render(request, 'user/safetypoint_view.html', {
        'safe_places': safe_places,
        'dangerous_places': dangerous_places
    })



def add_emergency_contact(request):
    if request.method == "POST":
        emergency_number = request.POST.get('emergency_number')
        description = request.POST.get('description', '')  

        if emergency_number:
            
            EmergencyContact.objects.create(emergency_number=emergency_number, description=description)
            return redirect('add_emergency_contact')  
    
    return render(request, 'police/police_alerts.html')




def emergency_click(request):
   
    if 'slogid' not in request.session:
        messages.error(request, "Session expired or invalid login. Please log in again.")
        return redirect('login') 

    user = UserRegister.objects.get(login_id=request.session['slogid'])

    if request.method == 'POST':
        obj = Emergencyclick()
        obj.user = user  

      
        emergency_id = request.POST.get('contact') 
        try:
            obj.contact = EmergencyContact.objects.get(emergency_id=emergency_id)
            obj.save()  
            messages.success(request, "🚨 Emergency alert sent successfully!")
        except EmergencyContact.DoesNotExist:
            messages.error(request, "Invalid emergency contact selected.")

        return redirect('emergency_click') 

   
    users = UserRegister.objects.all()
    contacts = EmergencyContact.objects.all()

    return render(request, 'user/e_number.html', {'users': users, 'contacts': contacts})




def emergency_click_list(request):
    emergency_clicks = Emergencyclick.objects.all()  

    if request.method == "POST":
        click_id = request.POST.get("click_id") 
        reply_text = request.POST.get("reply")  

        try:
            emergency_click = Emergencyclick.objects.get(click_id=click_id)
            emergency_click.reply = reply_text 
            emergency_click.save()
            messages.success(request, "Reply added successfully!")
        except Emergencyclick.DoesNotExist:
            messages.error(request, "Emergency click not found.")

        return redirect("emergency_click_list") 

    return render(request, "police/alert_list.html", {"emergency_clicks": emergency_clicks})



# def user_complaint(request):
#     if 'uname' not in request.session:
#         return redirect('user_home') 
#     try:
#         user = UserRegister.objects.get(login_id=request.session['slogid'])
#     except UserRegister.DoesNotExist:
#         messages.error(request, "User not found.")
#         return redirect('user_home')

#     if request.method == 'POST':
#         complaint_text = request.POST.get("complaint")
#         if complaint_text:
#             Complaint.objects.create(
#                 complaint=complaint_text,
#                 date=now(),
#                 user=user
#             )
#             messages.success(request, 'complaint submitted successfully!')
#             return redirect('user_complaint') 
#         else:
#             messages.error(request, 'Complaint cannot be empty!')

#     data = Complaint.objects.filter(user=user).order_by('-date') 
#     return render(request, 'user/complaint.html', {'data': data})    



def user_complaint(request):
    if 'uname' not in request.session or 'slogid' not in request.session:
        messages.error(request, "Session expired. Please login again.")
        return redirect('log')

    try:
        user = UserRegister.objects.get(login_id=request.session['slogid'])
    except UserRegister.DoesNotExist:
        messages.error(request, "User not found.")
        return redirect('user_home')

    if request.method == 'POST':
        complaint_text = request.POST.get('complaint')
        if complaint_text:
            Complaint.objects.create(
                user=user,  # assuming FK to UserRegister
                complaint=complaint_text
            )
            messages.success(request, "Complaint submitted successfully.")
            return redirect('user_complaint')

    # Get previous complaints
    complaints = Complaint.objects.filter(user=user).order_by('-date')  # adjust field names

    return render(request, 'user/complaint.html', {'data': complaints})



def reply_complaint(request):
    if 'pname' in request.session:
        if request.method == 'POST':
            complaint_id = request.POST.get('complaint_id')
            reply = request.POST.get('reply')
            
            Complaint.objects.filter(complaint_id=complaint_id).update(reply=reply)
            messages.success(request, 'Reply submitted successfully.')
            return redirect('reply_complaint') 
            
        else:
            data = Complaint.objects.all() 
            return render(request, 'police/complaint_reply.html', {'data': data})
    else:
        return redirect('user_home')    


def user_profile(request):
    if 'uname' not in request.session:
        return redirect('log')
    if request.method == 'POST':
        try:
            obj = UserRegister.objects.get(user_id=request.POST.get("user"))
            obj.Name = request.POST.get("Name")
            obj.Email = request.POST.get("Email")
            obj.phone_number = request.POST.get("phone_number")
            obj.Address = request.POST.get("Address")
            obj.save()
            messages.success(request, 'Updated successfully..')
            return redirect('user_profile')
        except UserRegister.DoesNotExist:
            messages.error(request, 'User not found')
            return redirect('user_profile')

    data = UserRegister.objects.get(user_id=request.session['user_id'])
    return render(request,'user/user_profile.html', {"data": data})        


def police_profile(request):
   
    if 'police_id' not in request.session:
        return redirect('log') 

   
    if request.method == 'POST':
        try:
           
            obj = PoliceRegister.objects.get(police_id=request.POST.get("police"))
            obj.Name = request.POST.get("Name")
            obj.Email = request.POST.get("Email")
            obj.phone_number = request.POST.get("phone_number")
            obj.Address = request.POST.get("Address")
            obj.save() 

            
            messages.success(request, 'Profile updated successfully.')
            return redirect('police_profile') 
        except PoliceRegister.DoesNotExist:
           
            messages.error(request, 'Police not found.')
            return redirect('police_profile')  

   
    data = PoliceRegister.objects.get(police_id=request.session['police_id'])
    return render(request, 'police/police_profile.html', {"data": data}) 


def police_list(request):
    data=PoliceRegister.objects.all()
    return render(request,'master/police_list.html',{'data':data})

def pdelete(request):
    obj = PoliceRegister.objects.get(police_id=request.GET.get('police_id'))
    obj.delete()
    return redirect('police_list')   


def contact_list(request):
    contacts = EmergencyContact.objects.all()
    return render(request, 'police/number_list.html', {'contacts': contacts})

def edit_contact(request, emergency_id):
    # Retrieve the contact based on emergency_id
    contact = EmergencyContact.objects.get(emergency_id=emergency_id)

    if request.method == 'POST':
        # Update contact information
        contact.emergency_number = request.POST.get('emergency_number')
        contact.description = request.POST.get('description')
        contact.save()

        # Optionally, send an alert message or redirect
        return redirect('contact_list')  # Redirect after saving changes (or you can show an alert message)

    return render(request, 'police/edit_number.html', {"contact": contact})


def delete_contact(request, emergency_id):
    try:
        contact = EmergencyContact.objects.get(emergency_id=emergency_id)
        contact.delete()
        messages.success(request, "Emergency contact deleted successfully.")
    except EmergencyContact.DoesNotExist:      
        messages.error(request, "Emergency contact not found.")
    return redirect('contact_list')   




logger = logging.getLogger(__name__)

def send_email(request):
    if request.method == 'POST':
        subject = request.POST.get('subject')
        message = request.POST.get('message')
        recipient = request.POST.get('recipient')

        if not subject or not message or not recipient:
            return HttpResponse("All fields are required.", status=400)

        try:
            send_mail(subject, message, settings.DEFAULT_FROM_EMAIL, [recipient])
            return redirect('send_email')  # You can create a confirmation page/view
        except Exception as e:
            logger.error(f"Email sending failed: {e}")
            return HttpResponse(f"Error sending email: {e}", status=500)

    return render(request, 'user/mail.html')