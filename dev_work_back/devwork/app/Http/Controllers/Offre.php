<?php
namespace App\Http\Controllers\API;
use App\Http\Controllers\Controller;
use App\Models\offre;
use Illuminate\Http\Request;
use Validator;
class ProductController extends Controller
{
/**
* Display a listing of the resource.
*
* @return \Illuminate\Http\Response
*/
public function index()
{
$offre = offre::all();
return response()->json([
"success" => true,
"message" => "offre List",
"data" => $offre
]);
}
/**
* Store a newly created resource in storage.
*
* @param  \Illuminate\Http\Request  $request
* @return \Illuminate\Http\Response
*/
public function store(Request $request)
{
$input = $request->all();
$validator = Validator::make($input, [
'name' => 'required',
'detail' => 'required'
]);
if($validator->fails()){
return $this->sendError('Validation Error.', $validator->errors());       
}
$product = offre::create($input);
return response()->json([
"success" => true,
"message" => "offre created successfully.",
"data" => $offre
]);
} 
/**
* Display the specified resource.
*
* @param  int  $id
* @return \Illuminate\Http\Response
*/
public function show($id)
{
$offre = offre::find($id);
if (is_null($offre)) {
return $this->sendError('Product not found.');
}
return response()->json([
"success" => true,
"message" => "offre retrieved successfully.",
"data" => $offre
]);
}
/**
* Update the specified resource in storage.
*
* @param  \Illuminate\Http\Request  $request
* @param  int  $id
* @return \Illuminate\Http\Response
*/
public function update(Request $request, offre $offre)
{
$input = $request->all();
$validator = Validator::make($input, [
'name' => 'required',
'detail' => 'required'
]);
if($validator->fails()){
return $this->sendError('Validation Error.', $validator->errors());       
}
$offre->name = $input['name'];
$offre->detail = $input['detail'];
$offre->save();
return response()->json([
"success" => true,
"message" => "offre updated successfully.",
"data" => $offre
]);
}
/**
* Remove the specified resource from storage.
*
* @param  int  $id
* @return \Illuminate\Http\Response
*/
public function destroy(offre $offre)
{
$offre->delete();
return response()->json([
"success" => true,
"message" => "offre deleted successfully.",
"data" => $offre
]);
}
}