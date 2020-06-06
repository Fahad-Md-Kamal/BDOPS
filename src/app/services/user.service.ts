import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { BaseUrl } from 'src/environments/environment';
import { IUser } from '../models/IUser';
import { Observable } from 'rxjs';

@Injectable({
  providedIn: 'root'
})
export class UserService {

  httpHeaders = new HttpHeaders({'Content-Type':'application/json'});
  constructor(private http: HttpClient) { }


  getAllUsers(): Observable<IUser[]>{
    return this.http.get<IUser[]>(`${BaseUrl}/users`, {headers: this.httpHeaders});
  }
}
