import { Component, OnInit } from '@angular/core';
import { NgForm, FormBuilder, FormGroup, Validators } from '@angular/forms';
import { MyErrorStateMatcher } from '../../shared/MyErrorStateMatcher.state';

@Component({
  selector: 'app-register',
  templateUrl: './register.component.html',
  styleUrls: ['./register.component.scss']
})
export class RegisterComponent implements OnInit {

  regiForm: FormGroup;
  matcher = new MyErrorStateMatcher;

  constructor(private fb: FormBuilder) {
    this.regiForm = this.fb.group({
      "username": ['', [Validators.required]],
      "email": ['', [Validators.required, Validators.email]],
      "password": ['', [Validators.required, Validators.minLength(6)]],
      "password2": ['']
    }, { validators: this.checkPasswords });
  }

  ngOnInit(): void {
  }


  checkPasswords(group: FormGroup) {
    let pass = group.get('password').value;
    let pass2 = group.get('password2').value;
    return pass === pass2 ? null : { notSame: true }
  }

  onFormSubmit(frm: FormGroup) {
    console.log(frm.value);
  }

}
