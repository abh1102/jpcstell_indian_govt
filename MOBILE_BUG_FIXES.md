# Mobile application issue checklist

Source: Mobile_App_Issues_17122026.docx

## Implemented locally

- [x] 1. Allow shared header text to wrap and remove mobile-number login.
- [x] 2. Make registration business fields conditional and remove address and document inputs.
- [x] 2.1. Add an optional State dropdown.
- [x] 3. Keep Key Indicators and View All within the header.
- [x] 4. Rename News to Updates.
- [x] 4.1. Remove update images and open PDF links externally.
- [x] 5. Remove report category tabs.

## Implemented with live verification pending

- [ ] 6. Request the user-scoped report list directly. Production returned HTTP 500 with a null-date comparison error for the tested account. Backend repair and server-side entitlement enforcement remain necessary.
- [ ] 7. Place View Archived Reports after active plans and display archived plans in a dialog. Confirm ordering against the live website.
- [ ] 8. Add purpose, role, subscription dates, State selection and field validation. Confirm profile field names and website validation rules.
- [ ] 8.1. Add document upload and download controls. Confirm multipart field names and document URLs with the live API.
- [ ] 9. Align support categories and description with the website, and add an optional attachment. Confirm API acceptance.
- [ ] 10. Open ticket conversations and submit replies. Confirm ticket detail and reply endpoints against the live API.

## Verification

Flutter tests passed (5 tests). Dart analysis reported no errors, with existing lint warnings and informational findings. Live authenticated website and device verification remains outstanding.
