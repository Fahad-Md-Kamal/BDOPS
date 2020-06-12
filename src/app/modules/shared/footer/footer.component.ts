import { Component, OnInit } from '@angular/core';

@Component({
  selector: 'app-footer',
  templateUrl: './footer.component.html',
  styleUrls: ['./footer.component.scss']
})
export class FooterComponent implements OnInit {
  
  currnetYear: number

  constructor() { }

  ngOnInit() {
    this.currnetYear = new Date().getFullYear();
  }

}
