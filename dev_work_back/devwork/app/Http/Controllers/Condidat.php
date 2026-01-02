<?php
namespace App\Http\Controllers\API;
use App\Http\Controllers\Controller;
use App\Models\condidat;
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
$condidat = condidat::all();
return response()->json([
"success" => true,
"message" => "condidat List",
"data" => $condidat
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
$condidat = condidat::create($input);
return response()->json([
"success" => true,
"message" => "condidat created successfully.",
"data" => $condidat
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
$condidat = condidat::find($id);
if (is_null($condidat)) {
return $this->sendError('condidat not found.');
}
return response()->json([
"success" => true,
"message" => "condidat retrieved successfully.",
"data" => $condidat
]);
}
/**
* Update the specified resource in storage.
*
* @param  \Illuminate\Http\Request  $request
* @param  int  $id
* @return \Illuminate\Http\Response
*/
public function update(Request $request, condidat $condidat)
{
$input = $request->all();
$validator = Validator::make($input, [
'name' => 'required',
'detail' => 'required'
]);
if($validator->fails()){
return $this->sendError('Validation Error.', $validator->errors());       
}
$condidat->name = $input['name'];
$condidat->detail = $input['detail'];
$condidat->save();
return response()->json([
"success" => true,
"message" => "condidat updated successfully.",
"data" => $condidat
]);
}
/**
* Remove the specified resource from storage.
*
* @param  int  $id
* @return \Illuminate\Http\Response
*/
public function destroy(condidat $condidat)
{
$condidat->delete();
return response()->json([
"success" => true,
"message" => "condidat deleted successfully.",
"data" => $condidat
]);
}
}