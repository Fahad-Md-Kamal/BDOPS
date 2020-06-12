import { Component, OnInit } from '@angular/core';
import { User } from 'src/app/models/user';
import { UserService } from 'src/app/services/user.service';
import { Router, ActivatedRoute } from '@angular/router';

@Component({
  selector: 'app-user-list',
  templateUrl: './user-list.component.html',
  styleUrls: ['./user-list.component.scss']
})
export class UserListComponent implements OnInit {

  Users: User[];

  constructor(private _usersService: UserService, 
              private _router: Router, 
              private _route: ActivatedRoute) {
   }

  ngOnInit(){
    this.getAllUsers();
  }

  getAllUsers() {
    this._usersService.getAllUsers().subscribe( 
      data => {console.log(data); this.Users = data},
      error => {console.log(error)}
    );
  }

  onSelect(user: User) {
    this._router.navigate(['../', user.id], {relativeTo: this._route});
  }
}
