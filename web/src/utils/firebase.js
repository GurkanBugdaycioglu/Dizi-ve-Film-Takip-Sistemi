import { collection, addDoc } from "https://www.gstatic.com/firebasejs/10.12.0/firebase-firestore.js";

await addDoc(collection(db, "watchlist"), {
  userId: auth.currentUser.uid,
  movie: "Inception",
  addedAt: Date.now()
});

import { createUserWithEmailAndPassword } from "https://www.gstatic.com/firebasejs/10.12.0/firebase-auth.js";

await createUserWithEmailAndPassword(auth, email, password);