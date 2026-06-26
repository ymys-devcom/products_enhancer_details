// Reference external variables with curly brackets or using JS variables
//  const name = {{ current_user.firstName || 'world' }}

//  return 'Hello ' + name

switch ({{currentProduct.value.status}}) {
  case "new": return {{theme.info}};
  case "processing":  return {{theme.highlight}};
  case "gettingmore": return {{theme.highlight}};
  case "processed":   return {{theme.success}};
  case "canceled":   return "#EFEFEF";
  case "completed":  return "#A7FFD1";
  case "approved":   return "#32A1B3";
  case "cancelation started":  "#E8DADA60";
  case "cancelation failed":   return {{theme.danger}};
  case "import failed":   return {{theme.danger}};
  case "failed":   return {{theme.danger}};
  default: return {{theme.automatic}};
}