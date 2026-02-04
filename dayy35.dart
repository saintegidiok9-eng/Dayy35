class Patient {
  final String name;
  final int ticketNumber;

  Patient(this.name, this.ticketNumber);
}

class QueueSystem {
  final List<Patient> _waiting = [];
  int _nextTicket = 1;

  Patient addPatient(String name) {
    Patient patient = Patient(name, _nextTicket++);
    _waiting.add(patient);
    return patient;
  }

  Patient? callNext() {
    if (_waiting.isEmpty) {
      return null;
    }
    return _waiting.removeAt(0);
  }

  void printQueue() {
    for (var patient in _waiting) {
      print("Ticket ${patient.ticketNumber}: ${patient.name}");
    }
  }
}

void main() {
  QueueSystem clinic = QueueSystem();

  clinic.addPatient("Ama");
  clinic.addPatient("Kojo");
  clinic.addPatient("Yaw");

  clinic.printQueue();

  Patient? current = clinic.callNext();

    if (current != null) {
    print("Now serving: ${current.name}");
  }

  clinic.printQueue();
}