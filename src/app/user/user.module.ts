import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';
import { UserComponent } from './user.component';
import { UserDetailComponent } from './user-detail/user-detail.component';

const component = [
  UserComponent,
  UserDetailComponent,
]

@NgModule({
  declarations: [ component, ],
  imports: [
    CommonModule
  ],
  exports: [ component ]
})
export class UserModule { }
