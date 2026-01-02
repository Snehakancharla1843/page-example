sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"project1/test/integration/pages/StudentsList",
	"project1/test/integration/pages/StudentsObjectPage",
	"project1/test/integration/pages/CoursesObjectPage"
], function (JourneyRunner, StudentsList, StudentsObjectPage, CoursesObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('project1') + '/test/flp.html#app-preview',
        pages: {
			onTheStudentsList: StudentsList,
			onTheStudentsObjectPage: StudentsObjectPage,
			onTheCoursesObjectPage: CoursesObjectPage
        },
        async: true
    });

    return runner;
});

