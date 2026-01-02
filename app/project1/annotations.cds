using SchoolService as service from '../../srv/service';
annotate service.Students with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'ID',
                Value : ID,
            },
            {
                $Type : 'UI.DataField',
                Label : 'name',
                Value : name,
            },
            {
                $Type : 'UI.DataField',
                Label : 'program',
                Value : program,
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'courses',
            ID : 'courses',
            Target : 'courses/@UI.LineItem#courses',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'ID',
            Value : ID,
        },
        {
            $Type : 'UI.DataField',
            Label : 'name',
            Value : name,
        },
        {
            $Type : 'UI.DataField',
            Label : 'program',
            Value : program,
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'SchoolService.EntityContainer/submitStudent',
            Label : 'Submit Student',
            Inline : true,
        },
    ],
    UI.SelectionFields : [
        ID,
        program,
        name,
    ],
    UI.SelectionPresentationVariant #tableView : {
        $Type : 'UI.SelectionPresentationVariantType',
        PresentationVariant : {
            $Type : 'UI.PresentationVariantType',
            Visualizations : [
                '@UI.LineItem',
            ],
        },
        SelectionVariant : {
            $Type : 'UI.SelectionVariantType',
            SelectOptions : [
            ],
        },
        Text : 'Table View',
    },
    UI.LineItem #tableView : [
        {
            $Type : 'UI.DataField',
            Value : courses.ID,
            Label : 'ID',
        },
        {
            $Type : 'UI.DataField',
            Value : courses.student_ID,
            Label : 'student_ID',
        },
        {
            $Type : 'UI.DataField',
            Value : courses.title,
            Label : 'title',
        },
        {
            $Type : 'UI.DataField',
            Value : courses.credits,
            Label : 'credits',
        },

  
    ],
    UI.SelectionPresentationVariant #tableView1 : {
        $Type : 'UI.SelectionPresentationVariantType',
        PresentationVariant : {
            $Type : 'UI.PresentationVariantType',
            Visualizations : [
                '@UI.LineItem#tableView',
            ],
        },
        SelectionVariant : {
            $Type : 'UI.SelectionVariantType',
            SelectOptions : [
            ],
        },
        Text : 'Table View 1',
    },
);

annotate service.Students with {
    ID @Common.Label : 'ID'
};

annotate service.Students with {
    program @Common.Label : 'program'
};

annotate service.Students with {
    name @Common.Label : 'name'
};

annotate service.Courses with @(
    UI.LineItem #courses : [
        {
            $Type : 'UI.DataField',
            Value : title,
            Label : 'title',
        },
        {
            $Type : 'UI.DataField',
            Value : student_ID,
            Label : 'student_ID',
        },
        {
            $Type : 'UI.DataField',
            Value : ID,
            Label : 'ID',
        },
        {
            $Type : 'UI.DataField',
            Value : credits,
            Label : 'credits',
        },
    ]
);

