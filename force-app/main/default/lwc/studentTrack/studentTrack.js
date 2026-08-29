import { LightningElement,track } from 'lwc';

export default class StudentTrack extends LightningElement {
 @track student={name:'John', score: 50};

  handleChange() {
    this.student.score+=1;
  }
}