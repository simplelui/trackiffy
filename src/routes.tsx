// Routing configuration
import React from 'react';
import { Routes, Route } from 'react-router-dom';
import Home from './pages/home';
import Tracking from './pages/tracking';
import History from './pages/history';
import Settings from './pages/settings';
import Login from './pages/login';
import SignUp from './pages/signup';
import Landing from './pages/landing';
const AppRoutes: React.FC = () => (
  <Routes>
    <Route path="/" element={<Landing />} />
    <Route path="/home" element={<Home />} />
    <Route path="/tracking" element={<Tracking />} />
    <Route path="/history" element={<History />} />
    <Route path="/settings" element={<Settings />} />
    <Route path="/login" element={<Login />} />
    <Route path="/signup" element={<SignUp />} />
  </Routes>
);
export default AppRoutes;
