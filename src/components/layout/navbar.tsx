// NavBar component
import React from 'react';
import { Link } from 'react-router-dom';
const NavBar: React.FC = () => (
  <nav className="navbar">
    <Link to="/home">Home</Link>
    <Link to="/tracking">Tracking</Link>
    <Link to="/history">History</Link>
    <Link to="/settings">Settings</Link>
  </nav>
);
export default NavBar;
