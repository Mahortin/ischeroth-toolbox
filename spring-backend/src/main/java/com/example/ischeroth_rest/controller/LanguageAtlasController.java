package com.example.ischeroth_rest.controller;

import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.example.ischeroth_rest.repository.LanguageAtlasRepository;
import com.example.ischeroth_rest.repository.LanguageAtlasRepository.Atlas;

@RestController
@RequestMapping("/api/language-atlas")
@CrossOrigin(origins = {"http://localhost:5173", "https://makofu.de"})
public class LanguageAtlasController {
    private final LanguageAtlasRepository repository;

    public LanguageAtlasController(LanguageAtlasRepository repository) {
        this.repository = repository;
    }

    @GetMapping
    public Atlas getAtlas() {
        return repository.readAtlas();
    }
}
