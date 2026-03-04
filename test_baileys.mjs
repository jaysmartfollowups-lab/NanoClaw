import('@whiskeysockets/baileys')
    .then(() => console.log('BAILEYS_OK'))
    .catch(e => console.log('FAIL:', e.message));
