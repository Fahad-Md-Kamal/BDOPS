import { Component, OnInit } from '@angular/core';

@Component({
  selector: 'app-heading',
  templateUrl: './heading.component.html',
  styleUrls: ['./heading.component.scss']
})
export class HeadingComponent implements OnInit {

  navbarOpen = false;

  routeList = [
    {routName: 'Users', url: "/user", icon: "fa fa-users"},
    {routName: 'address', url: "/address", icon: "fa fa-flag"},
    {routName: 'basa', url: "/basa", icon: ""},
  ]

  constructor() { }

  ngOnInit(): void {
  }

 
  toggleNavbar() {
    this.navbarOpen = !this.navbarOpen;
  }
}
