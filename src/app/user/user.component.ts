import { Component, OnInit } from '@angular/core';
import { IUser } from '../models/IUser';
import { UserService } from '../services/user.service';
import { Router, ActivatedRoute } from '@angular/router';

@Component({
  selector: 'app-user',
  templateUrl: './user.component.html',
  styleUrls: ['./user.component.scss']
})
export class UserComponent implements OnInit {
  
  Users: IUser[];

  constructor(private usersService: UserService, 
              private router: Router, 
              private route: ActivatedRoute) {
   }

  ngOnInit(){
    this.getAllUsers();
  }

  getAllUsers() {
    this.usersService.getAllUsers().subscribe(
      data => {this.Users = data;console.log(data)}, 
      error => { console.log(error);});
  }

  onSelect(user: IUser) {
    this.router.navigate([user.id], {relativeTo: this.route})
  }
}
