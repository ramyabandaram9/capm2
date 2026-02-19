namespace bookscapm4.db;

entity GenderVH{
    key code : String(1);
    text :String;
}

entity AgeGroupVH{
    key code :String(1);
    text :String;
}
type allgender :String enum {
    Male = 'M';
    Female ='F'
}

type  booksageGroup :String enum {
    Kids = 'Kids';
    Adult = 'Adult';
}

entity Books{
    key ID :UUID;
    title :String;
    author :String;
    price:Decimal(10,2);
    publishedDate :DateTime;
    gender :allgender;
    ageGroup : booksageGroup;
}