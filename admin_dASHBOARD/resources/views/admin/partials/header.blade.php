<nav class="app-header navbar navbar-expand bg-body fixed-top shadow-sm">
  <div class="container-fluid">
    <ul class="navbar-nav">
    <form action="{{ route('admin.logout') }}" method="POST" style="display:inline;">
    @csrf
    <button type="submit" class="btn btn-outline-danger btn-sm">
        <i class="bi bi-box-arrow-right"></i> Logout
    </button>
</form>

      <li class="nav-item">
      <a class="nav-link" data-lte-toggle="sidebar" href="#" role="button">
  <i class="bi bi-list"></i>
</a>

      </li>
      <li class="nav-item d-none d-md-block"><a href="#" class="nav-link">Home</a></li>
    </ul>
    <ul class="navbar-nav ms-auto">
      <li class="nav-item">
        <a class="nav-link" href="#"><i class="bi bi-bell-fill"></i></a>
      </li>
      <li class="nav-item dropdown user-menu">
        <a href="#" class="nav-link dropdown-toggle" data-bs-toggle="dropdown">
          <img src="{{ asset('dist/assets/img/user2-160x160.jpg') }}" class="user-image rounded-circle shadow" alt="User Image" />
          <span class="d-none d-md-inline">Admin</span>
        </a>
      </li>
    </ul>
  </div>
</nav>
