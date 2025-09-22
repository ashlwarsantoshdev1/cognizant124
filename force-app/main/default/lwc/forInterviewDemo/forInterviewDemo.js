import { LightningElement } from 'lwc';

export default class ForInterviewDemo extends LightningElement {

    greeting ='World';

    handleChange(event){
        this.greeting=event.this.value;

    }

}