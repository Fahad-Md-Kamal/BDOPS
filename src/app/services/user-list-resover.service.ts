import { Resolve, RouterStateSnapshot, ActivatedRouteSnapshot } from '@angular/router';
import { IUser } from '../models/IUser';
import { Observable } from 'rxjs';
import { UserService } from './user.service';
import { Injectable } from '@angular/core';

@Injectable()
export class UserListResolverService implements Resolve<IUser[]>{
    
    constructor(private _userService: UserService) {}

    resolve(route: ActivatedRouteSnapshot, 
            state: RouterStateSnapshot): IUser[] | Observable<IUser[]> | Promise<IUser[]> {
        return this._userService.getAllUsers();
    }
}