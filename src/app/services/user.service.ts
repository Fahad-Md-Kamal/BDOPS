import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { BaseUrl } from 'src/environments/environment';
import { Observable } from 'rxjs';
import { User } from '../models/user';

@Injectable({
  providedIn: 'root'
})
export class UserService {

  httpHeaders = new HttpHeaders({'Content-Type':'application/json'});

  constructor(private http: HttpClient) { }


  getAllUsers(): Observable<User[]>{
    return this.http.get<User[]>(`${BaseUrl}/users`, {headers: this.httpHeaders});
  }

  getAUser(id: number): Observable<User>{
    return this.http.get<User>(`${BaseUrl}/users/${id}`, {headers: this.httpHeaders});
  }

  updateUser(id:number, user: User): Observable<User>{
    return this.http.put<User>(`${BaseUrl}/users/${id}/`, user, {headers: this.httpHeaders});
  }

}
