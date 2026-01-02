module.exports = (srv) => {
  const { Students } = srv.entities;

  srv.on("submitStudent", async (req) => {
    const { studentID } = req.data;
    if (studentID == null) return req.error(400, "studentID is required");

    await UPDATE(Students)
      .set({ program: "Submitted" })     // because your schema has no status
      .where({ ID: studentID });

    return `Student ${studentID} submitted successfully`;
  });
};
