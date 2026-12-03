// Objective: Gather all components of the page into the <body> of the <html> document.

import { useState } from 'react'
import './App.css'
import HeaderMenu from "./components/HeaderMenu.jsx";
import SqlList from "./components/SqlList.jsx";

function App() {
  return (
    <>
      <HeaderMenu />
      <SqlList />
    </>
  )
}

export default App
