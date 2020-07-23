import { Component, OnInit } from '@angular/core';
import { FormGroup, FormBuilder, Validators } from '@angular/forms';
import { AuthService } from '../auth.service';
import { AuthData } from 'src/app/models/auth-data.model';

@Component({
  selector: 'app-login',
  templateUrl: './login.component.html',
  styleUrls: ['./login.component.scss']
})
export class LoginComponent implements OnInit {

  loginForm: FormGroup;
  authData: AuthData;

  constructor(private fb: FormBuilder, 
              private authService: AuthService) {
    this.loginForm = this.fb.group({
      "email": ['', [Validators.required, Validators.email]],
      "password": ['', [Validators.required, Validators.minLength(6)]]
    });
  }

  ngOnInit(): void {
     
  }


  onSubmit() {
    this.authService.login(this.loginForm.value);
  }

}
