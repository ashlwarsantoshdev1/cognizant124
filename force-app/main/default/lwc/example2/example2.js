import { LightningElement } from 'lwc';

export default class Example2 extends LightningElement {

    firstName="Mr.Santosh"
    lastNAme="B. Ashilwar"
    
    get myMethod1(){
            return this.firstName
    }
    get myMethod2(){
           return this.lastNAme
    }
    get myMethod3(){
        return console.log('Santosh Ashilwar>>>>>');
 }
}