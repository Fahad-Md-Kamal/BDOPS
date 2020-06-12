import { BrowserModule } from '@angular/platform-browser';
import { NgModule } from '@angular/core';
import { HttpClientModule } from '@angular/common/http'

import { AppRoutingModule } from './app-routing.module';
import { AppComponent } from './app.component';
import { BrowserAnimationsModule } from '@angular/platform-browser/animations';
import { NgbModule } from '@ng-bootstrap/ng-bootstrap';
import { FlexLayoutModule } from '@angular/flex-layout';
import { PageNotFoundComponent } from './modules/shared/page-not-found/page-not-found.component';
import { HeadingComponent } from './modules/shared/heading/heading.component';
import { UserModule } from './modules/user/user.module';
import { AuthModule } from './modules/Auth/auth.module';
import { FooterComponent } from './modules/shared/footer/footer.component';

@NgModule({
  declarations: [
    AppComponent,
    PageNotFoundComponent,
    HeadingComponent,
    FooterComponent,
  ],
  imports: [
    BrowserModule,
    AppRoutingModule,
    HttpClientModule,
    BrowserAnimationsModule,
    NgbModule,
    FlexLayoutModule,
    UserModule,
    AuthModule
  ],
  providers: [ ],
  bootstrap: [AppComponent]
})
export class AppModule { }
