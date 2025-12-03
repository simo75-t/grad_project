@extends('admin.layout')

@section('title', 'Edit Police Account')

@section('content')
<div class="container mt-4">
    <h3>Edit Police Account</h3>

    {{-- عرض الأخطاء إن وجدت --}}
    @if ($errors->any())
        <div class="alert alert-danger">
            <ul class="mb-0">
                @foreach ($errors->all() as $error)
                    <li>{{ $error }}</li>
                @endforeach
            </ul>
        </div>
    @endif

    <form action="{{ route('police.update', $officer->id) }}" method="POST">
        @csrf
        {{-- ملاحظة: نحن نستخدم POST حسب ما عرفنا بالـ routes --}}
        <div class="mb-3">
            <label class="form-label">Officer Name</label>
            <input type="text" name="name" class="form-control" value="{{ $officer->name }}" required>
        </div>
        <div class="mb-3">
            <label class="form-label">Email</label>
            <input type="email" name="email" class="form-control" placeholder="Enter officer email" required>
        </div>

        <div class="mb-3">
    <label class="form-label">Status</label>
    <select name="status" class="form-select" required>
        <option value="active">Active</option>
        <option value="inactive">Inactive</option>
    </select>
</div>


        <button type="submit" class="btn btn-primary">Update</button>
        <a href="{{ route('police.index') }}" class="btn btn-secondary">Cancel</a>
    </form>
</div>
@endsection
