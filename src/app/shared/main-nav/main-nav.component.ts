import { Component, OnInit, Input } from '@angular/core';

@Component({
  selector: 'app-main-nav',
  templateUrl: './main-nav.component.html',
  styleUrls: ['./main-nav.component.scss']
})
export class MainNavComponent implements OnInit {

  showFiller = false;

  mainRouts = [
    {routeName:'users', url:'none', icon:'account_circle', color:'primary'},
    {routeName:'address', url:'none', icon:'place'},
  ]

  constructor() { }

  ngOnInit(): void {
  }




}
