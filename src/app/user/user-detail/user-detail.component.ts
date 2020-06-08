import { Component, OnInit } from '@angular/core';
import { UserService } from 'src/app/services/user.service';
import { ActivatedRoute, ParamMap } from '@angular/router';
import { FormGroup, Validators, FormBuilder } from '@angular/forms';

@Component({
  selector: 'app-user-detail',
  templateUrl: './user-detail.component.html',
  styleUrls: ['./user-detail.component.scss']
})
export class UserDetailComponent implements OnInit {
  userID: number;
  userInformationForm: FormGroup;

  constructor(private userService: UserService, 
              private route: ActivatedRoute, 
              private fb: FormBuilder) { }
  
 


  ngOnInit(){

    this.route.paramMap.subscribe((parms: ParamMap) => {
      this.userID = parseInt(parms.get('id'));
    });

    this.userInformationForm = this.fb.group({
      username: ['', [Validators.required, Validators.minLength(5)]],
      email: [''],
      first_name: [''],
      last_name: [''],
    });

    this.getUser();
  }

  getUser(){
    this.userService.getAUser(this.userID).subscribe(
      user => { 
        this.userInformationForm.patchValue({
          username: user.username,
          email: user.email,
          first_name: user.first_name,
          last_name: user.last_name
        });
        this.userID = user.id;
        console.log(user);
      }, 
      error =>{
        console.log(error)
      }
    );
  }

  onSubmit(){
    console.log(this.userInformationForm.value);
    this.userService.updateUser(this.userID, this.userInformationForm.value).subscribe( 
      resp => console.log('Success', resp),
      error => console.log('Error', error)
    );
  }

}
