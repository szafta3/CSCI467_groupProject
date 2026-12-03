// Objective: Display the options that would send the user to different parts of the website.
//      26-12-03, 3:09pm: Presently more of a "we didn't forget this part" than the final 
//      presentation.

import { useState } from 'react'
import './HeaderMenu.css'

function HeaderMenu() {
    return (
        <>
            <section id="headerMenu">
                <ul id="headerMenuList">
                    <button id="headerMenuElement">Login</button>
                    <button id="headerMenuElement">Sales Portal</button>
                    <button id="headerMenuElement">Review Finalized Quotes</button>
                    <button id="headerMenuElement">Review Sanctioned Quotes</button>
                    <button id="headerMenuElement">Admin</button>
                </ul>
            </section>
        </>
    )
}

export default HeaderMenu
