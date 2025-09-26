// -------------
// Telepharmacy Web App (script.js)
// -------------


// 1) Global variables and data structure
let chosenServices = []; // This will store any health services the user selects

// 2) Functions

/**
 * Displays an alert message and logs it to console.
 * @param {string} message - The message to display and log.
 */
function displayMessage(message) {
  alert(message);
  console.log(message);
}

/**
 * Updates the summary section based on user inputs.
 */
function updateSummary() {
  const name = document.getElementById('userName').value;
  const symptom = document.getElementById('symptomInput').value;
  const hasPrescription = document.getElementById('prescriptionCheck').checked;

  let requestInfo = `Hello, ${name || 'Guest'}! `; 
  // If user doesn't enter a name, display 'Guest'.

  // Use an if..else with a boolean to branch logic
  if (hasPrescription) {
    requestInfo += `We see you have a prescription already for your "${symptom}". `;
  } else {
    requestInfo += `We see you do not yet have a prescription for your "${symptom}". `;
  }

  // List chosen services
  if (chosenServices.length > 0) {
    requestInfo += `You have selected the following additional service(s): ${chosenServices.join(', ')}. `;
  } else {
    requestInfo += 'You have not selected any additional services yet. ';
  }

  // Insert text into the summary paragraph
  document.getElementById('requestInfo').textContent = requestInfo;
}

/**
 * Adds a new service from the dropdown to our chosenServices array.
 */
function addService() {
  const serviceDropdown = document.getElementById('servicesDropdown');
  const selectedService = serviceDropdown.value;

  // Add the service to our array
  chosenServices.push(selectedService);

  // Also display it in the <ul> on the page
  const servicesList = document.getElementById('servicesList');

  // Clear the list, then re-draw all items to avoid repeated code
  servicesList.innerHTML = '';

  for (let i = 0; i < chosenServices.length; i++) {
    let li = document.createElement('li');
    li.textContent = chosenServices[i];
    servicesList.appendChild(li);
  }

  displayMessage(`Service added: ${selectedService}`);
}

// 3) Event Listeners
document.getElementById('requestBtn').addEventListener('click', function() {
  // When user clicks request, update the summary
  updateSummary();
});

document.getElementById('addServiceBtn').addEventListener('click', function() {
  addService();
});

