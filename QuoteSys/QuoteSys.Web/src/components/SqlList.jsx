// Objective: Prove that we can fetch() and display content from an SQL Server.

import { useState } from 'react'
import './SqlList.css'

function SqlList() {
    return (
        <>
            <section id="SqlListSection">
                <h3>SQL List:</h3>
                <ul id="SqlList">
                    <li id="SqlListElement">List element 1</li>
                    <li id="SqlListElement">List element 2</li>
                    <li id="SqlListElement">List element 3</li>
                </ul>
            </section>
        </>
    )
}

export default SqlList
