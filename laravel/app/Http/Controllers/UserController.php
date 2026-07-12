<?php

namespace App\Http\Controllers;

use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
class UserController extends Controller
{
    public function index()
    {
        return response()->json(User::all());
    }

    // Tambah User
    public function store(Request $request) {
        $user = User::create([
            'name' => $request->name,
            'email' => $request->email,
            'password' => Hash::make($request->password),
        ]);
        return response()->json(['message' => 'User berhasil ditambah!', 'data' => $user]);
    }

    // Update User
    public function update(Request $request, $id) {
        $user = User::find($id);
        if (!$user) return response()->json(['message' => 'User tidak ketemu'], 404);

        // Hanya update field yang dikirim
        if ($request->has('name')) {
            $user->name = $request->name;
        }

        if ($request->has('email')) {
            // Cek email sudah dipakai user lain
            $emailExists = User::where('email', $request->email)
                ->where('id', '!=', $id)
                ->exists();

            if ($emailExists) {
                return response()->json(['message' => 'Email sudah digunakan user lain'], 422);
            }

            $user->email = $request->email;
        }

        if ($request->has('password')) {
            $user->password = Hash::make($request->password);
        }

        $user->save();

        return response()->json(['message' => 'User berhasil diupdate!', 'data' => $user]);
    }

    // Hapus User
    public function destroy($id) {
        $user = User::find($id);
        if (!$user) return response()->json(['message' => 'User tidak ketemu'], 404);

        $user->delete();
        return response()->json(['message' => 'User berhasil dihapus']);
    }

    public function login(Request $request)
    {
        $user = User::where('email', $request->email)->first();

        if (!$user) {
            return response()->json([
                'success' => false,
                'message' => 'Email tidak ditemukan',
            ], 401);
        }

        if (!Hash::check($request->password, $user->password)) {
            return response()->json([
                'success' => false,
                'message' => 'Password salah',
            ], 401);
        }

        // Hapus token lama, buat Sanctum token baru
        $user->tokens()->delete();
        $token = $user->createToken('flutter-app')->plainTextToken;

        return response()->json([
            'success' => true,
            'message' => 'Login berhasil',
            'token'   => $token,
            'user'    => [
                'id'    => $user->id,
                'name'  => $user->name,
                'email' => $user->email,
            ],
        ]);
    }
}
