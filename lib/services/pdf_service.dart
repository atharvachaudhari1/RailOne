import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../models/ticket.dart';
import '../utils/constants.dart';
import '../utils/helper.dart';

class PdfService {
  Future<void> generateTicketPdf(Ticket ticket) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Container(
                width: double.infinity,
                padding: const pw.EdgeInsets.all(20),
                decoration: pw.BoxDecoration(
                  color: PdfColor.fromHex('#1565C0'),
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.center,
                  children: [
                    pw.Text(
                      AppConstants.appFullName,
                      style: pw.TextStyle(
                        color: PdfColors.white,
                        fontSize: 20,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    pw.SizedBox(height: 5),
                    pw.Text(
                      AppConstants.sampleDisclaimer,
                      style: pw.TextStyle(
                        color: PdfColors.red,
                        fontSize: 12,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              pw.SizedBox(height: 20),
              pw.Container(
                width: double.infinity,
                padding: const pw.EdgeInsets.all(15),
                decoration: pw.BoxDecoration(
                  border: pw.Border.all(color: PdfColors.grey300),
                  borderRadius: pw.BorderRadius.circular(8),
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    _buildPdfRow('Ticket Number', ticket.ticketNumber),
                    _buildPdfRow('Journey ID', ticket.journeyId),
                    _buildPdfRow('From', ticket.sourceStation),
                    _buildPdfRow('To', ticket.destinationStation),
                    _buildPdfRow('Journey Type', ticket.journeyType),
                    _buildPdfRow('Travel Class', AppHelper.getTravelClassLabel(ticket.travelClass)),
                    _buildPdfRow('Passengers', '${ticket.adults} Adults, ${ticket.children} Children, ${ticket.seniorCitizens} Seniors'),
                    _buildPdfRow('Distance', '${ticket.distance} km'),
                    _buildPdfRow('Fare', '₹${ticket.fare}'),
                    _buildPdfRow('Booking Date', AppHelper.formatDate(ticket.bookingDate)),
                    _buildPdfRow('Booking Time', AppHelper.formatTime(ticket.bookingTime)),
                    _buildPdfRow('Valid Until', AppHelper.formatTime(ticket.ticketExpiry)),
                  ],
                ),
              ),
              pw.SizedBox(height: 20),
              pw.Center(
                child: pw.Text(
                  AppConstants.sampleDisclaimer,
                  style: pw.TextStyle(
                    color: PdfColors.red,
                    fontSize: 14,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );

    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdf.save(),
      name: 'PRTG_Ticket_${ticket.ticketNumber}',
    );
  }

  pw.Widget _buildPdfRow(String label, String value) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 4),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(
            label,
            style: pw.TextStyle(
              fontWeight: pw.FontWeight.bold,
              fontSize: 11,
            ),
          ),
          pw.Text(
            value,
            style: const pw.TextStyle(fontSize: 11),
          ),
        ],
      ),
    );
  }
}
