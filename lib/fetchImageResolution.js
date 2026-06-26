async function getResolution(url) {
  return new Promise((resolve) => {
    const img = new Image();
    img.src = url;
    img.onload = () => resolve({ url, width: img.width, height: img.height });
    img.onerror = () => resolve({ url, width: "N/A", height: "N/A" });
  });
}

return getResolution(myDynamicUrlVariable); // Pass param dynamically

