<?php

namespace App\Http\Controllers;

use App\Models\Police;
use Illuminate\Http\Request;

class PoliceController extends Controller
{
    // عرض قائمة الحسابات
    public function index()
    {
        $police = Police::all();

        $total = $police->count();
        $active = $police->where('status', 'active')->count();
        $inactive = $police->where('status', 'inactive')->count();

        return view('admin.police.index', compact('police', 'total', 'active', 'inactive'));
    }

    // عرض صفحة إنشاء حساب جديد
    public function create()
    {
        return view('admin.police.create');
    }

    // حفظ الحساب الجديد في قاعدة البيانات
    public function store(Request $request)
    {
        $request->validate([
            'name' => 'required|string|max:255',
            'email' => 'required|email|unique:police,email',
            'password' => 'required|min:6',
            'status' => 'required|in:active,inactive',
        ]);

        Police::create([
            'name' => $request->name,
            'email' => $request->email,
            'password' => bcrypt($request->password),
            'status' => $request->status,
        ]);

        return redirect()->route('police.index')->with('success', 'Police account created successfully!');
    }

    // عرض صفحة تعديل حساب
    public function edit($id)
    {
        $officer = Police::findOrFail($id);
        return view('admin.police.edit', compact('officer'));
    }

    // تعديل بيانات الحساب
    public function update(Request $request, $id)
    {
        $officer = Police::findOrFail($id);

        $request->validate([
            'name' => 'required|string|max:255',
            'email' => 'required|email|unique:police,email,' . $officer->id,
            'password' => 'nullable|min:6',
            'status' => 'required|in:active,inactive',
        ]);

        $data = [
            'name' => $request->name,
            'email' => $request->email,
            'status' => $request->status,
        ];

        if ($request->filled('password')) {
            $data['password'] = bcrypt($request->password);
        }

        $officer->update($data);

        return redirect()->route('police.index')->with('success', 'Police account updated successfully!');
    }

    public function toggleStatus($id)
    {
        $officer = Police::findOrFail($id);
        $officer->status = $officer->status === 'active' ? 'inactive' : 'active';
        $officer->save();
    
        return redirect()->route('police.index')->with('success', 'Account status changed successfully!');
    }
    

    // حذف الحساب
    public function destroy($id)
    {
        $officer = Police::findOrFail($id);
        $officer->delete();

        return redirect()->route('police.index')->with('success', 'Police account deleted successfully!');
    }
}
