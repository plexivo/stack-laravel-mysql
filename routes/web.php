<?php

use App\Models\Task;
use Illuminate\Database\QueryException;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Facades\Route;

Route::get('/', function () {
    try {
        $tasks = Task::orderBy('done')->orderByDesc('id')->limit(100)->get();
    } catch (QueryException $e) { // the database is still being connected
        Log::warning('database not ready: '.$e->getPrevious()?->getMessage());

        return response()->view('connecting', status: 503);
    }

    return view('home', ['tasks' => $tasks]);
});

Route::post('/tasks', function (Request $request) {
    Task::create($request->validate(['title' => ['required', 'string', 'max:200']]));

    return redirect('/');
});

Route::post('/tasks/{task}/done', function (Task $task) {
    $task->done = ! $task->done;
    $task->save();

    return redirect('/');
});
