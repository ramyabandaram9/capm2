using {bookscapm4.db as b } from '../db/bookscapmv4';

service BooksLibSrv @(path:'/odata/v4/bookssrv'){
    entity BooksSet as projection on b.Books;
}

annotate BooksLibSrv.BooksSet with @(
    UI:{
        LineItem  : [
            {Value:title,Label:'Title'},
            {Value:author,Label:'Author'},
            {Value:price,Label:'Price'},
            {Value:publishedDate,Label:'Published Date'},
            {Value:gender,Label:'Gender'},
            {Value:ageGroup,Label:'Age Group'}
        ],
        SelectionFields  : [
            title,author,price,publishedDate,gender,ageGroup
        ],
       HeaderInfo  : {
           $Type : 'UI.HeaderInfoType',
           TypeName : 'Book',
           TypeNamePlural : 'Books',
           Title: {Value:title},
           Description :{Value:author}
       } ,
       Facets  : [
           {
            $Type:'UI.ReferenceFacet',
            Label:'General Information',
            Target : '@UI.FieldGroup#General'
           },
           {
            $Type:'UI.ReferenceFacet',
            Label:'Publication Details',
            Target : '@UI.FieldGroup#Publish'
           },
            {
            $Type:'UI.ReferenceFacet',
            Label:'Pricing Details',
            Target : '@UI.FieldGroup#Pricing'
           }
       ],
       FieldGroup  #General : {
         Data :[
            {Value:title,Label:'Title'},
            {Value:author,Label:'Author'},
            {Value:ageGroup,Label:'Age Group'},
            {Value:gender,Label:'Gender'}
         ]
           
       },
       FieldGroup  #Publish : {
         Data :[
            {Value:publishedDate,Label:'Published Date'}
           
         ]
           
       },
       FieldGroup  #Pricing : {
         Data :[
            {Value:price,Label:'Price'}
           
         ]
           
       }
      
    }
);
