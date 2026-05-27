enum UserRole {
  student('学生'),
  teacher('教师'),
  admin('管理员');

  const UserRole(this.label);

  final String label;
}
