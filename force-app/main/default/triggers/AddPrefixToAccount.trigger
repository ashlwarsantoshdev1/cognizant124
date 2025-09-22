trigger AddPrefixToAccount on Account (before insert) {

    for(Account acc: Trigger.new){
        acc.Name='Acc-' +acc.Name;
    }
}