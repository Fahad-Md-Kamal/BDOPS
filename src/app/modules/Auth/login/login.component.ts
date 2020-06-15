import { Component, OnInit } from '@angular/core';
import { AuthService } from 'src/app/services/auth.service';
import { FormGroup, FormBuilder, Validators } from '@angular/forms';

@Component({
  selector: 'app-login',
  templateUrl: './login.component.html',
  styleUrls: ['./login.component.scss']
})
export class LoginComponent implements OnInit {

  loginForm: FormGroup

  constructor(private _autService: AuthService, 
              private _fb: FormBuilder) { }

  ngOnInit() {
    this.loginForm = this._fb.group({
      "email": ['', [Validators.required]],
      "password": ['', [Validators.required]],
    });
  }


  onSubmit(){
    this._autService.login(this.loginForm.value);
  }

}
