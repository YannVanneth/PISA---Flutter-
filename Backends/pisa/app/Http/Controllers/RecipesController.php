<?php

namespace App\Http\Controllers;

use App\Models\RecipesModel;
use Illuminate\Container\Attributes\DB;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Validation\ValidationException;

class RecipesController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index() : JsonResponse
    {
        return response()->json(RecipesModel::all());
    }

    /**
     * Store a newly created resource in storage.
     */
    public function create(Request $request) : JsonResponse
    {
        try {

            $validatedData = $request->validate([
                'recipes_title_km' => 'string|required|max:255',
                'recipes_title_en' => 'string|required|max:255',
                'recipes_description_km' => 'nullable|string',
                'recipes_description_en' => 'nullable|string',
                'recipes_image' => 'nullable|string|max:255',
                'recipes_created_by' => 'nullable|string|max:255',
                'view_counts' => 'integer|required',
                'durations' => 'integer|required',
                'files' => 'nullable|array',
                'files.*' => 'file|mimes:jpeg,png,jpg,gif,svg',
            ]);

            $fileData = [];

            if ($request->hasFile('files'))
            {
                $files = $request->file('files');

                foreach ($files as $file)
                {
                    $fileName = time() . '_' . $file->getClientOriginalName();
                    $file->storeAs('uploads', $fileName, 'public');

                    $fileData[] = [
                        'name' => $fileName,
                        'size' => $file->getSize(),
                        'mime' => $file->getMimeType(),
                    ];
                }

                $validatedData['files'] = $fileData;
                # insert to database
                RecipesModel::created($validatedData);

                return response()->json([
                    'data' => $validatedData,
                ], 200);
            }

            # insert to database
            RecipesModel::created($validatedData);

            return response()->json($validatedData, 200);

        } catch (ValidationException $exception) {
            return response()->json([
                'message' => $exception->getMessage(),
                'errors' => $exception->errors()
            ], 422);
        } catch (\Exception $e) {
            return response()->json([
                'message' => 'An error occurred: ' . $e->getMessage()
            ], 500);
        }
    }

    /**
     * Display the specified resource.
     */
    public function show(string $id) : JsonResponse
    {
        return response()->json(RecipesModel::query()->where('recipes_id', $id)->first());
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, string $id) : JsonResponse
    {
        try{
            $validatedData = $request->validate([
                'recipes_title_km' => 'string|max:255',
                'recipes_title_en' => 'string|max:255',
                'recipes_description_km' => 'string',
                'recipes_description_en' => 'string',
                'recipes_image' => 'string|max:255',
                'recipes_created_by' => 'string|max:255',
                'view_counts' => 'integer',
                'durations' => 'integer',
                'files' => 'array|file|mimes:jpeg,png,jpg,gif,svg',
            ]);

            $fileData = [];

            if ($request->hasFile('files'))
            {
                $files = $request->file('files');

                foreach ($files as $file)
                {
                    $fileName = time() . '_' . $file->getClientOriginalName();
                    $file->storeAs('uploads', $fileName, 'public');

                    $fileData[] = [
                        'name' => $fileName,
                        'size' => $file->getSize(),
                        'mime' => $file->getMimeType(),
                    ];
                }

                $validatedData['files'] = $fileData;

                RecipesModel::query()->find($id)->update($validatedData);
            }
            else{
                RecipesModel::query()->find($id)->update($validatedData);
            }

            return response()->json(
                ["message" => "Recipes updated successfully"]
            );
        }catch (ValidationException $exception){
            return response()->json([
              'message' => $exception->getMessage(),
            ]);
        }
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(string $id) : JsonResponse
    {
        RecipesModel::query()->find($id)->delete();

        return response()->json(
            ["message" => "Recipes updated successfully"]
        );
    }
}
