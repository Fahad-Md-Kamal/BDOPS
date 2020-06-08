import { Component, OnInit } from '@angular/core';
import { UserService } from '../services/user.service';
import { Router, ActivatedRoute } from '@angular/router';
import { User } from '../models/user';

@Component({
  selector: 'app-user',
  templateUrl: './user.component.html',
  styleUrls: ['./user.component.scss']
})
export class UserComponent implements OnInit {
  
  Users: User[];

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

  onSelect(user: User) {
    this.router.navigate([user.id], {relativeTo: this.route})
  }
}
