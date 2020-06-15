import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { BaseUrl } from 'src/environments/environment';
import { User } from '../models/user';
import { JwtHelperService } from '@auth0/angular-jwt';
import { UserService } from './user.service';

@Injectable({
  providedIn: 'root'
})
export class AuthService {
  
  httpHeaders = new HttpHeaders({'Content-Type':'application/json'});

  loggedInUser: User;

  constructor( private _http: HttpClient, 
              private _userService: UserService) { }

  login(user: User){
    return this._http.post(`${BaseUrl}/auth/token/`, user, {headers: this.httpHeaders})
      .subscribe(
        res => {
          this.storeTokens(res['access'], res['refresh']);

          this.loggedInUserData(new JwtHelperService().decodeToken(res['access'])['user_id']);
        },
        err => {
          console.log(err);
        }
      );
  }


  storeTokens(accToken: string, refToken: string){
    localStorage.setItem('acc_token', accToken);
    localStorage.setItem('ref_token', refToken);
  }


  loggedInUserData(id: number) {
    this._userService.getAUser(id).subscribe(
      data => {
        localStorage.setItem('user', JSON.stringify(new User(data.username, 
                                                              data.email, 
                                                              data.proPic)));
      },
      err => {
        console.log(err.status);
      });
  }


  get currnetUser() {
    let user = JSON.parse(localStorage.getItem('user'));
    if(!user){
      return null;
    }
    return user;
  }

}
