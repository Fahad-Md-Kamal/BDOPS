import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';
import { UserComponent } from './user.component';
import { UserDetailComponent } from './user-detail/user-detail.component';
import { ReactiveFormsModule } from '@angular/forms';

const component = [
  UserComponent,
  UserDetailComponent,
]

@NgModule({
  declarations: [ component, ],
  imports: [
    CommonModule,
    ReactiveFormsModule
  ],
  exports: [ component ]
})
export class UserModule { }
