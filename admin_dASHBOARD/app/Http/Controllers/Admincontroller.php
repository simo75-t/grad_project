<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;

class AdminController extends Controller
{
    public function showLogin()
    {
        return view('admin.login');
    }

    public function login(Request $request)
    {
        // تسجيل دخول تجريبي (دون تحقق)
        session(['admin_logged_in' => true]);
    
        // إعادة التوجيه إلى صفحة إدارة الشرطة
        return redirect('/admin/police')->with('success', 'Welcome, Admin!');
    }
    

    public function logout()
{
    session()->forget('admin_logged_in');
    return redirect('/admin/login')->with('success', 'You have been logged out.');
}


    public function dashboard()
    {
        if (!session('admin_logged_in')) {
            return redirect()->route('admin.login')->withErrors(['login' => 'Please log in first.']);
        }

        return view('admin.dashboard');
    }
}
