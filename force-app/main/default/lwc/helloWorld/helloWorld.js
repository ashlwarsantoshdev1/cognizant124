import { LightningElement } from 'lwc';
export default class HelloWorld extends LightningElement {

    greeting='World'
    handleChnage(event){

        this.greeting=event.target.value;
    }

}