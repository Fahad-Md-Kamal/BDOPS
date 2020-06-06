import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';
import { UserComponent } from './user.component';

const component = [
  UserComponent
]

@NgModule({
  declarations: [ component ],
  imports: [
    CommonModule
  ],
  exports: [ component ]
})
export class UserModule { }
