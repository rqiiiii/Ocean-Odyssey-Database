// *****PLEASE ENTER YOUR DETAILS BELOW*****
// T6-rm-mongo.mongodb.js

// Student ID: 33521204
// Student Name: Gan Ruiqi

// Comments for your marker:
// Use the same entry no for Jackson Bull as he already joined the competition previously
// ===================================================================================
// DO NOT modify or remove any of the comments below (items marked with //)
// ===================================================================================

// Use (connect to) your database - you MUST update xyz001
// with your authcate username

use("rgan0020");

// (b)
// PLEASE PLACE REQUIRED MONGODB COMMAND TO CREATE THE COLLECTION HERE
// YOU MAY PICK ANY COLLECTION NAME
// ENSURE that your query is formatted and has a semicolon
// (;) at the end of this answer

// Drop collection
db.runmonash.drop();

// Create collection and insert documents
db.runmonash.insertMany([
{"_id":1,"carn_name":"RM Spring Series Clayton 2024","carn_date":"22-Sep-2024","team_name":"Miles of Smiles","team_leader":{"name":"Alice Tan","phone":"0123456789","email":"alice.tan@example.com"},"team_no_of_members":4,"team_members":[{"competitor_name":"Alice Tan","competitor_phone":"0123456789","event_type":"5 Km Run","entry_no":1,"starttime":"08:01:33","finishtime":"08:40:21","elapsedtime":"00:38:48"},{"competitor_name":"Chris Chai","competitor_phone":"0163204182","event_type":"10 Km Run","entry_no":2,"starttime":"08:32:17","finishtime":"09:47:42","elapsedtime":"01:15:25"},{"competitor_name":"Yunru Liew","competitor_phone":"0174201120","event_type":"5 Km Run","entry_no":2,"starttime":"08:30:50","finishtime":"09:21:34","elapsedtime":"00:50:44"},{"competitor_name":"Qiaoxin Ang","competitor_phone":"0122201248","event_type":"10 Km Run","entry_no":1,"starttime":"08:31:16","finishtime":"09:12:11","elapsedtime":"00:40:55"}]},
{"_id":2,"carn_name":"RM Spring Series Clayton 2024","carn_date":"22-Sep-2024","team_name":"Chasing Dreams","team_leader":{"name":"Mei Wong","phone":"0112311222","email":"meiwong@gmail.com"},"team_no_of_members":4,"team_members":[{"competitor_name":"Jade Siau","competitor_phone":"0164207995","event_type":"21.1 Km Half Marathon","entry_no":1,"starttime":"08:01:49","finishtime":"10:22:14","elapsedtime":"02:20:25"},{"competitor_name":"Alice Tan","competitor_phone":"0123456789","event_type":"10 Km Run","entry_no":4,"starttime":"08:32:01","finishtime":"09:41:02","elapsedtime":"01:09:01"},{"competitor_name":"Jacob Tan","competitor_phone":"0104201101","event_type":"10 Km Run","entry_no":3,"starttime":"08:31:06","finishtime":"09:02:17","elapsedtime":"00:31:11"},{"competitor_name":"Qiaoxin Ang","competitor_phone":"0122201248","event_type":"21.1 Km Half Marathon","entry_no":2,"starttime":"08:02:25","finishtime":"10:42:21","elapsedtime":"02:39:56"}]},
{"_id":3,"carn_name":"RM Spring Series Caulfield 2024","carn_date":"05-Oct-2024","team_name":"Road Runners","team_leader":{"name":"Jade Siau","phone":"0164207995","email":"jsiau@gmail.com"},"team_no_of_members":2,"team_members":[{"competitor_name":"Yunru Liew","competitor_phone":"0174201120","event_type":"10 Km Run","entry_no":1,"starttime":"08:32:31","finishtime":"09:59:28","elapsedtime":"01:26:57"},{"competitor_name":"Liam Chong","competitor_phone":"0183004123","event_type":"10 Km Run","entry_no":2,"starttime":"08:31:14","finishtime":"09:27:59","elapsedtime":"00:56:45"}]},
{"_id":4,"carn_name":"RM Summer Series Caulfield 2025","carn_date":"02-Feb-2025","team_name":"Road Runners","team_leader":{"name":"Mei Wong","phone":"0112311222","email":"meiwong@gmail.com"},"team_no_of_members":3,"team_members":[{"competitor_name":"Jade Siau","competitor_phone":"0164207995","event_type":"21.1 Km Half Marathon","entry_no":1,"starttime":"08:02:11","finishtime":"10:33:34","elapsedtime":"02:31:23"},{"competitor_name":"Daniel Ng","competitor_phone":"0128231123","event_type":"21.1 Km Half Marathon","entry_no":5,"starttime":"08:01:15","finishtime":"11:11:13","elapsedtime":"03:09:58"},{"competitor_name":"Alice Tan","competitor_phone":"0123456789","event_type":"21.1 Km Half Marathon","entry_no":4,"starttime":"08:01:24","finishtime":"10:54:48","elapsedtime":"02:53:24"}]},
{"_id":5,"carn_name":"RM Spring Series Clayton 2024","carn_date":"22-Sep-2024","team_name":"Road Runners","team_leader":{"name":"Sarah Evans","phone":"0168204156","email":"evansarah@gmail.com"},"team_no_of_members":2,"team_members":[{"competitor_name":"Daniel Ng","competitor_phone":"0128231123","event_type":"5 Km Run","entry_no":4,"starttime":"09:31:53","finishtime":"09:58:51","elapsedtime":"00:26:58"},{"competitor_name":"Sarah Evans","competitor_phone":"0168204156","event_type":"10 Km Run","entry_no":3,"starttime":"08:30:50","finishtime":"09:37:18","elapsedtime":"01:06:28"}]},
]);

