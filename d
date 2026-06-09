<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Notification Larp</title>
    <link rel="manifest" href="manifest.json">
    <style>
        body { font-family: -apple-system, sans-serif; text-align: center; padding: 50px 20px; background: #f4f4f9; }
        button { background: #0070ba; color: white; border: none; padding: 15px 30px; font-size: 18px; border-radius: 25px; cursor: pointer; font-weight: bold; margin-top: 20px; }
        .instructions { font-size: 14px; color: #666; margin-top: 30px; line-height: 1.5; }
    </style>
</head>
<body>

    <h2>Notification Simulator</h2>
    <p>Simulate a text alert on a 5-second delay.</p>
    
    <button id="notifyBtn">Simulate Alert (5s delay)</button>

    <div class="instructions">
        <p><strong>iPhone Steps:</strong><br>
        1. Tap the <strong>Share</strong> button in Safari.<br>
        2. Tap <strong>Add to Home Screen</strong>.<br>
        3. Open the app from your home screen and tap the button to allow notifications.</p>
    </div>

    <script>
        // Register the Service Worker required for iOS PWA background tasks
        if ('serviceWorker' in navigator) {
            navigator.serviceWorker.register('sw.js')
            .then(() => console.log("Service Worker Registered"));
        }

        document.getElementById('notifyBtn').addEventListener('click', async () => {
            // iOS strictly requires a user interaction (click) to ask for permission
            const permission = await Notification.requestPermission();
            
            if (permission === 'granted') {
                alert("Permission granted! Lock your screen or go to home screen now.");
                
                // Trigger a 5 second delay to let you lock your device
                setTimeout(() => {
                    navigator.serviceWorker.ready.then((registration) => {
                        registration.showNotification("PayPal", {
                            body: "mikaa sent you 100,00 €",
                            icon: "https://upload.wikimedia.org/wikipedia/commons/b/b5/PayPal_Keynote_Icon.png", // Use an official badge URL here
                            badge: "https://upload.wikimedia.org/wikipedia/commons/b/b5/PayPal_Keynote_Icon.png"
                        });
                    });
                }, 5000);
            } else {
                alert("Permission denied. Check iOS Settings.");
            }
        });
    </script>
</body>
</html>
