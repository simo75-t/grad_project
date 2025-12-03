@extends('admin.layout')

@section('title', 'Admin Dashboard')

@section('content')
<div class="app-content-header">
    <div class="container-fluid">
        <div class="row mb-2">
            <div class="col-sm-6">
                <h3 class="m-0">Admin Dashboard</h3>
            </div>
        </div>
    </div>
</div>

<div class="app-content">
    <div class="container-fluid">
        <div class="row">
            <div class="col-md-4">
                <div class="info-box">
                    <span class="info-box-icon text-bg-primary"><i class="bi bi-person-fill"></i></span>
                    <div class="info-box-content">
                        <span class="info-box-text">Total Police Accounts</span>
                        <span class="info-box-number">{{ $totalPolice ?? 0 }}</span>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="info-box">
                    <span class="info-box-icon text-bg-success"><i class="bi bi-check-circle"></i></span>
                    <div class="info-box-content">
                        <span class="info-box-text">Active Accounts</span>
                        <span class="info-box-number">{{ $activePolice ?? 0 }}</span>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="info-box">
                    <span class="info-box-icon text-bg-danger"><i class="bi bi-x-circle"></i></span>
                    <div class="info-box-content">
                        <span class="info-box-text">Inactive Accounts</span>
                        <span class="info-box-number">{{ $inactivePolice ?? 0 }}</span>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
@endsection
