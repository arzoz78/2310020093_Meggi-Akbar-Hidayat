<?php

namespace App\Http\Controllers;

use App\Models\Jadwalmatakuliah;
use Illuminate\Http\Request;

class JadwalmatakuliahController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        return Jadwalmatakuliah::all();
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $request->validate([
            'kd_mtk'    => 'required|string',
            'nidn'      => 'required|string',
            'semester'  => 'required|string',
            'prodi'     => 'required|string',
        ]);

        return Jadwalmatakuliah::create($request->all());
    }

    /**
     * Display the specified resource.
     */
    public function show(string $id)
    {
        return Jadwalmatakuliah::findOrFail($id);
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, string $id)
    {
        $jadwalmatakuliah = Jadwalmatakuliah::findOrFail($id);
        $request->validate([
            'kd_mtk'    => 'sometimes|required|string',
            'nidn'      => 'sometimes|required|string',
            'semester'  => 'sometimes|required|string',
            'prodi'  => 'sometimes|required|string',
        ]);

        $jadwalmatakuliah->update($request->all());
        return $jadwalmatakuliah;
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(string $id)
    {
        $jadwalmatakuliah = Jadwalmatakuliah::findOrFail($id);
        $jadwalmatakuliah->delete();
        return response()->noContent();
    }
}
