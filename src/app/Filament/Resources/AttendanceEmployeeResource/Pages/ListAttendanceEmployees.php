<?php

namespace App\Filament\Resources\AttendanceEmployeeResource\Pages;

use App\Filament\Resources\AttendanceEmployeeResource;
use Filament\Actions;
use Filament\Resources\Pages\ListRecords;

class ListAttendanceEmployees extends ListRecords
{
    protected static string $resource = AttendanceEmployeeResource::class;

    protected function getHeaderActions(): array
    {
        return [
            Actions\CreateAction::make(),
        ];
    }
}
