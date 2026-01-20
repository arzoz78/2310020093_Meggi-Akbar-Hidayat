<?php

namespace App\Http\Controllers;

use App\Models\Matakuliah;
use Illuminate\Http\Request;

class MatakuliahController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        return Matakuliah::all();
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $request->validate([
            'kd_mtk'    => 'required|string',
            'nama_mtk'  => 'required|string',
            'sks'   => 'required|string',
            'semester'  => 'required|string',
            'kategori'  => 'required|string',
        ]);

        return Matakuliah::create($request->all());
    }

    /**
     * Display the specified resource.
     */
    public function show(string $id)
    {
        return Matakuliah::findOrFail($id);
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, string $id)
    {
        $matakuliah = Matakuliah::findOrFail($id);
        $request->validate([
            'kd_mtk'    => 'sometimes|required|string',
            'nama_mtk'  => 'sometimes|required|string',
            'sks_mtk'   => 'sometimes|required|string',
            'semester'  => 'sometimes|required|string',
            'kategori'  => 'sometimes|required|string',
        ]);

        $matakuliah->update($request->all());
        return $matakuliah;
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(string $id)
    {
        $matakuliah = Matakuliah::findOrFail($id);
        $matakuliah->delete();
        return response()->noContent();
    }
}
