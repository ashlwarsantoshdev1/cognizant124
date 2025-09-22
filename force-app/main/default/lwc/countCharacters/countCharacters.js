import { LightningElement,track } from 'lwc';

export default class CountCharacters extends LightningElement {

    yourName

    handleChnage(event) {
       this.yourName=event.target.value;
   }
   
    
     Calculate(event){

        var value=event.detail.value

        alert(value);
        for(i=0;i<=value.length;i++){

                if(value[i]=='a' || value[i]=='A' ){
                    a++
                }
                else if(value[i]=='b' || value[i]=='B' ){
                    b++
                }
                else if(value[i]=='c' || value[i]=='C' ){
                    c++
                }
        }
        alert('A'+a+'B'+b+'C'+c);
        


    }
}