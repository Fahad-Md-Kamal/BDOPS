import { Component, OnInit } from '@angular/core';

@Component({
  selector: 'app-main-nav',
  templateUrl: './main-nav.component.html',
  styleUrls: ['./main-nav.component.scss']
})
export class MainNavComponent implements OnInit {

  routeList = [
    {routName: 'Users', url: "/user", icon: "account_circle"},
    {routName: 'Staffs', url: "/staff", icon: "account_circle"},
    {routName: 'Tasks', url: "/tsks", icon: "account_circle"},
    {routName: 'Map', url: "/map", icon: "account_circle"},
    {routName: 'Statistics', url: "/Statistics", icon: "account_circle"},
    {routName: 'Upload Issue', url: "/upload", icon: "account_circle"},
    {routName: 'Form', url: "/forum", icon: "flag"}
  ]
     


  constructor() { }

  ngOnInit(): void {
  }

}
