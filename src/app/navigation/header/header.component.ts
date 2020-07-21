import { Component, OnInit, Output, EventEmitter } from '@angular/core';

@Component({
  selector: 'app-header',
  templateUrl: './header.component.html',
  styleUrls: ['./header.component.scss']
})
export class HeaderComponent implements OnInit {

  @Output() onSidenavClick = new EventEmitter<void>();

  constructor() { }

  ngOnInit(): void {
  }

  onSidenavToggle() {
    this.onSidenavClick.emit();
  }


}
