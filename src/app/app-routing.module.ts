import { NgModule } from '@angular/core';
import { Routes, RouterModule } from '@angular/router';
import { AuthComponent } from './modules/Auth/auth.component';
import { LoginComponent } from './modules/Auth/login/login.component';
import { RegisterComponent } from './modules/Auth/register/register.component';
import { UserComponent } from './modules/user/user.component';
import { UserListComponent } from './modules/user/user-list/user-list.component';
import { UserDetailComponent } from './modules/user/user-detail/user-detail.component';
import { PageNotFoundComponent } from './modules/common/page-not-found/page-not-found.component';


const routes: Routes = [
  {path:"", redirectTo: "user", pathMatch: "full"},
  {path:"auth", component: AuthComponent, children: [
    {path: "", redirectTo: "register", pathMatch: "full"},
    {path: "login", component: LoginComponent},
    {path: "register", component: RegisterComponent},
  ]},
  {path:"user", component: UserComponent, children: [
    {path: "", redirectTo: "list", pathMatch: "full"},
    {path: "list", component: UserListComponent},
    {path: ":id", component: UserDetailComponent},
  ]},
  {path: "**", component: PageNotFoundComponent}
];

@NgModule({
  imports: [RouterModule.forRoot(routes)],
  exports: [RouterModule]
})
export class AppRoutingModule { }