// List all documents you added
db.runmonash.find();


// (c)
// PLEASE PLACE REQUIRED MONGODB COMMAND/S FOR THIS PART HERE
// ENSURE that your query is formatted and has a semicolon
// (;) at the end of this answer
db.runmonash.find(
  {
    "team_members.event_type": { $in: ["5 Km Run", "10 Km Run"] }
  },
  {
    _id: 0,
    carn_date: 1,
    carn_name: 1,
    team_name: 1,
    "team_leader.name": 1
  }
);

// (d)
// PLEASE PLACE REQUIRED MONGODB COMMAND/S FOR THIS PART HERE
// ENSURE that your query is formatted and has a semicolon
// (;) at the end of this answer


// (i) Add new team
db.runmonash.insertOne({
  _id: 6,
  carn_name: "RM WINTER SERIES CAULFIELD 2025",
  carn_date: "29-Jun-2025",
  team_name: "The Great Runners",
  team_leader: {
    name: "Jackson Bull",
    phone: "0422412524",
    email: "jacksonb@gmail.com"
  },
  team_no_of_members: 1,
  team_members: [
    {
      competitor_name: "Jackson Bull",
      competitor_phone: "0422412524",
      event_type: "5 Km Run",
      entry_no: 1,
      starttime: "-",
      finishtime: "-",
      elapsedtime: "-"
    }
  ]
});

// Illustrate/confirm changes made
db.runmonash.find({team_name: "The Great Runners", carn_date:"29-Jun-2025"});

// (ii) Add new team member
db.runmonash.updateOne(
  { team_name: "The Great Runners", carn_date:"29-Jun-2025"},
  { 
    $push: {
      team_members: {
        competitor_name: "Steve Bull",
        competitor_phone: "0422251427",
        event_type: "10 Km Run",
        entry_no: 2,
        starttime: "-",
        finishtime: "-",
        elapsedtime: "-"
      }
    },
    $inc: { team_no_of_members: 1 }
  }
);


// Illustrate/confirm changes made
db.runmonash.find({team_name: "The Great Runners", carn_date:"29-Jun-2025"});

