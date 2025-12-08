import 'package:app_abs/fitur/alamat%20pengiriman/models/address.dart';

class AddressRepository {
  List<Address> getAddress(){
    return const [
      Address(
        id: '1',
        label: 'Home',
        fullAddress: 'Bandung a',
        city: 'Bandung',
        state: 'BT',
        zipCode: '1234',
        isDefault: true,
        type: AddressType.home,
      ),
      Address(
        id: '2',
        label: 'Office',
        fullAddress: 'Jakarta Selatan',
        city: 'Jakarta',
        state: 'Jaksel',
        zipCode: '122134',
        type: AddressType.office,
      ),
    ];
  }

  Address? getDefaultAddress(){
    return getAddress().firstWhere(
      (address)=> address.isDefault,
      orElse: ()=>getAddress().first,
    );
  }
}