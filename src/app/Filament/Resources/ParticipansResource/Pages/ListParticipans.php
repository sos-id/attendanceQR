<?php

namespace App\Filament\Resources\ParticipansResource\Pages;

use App\Filament\Resources\ParticipansResource;
use Filament\Actions;
use Filament\Resources\Pages\ListRecords;

class ListParticipans extends ListRecords
{
    protected static string $resource = ParticipansResource::class;

    protected function getHeaderActions(): array
    {
        return [
            Actions\CreateAction::make(),
        ];
    }
}
