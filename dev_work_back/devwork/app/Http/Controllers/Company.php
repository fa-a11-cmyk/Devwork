<?php
namespace App\Http\Controllers\API;
use App\Http\Controllers\Controller;
use App\Models\company;
use Illuminate\Http\Request;
use Validator;
class CompanyController extends Controller
{
/**
* Display a listing of the resource.
*
* @return \Illuminate\Http\Response
*/
public function index()
{
$company = company::all();
return response()->json([
"success" => true,
"message" => "Product List",
"data" => $company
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
$company = company::create($input);
return response()->json([
"success" => true,
"message" => "company created successfully.",
"data" => $company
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
$company = company::find($id);
if (is_null($company)) {
return $this->sendError('company not found.');
}
return response()->json([
"success" => true,
"message" => "company retrieved successfully.",
"data" => $company
]);
}
/**
* Update the specified resource in storage.
*
* @param  \Illuminate\Http\Request  $request
* @param  int  $id
* @return \Illuminate\Http\Response
*/
public function update(Request $request, company $company)
{
$input = $request->all();
$validator = Validator::make($input, [
'name' => 'required',
'detail' => 'required'
]);
if($validator->fails()){
return $this->sendError('Validation Error.', $validator->errors());       
}
$company->name = $input['name'];
$company->detail = $input['detail'];
$company->save();
return response()->json([
"success" => true,
"message" => "company updated successfully.",
"data" => $company
]);
}
/**
* Remove the specified resource from storage.
*
* @param  int  $id
* @return \Illuminate\Http\Response
*/
public function destroy(company $company)
{
$company->delete();
return response()->json([
"success" => true,
"message" => "company deleted successfully.",
"data" => $company
]);
}
}