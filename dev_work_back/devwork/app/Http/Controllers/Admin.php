<?php
namespace App\Http\AdminControllers;
use App\Models\Admin;
use Illuminate\Http\Request;
use App\Http\Controllers\Controller;
use Validator;
class AdminController extends Controller
{
/**
*
* @return \Illuminate\Http\Response
*/
public function index()
{
$admin = Admin::all();
return response()->json([
"success" => true,
"message" => "admin List",
"data" => $admin
]);
}
/**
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
$admin = Admin::create($input);
return response()->json([
"success" => true,
"message" => "admin created successfully.",
"data" => $admin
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
$admin = Admin::find($id);
if (is_null($admin)) {
return $this->sendError('admin not found.');
}
return response()->json([
"success" => true,
"message" => "admin retrieved successfully.",
"data" => $admin
]);
}
/**
* Update the specified resource in storage.
*
* @param  \Illuminate\Http\Request  $request
* @param  int  $id
* @return \Illuminate\Http\Response
*/
public function update(Request $request, Admin $admin)
{
$input = $request->all();
$validator = Validator::make($input, [
'name' => 'required',
'detail' => 'required'
]);
if($validator->fails()){
return $this->sendError('Validation Error.', $validator->errors());       
}
$admin->name = $input['name'];
$admin->detail = $input['detail'];
$admin->save();
return response()->json([
"success" => true,
"message" => "admin updated successfully.",
"data" => $admin
]);
}
/**
* Remove the specified resource from storage.
*
* @param  int  $id
* @return \Illuminate\Http\Response
*/
public function destroy(Admin $admin)
{
$admin->delete();
return response()->json([
"success" => true,
"message" => "admin deleted successfully.",
"data" => $admin
]);
}
}