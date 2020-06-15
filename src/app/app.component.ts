import { Component, OnInit, OnDestroy, HostBinding, Inject, Renderer2 } from '@angular/core';
import { MatSlideToggleChange } from '@angular/material/slide-toggle';
import { DOCUMENT } from '@angular/common';
import { MatButton } from '@angular/material/button';
import { BreakpointObserver, Breakpoints } from '@angular/cdk/layout';
import { Observable } from 'rxjs';
import { map, shareReplay } from 'rxjs/operators';


@Component({
  selector: 'app-root',
  templateUrl: './app.component.html',
  styleUrls: ['./app.component.scss']
})
export class AppComponent implements OnInit {

  private isDark: boolean;

  routeList = [
    {routName: 'Users', url: "/user", icon: "fa fa-users"},
    {routName: 'address', url: "/address", icon: "fa fa-flag"},
    {routName: 'basa', url: "/basa", icon: ""},
  ]

  constructor(@Inject(DOCUMENT) private document: Document, private renderer: Renderer2, private breakpointObserver: BreakpointObserver) { }


  isHandset$: Observable<boolean> = this.breakpointObserver.observe(Breakpoints.Handset)
    .pipe(
      map(result => result.matches),
      shareReplay()
    );



  @HostBinding('class')
  get themeMode() {
    return this.isDark ? 'dark-theme' : 'light-theme';
  }

  ngOnInit() { 
    this.renderer.setAttribute(this.document.body, 'class', 'light-theme');
   }


  onThemeSwitch($event : MatSlideToggleChange) {
    this.isDark = $event.checked
  }

  sideNav($event: MatButton) {
    console.log($event);
  }
}
