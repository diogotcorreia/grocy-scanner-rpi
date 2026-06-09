use barcode_scanner::{BarcodeScanner, Error};

fn main() -> Result<(), Error> {
    let mut scanner =
        BarcodeScanner::open("/dev/input/by-id/usb-USB_Adapter_USB_Device-event-kbd")?;
    loop {
        let barcode = scanner.read()?;
        println!("{}", barcode);
    }
}
