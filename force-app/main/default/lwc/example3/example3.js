import { LightningElement } from 'lwc';

export default class Example3 extends LightningElement {

    firstName="Shreya"
    lastName="Ashilwar"

    firstNameHandler(event){
        this.firstName=event.target.value
    }
    lastNameHandler(event){
        this.lastName=event.target.value
    }

}