<?php

namespace Tests\Feature;

use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class ExampleTest extends TestCase
{
    use RefreshDatabase;

    public function test_a_task_is_saved(): void
    {
        $this->post('/tasks', ['title' => 'Write a test'])->assertRedirect('/');
        $this->get('/')->assertOk()->assertSee('Write a test');
    }
}
