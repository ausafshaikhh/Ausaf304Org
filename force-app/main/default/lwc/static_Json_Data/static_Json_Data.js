import { LightningElement } from 'lwc';
import {loadStyle} from 'lightning/platformResourceLoader';
import loadDatatableStyles from '@salesforce/resourceUrl/loadDatatableStyles';

export default class Static_Json_Data extends LightningElement {
columns=[
    {label:'Id',fieldName:'id'},
    {label:'Name',fieldName:'name'},
    {label:'Industry',fieldName:'industry',  
        
        cellAttributes:{
            class:  'color-teal'
    
   }  } ,
    {label:'Annual Revenue',fieldName:'annualRevenue',
        cellAttributes:{
            class:  'color-gold'
    
    }
    },
    {label:'Contact Name',fieldName:'contactName'},
    {label:'Contact Email',fieldName:'contactEmail'}]


data=[

            {

                "id": "001",

                "name": "Acme Corporation",

                "industry": "Manufacturing",

                "annualRevenue": 1000000,

                "contactName": "John Doe",

                "contactEmail": "johndoe@acme.com"

            },

            {

            "id": "002",

            "name": "Tech Innovations",

            "industry": "Technology",

            "annualRevenue": 2000000,

            "contactName": "Jane Smith",

            "contactEmail": "janesmith@techinnovations.com"

            },

              {

                "id": "003",

                "name": "Hello Corporation",

                "industry": "Manufacturing",

                "annualRevenue": 1000000,

                "contactName": "Doe John",

                "contactEmail": "johndoe@acme.com"

            },

             {

                "id": "004",

                "name": "Hello World",

                "industry": "Agriculture",

                "annualRevenue": 1000000,

                "contactName": "Doe John",

                "contactEmail": "johnjohn@acme.com"

            },

             {

                "id": "005",

                "name": "Corporation World",

                "industry": "Manufacturing",

                "annualRevenue": 1023334,

                "contactName": "Doe Doe",

                "contactEmail": "doedoe@acme.com"

            }

        ]

        renderedCallback(){
            loadStyle(this,loadDatatableStyles).then(()=>{
                console.log('Styles loaded');
            }).catch(error=>{
                console.log('Error loading styles');
            });
        }

  

}