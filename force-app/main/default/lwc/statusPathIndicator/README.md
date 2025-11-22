# Status Path Indicator

A configurable Lightning Web Component that displays a visual progress tracker for any Salesforce record with a picklist field. Similar to a pizza delivery tracker, this component shows stages as circles connected by lines, indicating which stages are completed, current, and upcoming.

## Features

- **Flexible Configuration**: Works with any object and picklist field
- **Dual Orientation**: Supports both horizontal and vertical layouts
- **Responsive Design**: Automatically adapts to mobile devices
- **Customizable Colors**: Configure colors for completed, current, and upcoming stages
- **Visual Indicators**:
  - Checkmarks for completed stages
  - Numbers for upcoming stages
  - Highlighted circle for current stage
  - Connecting lines showing progress

## Installation

Deploy the component to your Salesforce org using your preferred deployment method (VS Code, Salesforce CLI, or change sets).

## Configuration

### Adding to Record Pages

1. Navigate to a record page (e.g., Opportunity, Lead, Case)
2. Click the gear icon and select **Edit Page**
3. Find **Status Path Indicator** in the component list
4. Drag it onto your page
5. Configure the component properties:

### Configuration Properties

| Property | Type | Required | Default | Description |
|----------|------|----------|---------|-------------|
| **Field API Name** | String | Yes | - | API name of the picklist field (e.g., `StageName`, `Status`) |
| **Orientation** | Picklist | No | horizontal | Layout direction: `horizontal` or `vertical` |
| **Show Labels** | Boolean | No | true | Display stage labels below/beside circles |
| **Completed Color** | String | No | #2e844a | Hex color for completed stages (green) |
| **Current Color** | String | No | #0176d3 | Hex color for current stage (blue) |
| **Upcoming Color** | String | No | #c9c9c9 | Hex color for upcoming stages (gray) |

## Usage Examples

### Opportunity Stage Tracker

**Configuration:**
- Field API Name: `StageName`
- Orientation: `horizontal`
- Show Labels: `true`

This displays the opportunity stages (Prospecting → Qualification → Proposal → Negotiation → Closed Won) with visual progress.

### Case Status Tracker

**Configuration:**
- Field API Name: `Status`
- Orientation: `vertical`
- Show Labels: `true`

Shows case progression through statuses in a vertical layout.

### Lead Status Tracker

**Configuration:**
- Field API Name: `Status`
- Orientation: `horizontal`
- Show Labels: `true`

Tracks lead status from New → Working → Qualified → Converted.

### Custom Object with Custom Picklist

**Configuration:**
- Field API Name: `Project_Phase__c` (your custom field)
- Orientation: `horizontal`
- Show Labels: `true`

Works with any custom picklist field on custom objects.

## Visual States

### Completed Stages
- Green circle with checkmark
- Green label text
- Green connecting line

### Current Stage
- Blue circle with number
- Blue label text (bold)
- Blue glow effect
- Connecting line is half green (completed) and half gray (upcoming)

### Upcoming Stages
- Gray circle with number
- Gray label text
- Gray connecting line

## Responsive Behavior

On mobile devices (screens < 768px), horizontal layouts automatically convert to vertical orientation for better usability.

## Technical Details

### Files

- `statusPathIndicator.html` - Component template
- `statusPathIndicator.js` - Component logic
- `statusPathIndicator.css` - Styling
- `statusPathIndicator.js-meta.xml` - Component metadata
- `StatusPathController.cls` - Apex controller for picklist values
- `StatusPathControllerTest.cls` - Test class (100% coverage)

### Supported Objects

The component works with any standard or custom object that has picklist fields, including:
- Account
- Case
- Contact
- Lead
- Opportunity
- Contract
- Order
- Task
- Custom Objects

## Best Practices

1. **Field Selection**: Choose picklist fields that represent a linear progression of stages
2. **Label Visibility**: For narrow spaces, consider hiding labels (`Show Labels: false`)
3. **Color Customization**: Use colors that match your org's branding
4. **Orientation**:
   - Use `horizontal` for wide sections (top/bottom of page)
   - Use `vertical` for narrow sidebars

## Troubleshooting

### Component shows error message
- Verify the Field API Name is correct and spelled exactly as it appears in Setup
- Ensure the field is a picklist type (not text, number, etc.)
- Check that the object has the specified field

### Stages not displaying correctly
- Refresh the page to reload picklist values
- Verify the record has a value in the picklist field
- Check that picklist values are active (inactive values are not shown)

### Colors not applying
- Ensure hex color codes include the `#` symbol (e.g., `#2e844a`)
- Use 6-digit hex codes for best compatibility

## Examples in Action

```
Horizontal Layout:
[✓] ━━━ [✓] ━━━ [●] ─── [ ] ─── [ ]
New    Working Current Qualified Converted

Vertical Layout:
[✓] New
 ┃
[✓] Working
 ┃
[●] Current
 ┃
[ ] Qualified
 ┃
[ ] Converted
```

## Support

For issues or feature requests, please refer to the project repository.
