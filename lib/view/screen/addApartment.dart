import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_project/controller/addApartment_controller.dart';
import 'package:flutter_application_project/view/widgets/add_apartment_shortcut/apartment_image_picker.dart';
import 'package:flutter_application_project/view/widgets/add_apartment_shortcut/apartment_selectors.dart';
import 'package:get/get.dart';

class AddApartmentScreen extends GetView<AddApartmentController> {
  const AddApartmentScreen({super.key});
  final bedsOptions = const {
    "1": "1",
    "2": "2",
    "3": "3",
    "4+": "4_or_more",
  };
  final roomsOptions = const {
    "1": "1",
    "2": "2",
    "3": "3",
    "4+": "4_or_more",
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("27".tr),
        automaticallyImplyLeading:
            false, // هذا السطر هو المسؤول عن إخفاء سهم العودة
        //  backgroundColor: Colors.white,
        //foregroundColor: Colors.black,
        elevation: 0,
      ),
      //  backgroundColor: Colors.white,
      body: Form(
        key: controller.formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const SizedBox(height: 10),
            Text("36".tr, style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            // 1. قسم الصور مع مراقبة طول القائمة
            Obx(() {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ApartmentImagePicker.buildImageList(
                    images: controller.images,
                    picker: controller.picker,
                    onUpdate: () => controller.images.refresh(),
                  ),
                  const SizedBox(height: 20),
                  Text("${"37".tr} : ${controller.images.length}"),
                ],
              );
            }),
            const SizedBox(height: 20),
            // 2. Dropdowns للمحافظة والمدينة
            Obx(() => ApartmentSelectors.buildDropdown(
                  value: controller.selectedGovernorate.value,
                  hint: "38".tr,
                  items: controller.locations.keys.toList(),
                  onChanged: (v) {
                    controller.selectedGovernorate.value = v;
                    controller.selectedCity.value = null;
                  },
                  validator: (v) => v == null ? "required" : null,
                )),
            Obx(() => controller.selectedGovernorate.value != null
                ? ApartmentSelectors.buildDropdown(
                    value: controller.selectedCity.value,
                    hint: "39".tr,
                    items: controller
                        .locations[controller.selectedGovernorate.value]!,
                    onChanged: (v) => controller.selectedCity.value = v,
                    validator: (v) => v == null ? "required" : null,
                  )
                : const SizedBox.shrink()),
            const SizedBox(height: 27),
            // 3. حقول النصوص (لا تحتاج Obx لأنها تستخدم TextEditingController)
            TextFormField(
              controller: controller.addressController,
              decoration: InputDecoration(labelText: "40".tr),
              validator: (v) => (v == null || v.isEmpty) ? "required" : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: controller.areaController,
              decoration: InputDecoration(labelText: "41".tr),
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*'))
              ],
              validator: (v) => (v == null || v.isEmpty) ? "42".tr : null,
            ),
            const SizedBox(height: 28),
            // 4. خيارات الاختيار (Beds, Rooms, Floor)
            Obx(() => ApartmentSelectors.buildSelectionRow(
                  title: "43".tr,
                  options: bedsOptions.keys.toList(), // labels فقط
                  currentValue: bedsOptions.entries
                      .firstWhere((e) => e.value == controller.beds.value,
                          orElse: () => const MapEntry("1", "1"))
                      .key,
                  onSelect: (label) {
                    controller.beds.value = bedsOptions[label]!;
                  },
                )),

            Obx(() => ApartmentSelectors.buildSelectionRow(
                  title: "44".tr,
                  options: roomsOptions.keys.toList(),
                  currentValue: roomsOptions.entries
                      .firstWhere((e) => e.value == controller.rooms.value,
                          orElse: () => const MapEntry("1", "1"))
                      .key,
                  onSelect: (label) {
                    controller.rooms.value = roomsOptions[label]!;
                  },
                )),
            Obx(() => ApartmentSelectors.buildSelectionRow(
                  title: "45".tr,
                  options: ["46".tr, "47".tr, "48".tr, "49".tr, "50".tr],
                  currentValue: controller.floorLabel.value,
                  onSelect: (v) {
                    const floorMap = {
                      "46": "Ground",
                      "47": "1",
                      "48": "2",
                      "49": "3",
                      "50": "4",
                    };

                    controller.floorLabel.value = v;
                    controller.floor.value =
                        floorMap[v]!; // ⬅️ القيمة الصحيحة للباك إند
                  },
                )),

            // 5. المفاتيح والتشطيبات
            Obx(() => ApartmentSelectors.buildSwitch(
                  title: "51".tr, // The apartment is furnished
                  value: controller.isFurnished.value == 'yes',
                  onChanged: (v) {
                    controller.isFurnished.value = v ? 'yes' : 'no';
                  },
                )),
            Obx(() => controller.isFurnished.value == 'yes'
                ? ApartmentSelectors.buildSelectionRow(
                    title: "52".tr, // Type of brushes
                    options: ["old", "not_bad", "high_quality"],
                    currentValue: controller.furnitureType.value,
                    onSelect: (v) => controller.furnitureType.value = v,
                  )
                : const SizedBox.shrink()),

            Obx(() => ApartmentSelectors.buildSelectionRow(
                  title: "56".tr,
                  options: ["old", "not_bad", "super_deluxe"],
                  currentValue: controller.finishing.value,
                  onSelect: (v) => controller.finishing.value = v,
                )),
            // 6. Checkboxes
            Obx(() => ApartmentSelectors.buildCheckBox(
                  title: "60".tr,
                  value: controller.hasBalcony.value == 'yes',
                  onChanged: (v) {
                    controller.hasBalcony.value = v! ? 'yes' : 'no';
                  },
                )),

            Obx(() => ApartmentSelectors.buildCheckBox(
                  title: "70".tr,
                  value: controller.hasAC.value == 'yes',
                  onChanged: (v) {
                    controller.hasAC.value = v! ? 'yes' : 'no';
                  },
                )),

            Obx(() => ApartmentSelectors.buildCheckBox(
                  title: "61".tr,
                  value: controller.hasParking.value == 'yes',
                  onChanged: (v) {
                    controller.hasParking.value = v! ? 'yes' : 'no';
                  },
                )),

            Obx(() => ApartmentSelectors.buildCheckBox(
                  title: "62".tr,
                  value: controller.hasGarden.value == 'yes',
                  onChanged: (v) {
                    controller.hasGarden.value = v! ? 'yes' : 'no';
                  },
                )),

            Obx(() => ApartmentSelectors.buildCheckBox(
                  title: "63".tr,
                  value: controller.hasSolar.value == 'yes',
                  onChanged: (v) {
                    controller.hasSolar.value = v! ? 'yes' : 'no';
                  },
                )),

            const SizedBox(height: 10),
            // 7. السعر الوصف
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                // ignore: deprecated_member_use
                color: Colors.green[50]!.withOpacity(0.5),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.green[100]!),
              ),
              child: TextFormField(
                controller: controller.priceController,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*'))
                ],
                decoration: InputDecoration(
                  icon: Icon(Icons.attach_money, color: Colors.green[700]),
                  labelText: "64".tr,
                  suffixText: "65".tr,
                  border: InputBorder.none,
                ),
                validator: (v) => (v == null || v.isEmpty) ? "66".tr : null,
              ),
            ),
            const SizedBox(height: 30),
            Row(
              children: [
                Expanded(
                  child: Obx(() => ElevatedButton(
                        onPressed: controller.isLoading.value
                            ? null // تعطيل الزر أثناء الرفع
                            : () => controller.submitData(),
                        style: ElevatedButton.styleFrom(
                            backgroundColor:
                                const Color.fromARGB(255, 82, 221, 87)),
                        child: controller.isLoading.value
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                    color: Colors.white, strokeWidth: 2))
                            : Text("68".tr),
                      )),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      controller.resetAllFields();
                      Get.offAllNamed("/MainPage");
                    },
                    child: Text("69".tr),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
