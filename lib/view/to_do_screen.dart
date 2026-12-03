import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:to_do_afternoon/constants/app_assets.dart';
import 'package:to_do_afternoon/constants/app_colors.dart';
import 'package:to_do_afternoon/model/to_do_model.dart';

class ToDoScreen extends StatefulWidget {
  ToDoScreen({super.key});

  @override
  State<ToDoScreen> createState() => _ToDoScreenState();
}

class _ToDoScreenState extends State<ToDoScreen> {
  List<ToDoModel> listTask = [
  ];
  convertToDoModelToString() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    var mapListTask = listTask.map((e)=> e.toJsonString()).toList();
    List<String> jsonStringList = mapListTask.map((i)=> jsonEncode(i)).toList();
    await prefs.setStringList('ToDo', jsonStringList);

  }
  convertStringToToDoModel() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> jsonString = prefs.getStringList('ToDo') ?? [];
    var mapListTask = jsonString.map((e)=> jsonDecode(e)).toList();
    listTask = mapListTask.map((e)=> ToDoModel.fromMap(e)).toList();
    setState(() {

    });
  }

  @override
  void initState() {
    convertStringToToDoModel();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: AppColors.bgColor,

      appBar: AppBar(
        backgroundColor: AppColors.appbarColor,
        title: Text(
          "DSTP To-Do",
          style: GoogleFonts.acme(
            color: AppColors.primaryText,
            fontSize: 29,
            fontWeight: FontWeight.w800,
          ),
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: listTask.length,
        itemBuilder: (context, index) {
          final singleTask = listTask[index];

          return Container(
            margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: singleTask.isDone ? AppColors.taskCardBgColor : null,
              border: BoxBorder.all(
                color: singleTask.isDone
                    ? AppColors.taskCardBorderColor
                    : Colors.white,
              ),
              borderRadius: BorderRadius.circular(12),
            ),

            child: Row(
              children: [
                Checkbox(
                  value: singleTask.isDone,
                  onChanged: (isCheckedFlag) {
                    singleTask.isDone = isCheckedFlag!;
                    convertToDoModelToString();
                    setState(() {});
                  },
                ),
                CircleAvatar(
                  radius: 22,
                  backgroundColor: AppColors.appbarColor,
                  child: CircleAvatar(
                    radius: 18,
                    backgroundImage: AssetImage(AppAssets.taskPic),
                  ),
                ),

                SizedBox(width: 16),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        singleTask.title,
                        style: TextStyle(
                          color: AppColors.secondaryText,
                          fontSize: 18,
                          decoration: singleTask.isDone
                              ? TextDecoration.lineThrough
                              : null,
                          decorationColor: AppColors.primaryText,
                        ),
                      ),

                      SizedBox(height: 4),

                      if (singleTask.description != null) ...[
                        Text(
                          "${singleTask.description}",
                          style: TextStyle(
                            color: AppColors.secondaryText,
                            fontSize: 14,
                          ),
                        ),
                        SizedBox(height: 4),
                      ],

                      Text(
                        "${singleTask.taskDate?.day}/${singleTask.taskDate?.month}/${singleTask.taskDate?.year} ${singleTask.taskDate?.hour}:${singleTask.taskDate?.minute.toString().padLeft(2, '0')}",
                        style: TextStyle(
                          color: AppColors.secondaryText,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),

                PopupMenuButton<int>(
                  color: Colors.transparent.withValues(alpha: 0.8),
                  iconColor: AppColors.secondaryText,
                  offset: const Offset(-25, 20),
                  onSelected: (value){
                    setState(() {});
                    if (value == 0){
                      listTask.removeAt(index);
                      convertToDoModelToString();
                    } else if(value == 1)
                    {
                      TextEditingController titleController = TextEditingController(text: singleTask.title);
                      TextEditingController descriptionController = TextEditingController(text: singleTask.description);

                      DateTime selectedDate = DateTime(singleTask.taskDate!.year,singleTask.taskDate!.month,singleTask.taskDate!.day,);
                      TimeOfDay selectedTime = TimeOfDay(hour: singleTask.taskDate!.hour, minute: singleTask.taskDate!.minute);

                      showModalBottomSheet(
                        isScrollControlled: true,
                        backgroundColor: AppColors.bottomSheetBgColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(12)),
                        ),
                        context: context,
                        builder: (context) {
                          return StatefulBuilder(
                            builder: (context, setBottomSheetState) {
                              return SafeArea(
                                child: Padding(
                                  padding: EdgeInsets.only(
                                    bottom: MediaQuery.of(context).viewInsets.bottom + 15,
                                    top: 15,
                                    right: 12,
                                    left: 12,
                                  ),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Row(
                                        children: [
                                          Text(
                                            "Update Task",
                                            style: TextStyle(
                                              color: AppColors.primaryText,
                                              fontSize: 26,
                                            ),
                                          ),
                                          const Spacer(),
                                          IconButton(
                                            iconSize: 22,
                                            onPressed: () {
                                              Navigator.pop(context);
                                            },
                                            icon: Container(
                                              decoration: const BoxDecoration(
                                                color: AppColors.cancelIconColor,
                                                shape: BoxShape.circle,
                                              ),
                                              child: const Icon(
                                                Icons.keyboard_arrow_down_outlined,
                                                color: AppColors.bgColor,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),

                                      const SizedBox(height: 18),

                                      TextField(
                                        controller: titleController,
                                        style: const TextStyle(
                                          color: AppColors.primaryText,
                                        ),
                                        textInputAction: TextInputAction.next,
                                        decoration: InputDecoration(
                                          fillColor: AppColors.inputFieldBgColor,
                                          filled: true,
                                          hint: Text(
                                            "Enter Task Title",
                                            style: TextStyle(
                                              color: AppColors.inputHintTextColor,
                                            ),
                                          ),
                                          label: Text(
                                            "TITLE",
                                            style: TextStyle(
                                              color: AppColors.primaryText.withValues(
                                                alpha: 0.6,
                                              ),
                                            ),
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(12),
                                            borderSide: BorderSide(
                                              color: AppColors.taskCardBorderColor
                                                  .withValues(alpha: 0.7),
                                              width: 1.0,
                                            ),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(12),
                                            borderSide: const BorderSide(
                                              color: AppColors.taskCardBorderColor,
                                              width: 2.0,
                                            ),
                                          ),
                                          border: const OutlineInputBorder(),
                                        ),
                                      ),

                                      const SizedBox(height: 15),

                                      TextField(
                                        controller: descriptionController,
                                        minLines: 4,
                                        maxLines: 20,
                                        style: const TextStyle(
                                          color: AppColors.primaryText,
                                        ),
                                        textInputAction: TextInputAction.newline,
                                        decoration: InputDecoration(
                                          fillColor: AppColors.inputFieldBgColor,
                                          filled: true,
                                          hint: Text(
                                            "Enter Description (optional)",
                                            style: TextStyle(
                                              color: AppColors.inputHintTextColor,
                                            ),
                                          ),
                                          label: Text(
                                            "DESCRIPTION",
                                            style: TextStyle(
                                              color: AppColors.primaryText.withValues(
                                                alpha: 0.6,
                                              ),
                                            ),
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(12),
                                            borderSide: BorderSide(
                                              color: AppColors.taskCardBorderColor
                                                  .withValues(alpha: 0.7),
                                              width: 1.0,
                                            ),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(12),
                                            borderSide: const BorderSide(
                                              color: AppColors.taskCardBorderColor,
                                              width: 2.0,
                                            ),
                                          ),
                                          border: const OutlineInputBorder(),
                                        ),
                                      ),

                                      const SizedBox(height: 25),

                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                                        children: [
                                          Expanded(
                                            child: OutlinedButton.icon(
                                              icon: Icon(Icons.calendar_month_outlined),
                                              onPressed: () async {
                                                DateTime? tempDate = await showDatePicker(
                                                  context: context,
                                                  firstDate: DateTime(2000),
                                                  lastDate: DateTime(3000),
                                                  initialDate: selectedDate,
                                                );
                                                if (tempDate != null) {
                                                  selectedDate = tempDate;
                                                }
                                                ;
                                                setBottomSheetState(() {});
                                              },
                                              label: Text(
                                                "${selectedDate.year}/${selectedDate.month}/${selectedDate.day}",
                                              ),
                                            ),
                                          ),

                                          SizedBox(width: 15),

                                          Expanded(
                                            child: OutlinedButton.icon(
                                              icon: Icon(Icons.access_time),
                                              onPressed: () async {
                                                TimeOfDay? tempTime = await showTimePicker(
                                                  context: context,
                                                  initialTime: selectedTime,
                                                );
                                                if (tempTime != null) {
                                                  selectedTime = tempTime;
                                                }
                                                ;
                                                setBottomSheetState(() {});
                                              },
                                              label: Text(
                                                "${selectedTime.hour}:${selectedTime.minute.toString().padLeft(2, '0')}",
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),

                                      const SizedBox(height: 25),

                                      SizedBox(
                                        width: double.infinity,
                                        height: 45,
                                        child: ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: AppColors.primaryBtnColor,
                                          ),
                                          onPressed: () {
                                            String title = titleController.text;
                                            String description = descriptionController.text;
                                            if (title.trim().isEmpty) return;
                                            listTask[index] = ToDoModel(
                                              title: title,
                                              description:
                                              descriptionController.text.isEmpty
                                                  ? null
                                                  : description,
                                              isDone: singleTask.isDone,
                                              dateTime: DateTime(selectedDate.year, selectedDate.month, selectedDate.day, selectedTime.hour, selectedTime.minute),
                                            );
                                            convertToDoModelToString();
                                            setState(() {});
                                            Navigator.pop(context);
                                          },
                                          child: Text(
                                            "Update Task",
                                            style: TextStyle(
                                              color: AppColors.primaryBtnTextColor,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      );
                    }
                  },
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      value: 0,
                      child: Row(
                        children: [
                          Icon(Icons.delete_outline, color: AppColors.cancelIconColor,),
                          SizedBox(width: 15,),
                          Text("Delete", style: GoogleFonts.plusJakartaSans(color: AppColors.secondaryText),)
                        ],
                      )
                    ),PopupMenuItem(
                      value: 1,
                      child: Row(
                        children: [
                          Icon(Icons.edit, color: AppColors.secondaryText,),
                          SizedBox(width: 15,),
                          Text("Edit", style: GoogleFonts.plusJakartaSans(color: AppColors.secondaryText),)
                        ],
                      )
                    ),
                  ]
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primaryBtnColor,
        onPressed: () {
          TextEditingController titleController = TextEditingController();
          TextEditingController descriptionController = TextEditingController();

          DateTime selectedDate = DateTime.now();
          TimeOfDay selectedTime = TimeOfDay.now();

          showModalBottomSheet(
            isScrollControlled: true,
            backgroundColor: AppColors.bottomSheetBgColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(12)),
            ),
            context: context,
            builder: (context) {
              return StatefulBuilder(
                builder: (context, setBottomSheetState) {
                  return SafeArea(
                    child: Padding(
                      padding: EdgeInsets.only(
                        bottom: MediaQuery.of(context).viewInsets.bottom + 15,
                        top: 15,
                        right: 12,
                        left: 12,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            children: [
                              Text(
                                "New Task",
                                style: TextStyle(
                                  color: AppColors.primaryText,
                                  fontSize: 26,
                                ),
                              ),
                              const Spacer(),
                              IconButton(
                                iconSize: 22,
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                icon: Container(
                                  decoration: const BoxDecoration(
                                    color: AppColors.cancelIconColor,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.keyboard_arrow_down_outlined,
                                    color: AppColors.bgColor,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 18),

                          TextField(
                            controller: titleController,
                            style: const TextStyle(
                              color: AppColors.primaryText,
                            ),
                            textInputAction: TextInputAction.next,
                            decoration: InputDecoration(
                              fillColor: AppColors.inputFieldBgColor,
                              filled: true,
                              hint: Text(
                                "Enter Task Title",
                                style: TextStyle(
                                  color: AppColors.inputHintTextColor,
                                ),
                              ),
                              label: Text(
                                "TITLE",
                                style: TextStyle(
                                  color: AppColors.primaryText.withValues(
                                    alpha: 0.6,
                                  ),
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                  color: AppColors.taskCardBorderColor
                                      .withValues(alpha: 0.7),
                                  width: 1.0,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: AppColors.taskCardBorderColor,
                                  width: 2.0,
                                ),
                              ),
                              border: const OutlineInputBorder(),
                            ),
                          ),

                          const SizedBox(height: 15),

                          TextField(
                            controller: descriptionController,
                            minLines: 4,
                            maxLines: 20,
                            style: const TextStyle(
                              color: AppColors.primaryText,
                            ),
                            textInputAction: TextInputAction.newline,
                            decoration: InputDecoration(
                              fillColor: AppColors.inputFieldBgColor,
                              filled: true,
                              hint: Text(
                                "Enter Description (optional)",
                                style: TextStyle(
                                  color: AppColors.inputHintTextColor,
                                ),
                              ),
                              label: Text(
                                "DESCRIPTION",
                                style: TextStyle(
                                  color: AppColors.primaryText.withValues(
                                    alpha: 0.6,
                                  ),
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                  color: AppColors.taskCardBorderColor
                                      .withValues(alpha: 0.7),
                                  width: 1.0,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: AppColors.taskCardBorderColor,
                                  width: 2.0,
                                ),
                              ),
                              border: const OutlineInputBorder(),
                            ),
                          ),

                          const SizedBox(height: 25),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Expanded(
                                child: OutlinedButton.icon(
                                  icon: Icon(Icons.calendar_month_outlined),
                                  onPressed: () async {
                                    DateTime? tempDate = await showDatePicker(
                                      context: context,
                                      firstDate: DateTime(2000),
                                      lastDate: DateTime(3000),
                                      initialDate: selectedDate,
                                    );
                                    if (tempDate != null) {
                                      selectedDate = tempDate;
                                    }
                                    ;
                                    setBottomSheetState(() {});
                                  },
                                  label: Text(
                                    "${selectedDate.year}/${selectedDate.month}/${selectedDate.day}",
                                  ),
                                ),
                              ),

                              SizedBox(width: 15),

                              Expanded(
                                child: OutlinedButton.icon(
                                  icon: Icon(Icons.access_time),
                                  onPressed: () async {
                                    TimeOfDay? tempTime = await showTimePicker(
                                      context: context,
                                      initialTime: selectedTime,
                                    );
                                    if (tempTime != null) {
                                      selectedTime = tempTime;
                                    }
                                    ;
                                    setBottomSheetState(() {});
                                  },
                                  label: Text(
                                    "${selectedTime.hour}:${selectedTime.minute.toString().padLeft(2, '0')}",
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 25),

                          SizedBox(
                            width: double.infinity,
                            height: 45,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primaryBtnColor,
                              ),
                              onPressed: () {
                                String title = titleController.text;
                                String description = descriptionController.text;
                                if (title.trim().isEmpty) return;
                                listTask.add(
                                  ToDoModel(
                                    title: title,
                                    description:
                                        descriptionController.text.isEmpty
                                        ? null
                                        : description,
                                    dateTime: DateTime(selectedDate.year, selectedDate.month, selectedDate.day, selectedTime.hour, selectedTime.minute),
                                  ),
                                );
                                convertToDoModelToString();
                                setState(() {});
                                Navigator.pop(context);
                              },
                              child: Text(
                                "Add Task",
                                style: TextStyle(
                                  color: AppColors.primaryBtnTextColor,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
        child: Icon(Icons.add, color: AppColors.primaryBtnTextColor),
      ),
    );
  }
}
