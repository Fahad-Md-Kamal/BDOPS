import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';
import { UserComponent } from './user.component';
import { UserDetailComponent } from './user-detail/user-detail.component';
import { ReactiveFormsModule, FormsModule } from '@angular/forms';
import { RouterModule } from '@angular/router';
import { UserListComponent } from './user-list/user-list.component';
import { UserService } from 'src/app/services/user.service';
import { SharedModule } from '../common/shared.module';

const component = [
  UserComponent,
  UserDetailComponent,
  UserListComponent
]

@NgModule({
  declarations: [ component ],
  imports: [
    CommonModule,
    ReactiveFormsModule,
    RouterModule,
    SharedModule,
    FormsModule
  ],
  exports: [ component ],
  providers: [
    UserService
  ]
})
export class UserModule { }
