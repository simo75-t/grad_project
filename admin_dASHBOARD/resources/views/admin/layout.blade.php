<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>@yield('title', 'Admin Dashboard')</title>

  <!-- Bootstrap & AdminLTE -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" href="{{ asset('dist/css/adminlte.css') }}">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
</head>

<body class="layout-fixed sidebar-expand-lg sidebar-open bg-body-tertiary">

  <div class="app-wrapper">
    
    {{-- ✅ Header --}}
    @include('admin.partials.header')

    {{-- ✅ Sidebar --}}
    @include('admin.partials.sidebar')

    {{-- ✅ Main Content --}}
    <main class="app-main">
      <div class="app-content">
        @yield('content')
      </div>
    </main>

    {{-- ✅ Footer --}}
    @include('admin.partials.footer')

  </div>

  <!-- Scripts -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
  <script src="{{ asset('dist/js/adminlte.js') }}"></script>
  @yield('scripts')
</body>
</html>
