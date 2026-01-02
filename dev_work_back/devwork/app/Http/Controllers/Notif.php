<?php
namespace App\Http\Controllers\API;
use App\Http\Controllers\Controller;
use App\Models\notif;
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
$notif = notif::all();
return response()->json([
"success" => true,
"message" => "Product List",
"data" => $notif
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
$notif = notif::create($input);
return response()->json([
"success" => true,
"message" => "notification created successfully.",
"data" => $notif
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
$notif = notif::find($id);
if (is_null($notif)) {
return $this->sendError('notification not found.');
}
return response()->json([
"success" => true,
"message" => "notification retrieved successfully.",
"data" => $notif
]);
}
/**
* Update the specified resource in storage.
*
* @param  \Illuminate\Http\Request  $request
* @param  int  $id
* @return \Illuminate\Http\Response
*/
public function update(Request $request, notif $notif)
{
$input = $request->all();
$validator = Validator::make($input, [
'name' => 'required',
'detail' => 'required'
]);
if($validator->fails()){
return $this->sendError('Validation Error.', $validator->errors());       
}
$notif->name = $input['name'];
$notif->detail = $input['detail'];
$notif->save();
return response()->json([
"success" => true,
"message" => "notification updated successfully.",
"data" => $notif
]);
}
/**
* Remove the specified resource from storage.
*
* @param  int  $id
* @return \Illuminate\Http\Response
*/
public function destroy(notif $notif )
{
$notif->delete();
return response()->json([
"success" => true,
"message" => "notification deleted successfully.",
"data" => $notif
]);
}
}