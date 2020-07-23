import { Subject, timer } from 'rxjs';
import { Injectable } from '@angular/core';
import { User } from '../models/user.model';
import { HttpClient } from '@angular/common/http';
import { AuthData } from '../models/auth-data.model';
import { Router } from '@angular/router';

@Injectable({
  providedIn: 'root'
})
export class AuthService {

  authChange = new Subject<boolean>();
  private user: User;

  constructor(private router: Router,
    private http: HttpClient) {
  }

  registerUser(authData: AuthData) {
    this.user = {
      email: authData.email,
      username: 'Demo User',
    };
    this.authSuccess(); // TODO: This should be removed in the final development.
  }

  login(authData: AuthData) {
    this.user = {
      email: authData.email,
      username: authData.username
    }
    this.authSuccess();
  }

  logout() {
    this.user = null;
    this.authChange.next(false);
    this.router.navigate(['/login']);
  }

  getUser() {
    return { ...this.user };
  }

  isAuth() {
    return this.user != null;
  }

  authSuccess() {
    this.authChange.next(true);
    this.router.navigate(['/']);
  }


}

// localStorage.clear();

    // return this.http.post<AuthData>(`${BASE_URL}/auth/login/`, authData)
    //   .subscribe(
    //     response => {
    //       this.storeToken(response['access_token'], response['refresh_token']);
    //     },
    //     error => {
    //       console.log(error);
    //     }
    //   );



  // storeToken(accessToken: string, refreshToken: string) {
  //   localStorage.setItem('accessToken', accessToken);
  //   localStorage.setItem('refreshToken', refreshToken)
  // }