from django.db import models

# Create your models here.
class Login(models.Model):
    login_id=models.AutoField(primary_key=True)
    username=models.CharField(max_length=50)
    password=models.TextField()
    Usertype=models.CharField(max_length=50)

#USER REGISTRATION
    
class UserRegister(models.Model):
    user_id=models.AutoField(primary_key=True)
    login=models.ForeignKey(Login,on_delete=models.CASCADE)
    Name=models.CharField(max_length=50)
    phone_number=models.BigIntegerField(null=True)
    Email=models.EmailField(max_length=50)
    Address=models.TextField()

#EMPLOYEE REGISTRATION
class PoliceRegister(models.Model):
    police_id=models.AutoField(primary_key=True)
    login=models.ForeignKey(Login,on_delete=models.CASCADE)
    Name=models.CharField(max_length=50)
    phone_number=models.BigIntegerField(null=True)
    Email=models.EmailField(max_length=50)
    Address=models.TextField()


class Vehicle(models.Model):
    vehicle_id=models.AutoField(primary_key=True)
    plate_number = models.CharField(max_length=20, unique=True)
    model = models.CharField(max_length=100)
    assigned_officer = models.ForeignKey(PoliceRegister, on_delete=models.SET_NULL, null=True, blank=True)
    


class EmergencyRequest(models.Model):
    er_id=models.AutoField(primary_key=True)
    user = models.ForeignKey(UserRegister, on_delete=models.CASCADE)
    description = models.TextField(null=True)
    created_at = models.DateTimeField(auto_now_add=True)
    longitude = models.TextField(null=True)
    latitude = models.TextField(null=True)
    

class Chat(models.Model): 
    chat_id = models.AutoField(primary_key=True)
    user = models.ForeignKey(UserRegister, on_delete=models.CASCADE,null=True)
    date = models.DateTimeField(auto_now_add=True)
    message = models.TextField(null=True)
    reply = models.TextField(null=True, blank=True)
    assigned_officer = models.ForeignKey(PoliceRegister, on_delete=models.SET_NULL, null=True, blank=True)

class SafetyPoint(models.Model):
    sp_id=models.AutoField(primary_key=True)
    location = models.CharField(max_length=255)
    is_dangerous = models.BooleanField(default=False)
    description = models.TextField(blank=True, null=True)

class EmergencyContact(models.Model):
    emergency_id=models.AutoField(primary_key=True)
    emergency_number = models.BigIntegerField()
    description = models.TextField(blank=True, null=True)

class Emergencyclick(models.Model):
    click_id=models.AutoField(primary_key=True)
    user= models.ForeignKey(UserRegister, on_delete=models.CASCADE)
    contact= models.ForeignKey(EmergencyContact, on_delete=models.CASCADE)
    reply=models.CharField(max_length=50,null=True)


class Complaint(models.Model):
    complaint_id = models.AutoField(primary_key=True)
    user = models.ForeignKey(UserRegister, on_delete=models.CASCADE)
    date = models.DateTimeField(auto_now_add=True)
    complaint = models.TextField(null=True)
    reply = models.TextField(null=True, blank=True)



from django import forms

class EmailForm(forms.Form):
    subject = forms.CharField(max_length=100, widget=forms.TextInput(attrs={'class': 'form-control', 'placeholder': 'Subject'}))
    message = forms.CharField(widget=forms.Textarea(attrs={'class': 'form-control', 'rows': 5, 'placeholder': 'Your message...'}))
    recipient = forms.EmailField(widget=forms.EmailInput(attrs={'class': 'form-control', 'placeholder': 'Recipient Email'}))
