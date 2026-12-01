from django.contrib import messages
from django.shortcuts import redirect, render
from .forms import ContactForm
from .models import Profile, Education, Skill, Project, Experience


def index(request):
    if request.method == "POST":
        form = ContactForm(request.POST)
        if form.is_valid():
            form.save()
            messages.success(request, "Mensajen haruka ona. Obrigadu!")
            return redirect("/#contact")
        messages.error(request, "Favór verifika fali formuláriu.")
    else:
        form = ContactForm()

    context = {
        "profile": Profile.objects.first(),
        "educations": Education.objects.all(),
        "skills": Skill.objects.all(),
        "projects": Project.objects.all(),
        "experiences": Experience.objects.all(),
        "form": form,
    }
    return render(request, "home.html", context)
