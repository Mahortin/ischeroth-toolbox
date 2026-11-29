package com.example.ischeroth_rest.repository;

import java.util.List;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

@Repository
public class LanguageAtlasRepository {
    private final JdbcTemplate jdbc;

    public LanguageAtlasRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    @Transactional(readOnly = true)
    public Atlas readAtlas() {
        return new Atlas(
            jdbc.query("SELECT id, name FROM areas ORDER BY id",
                (row, index) -> new Area(row.getLong("id"), row.getString("name"))),
            jdbc.query("SELECT id, name, description FROM languages", (row, index) ->
                new Entry(row.getLong("id"), row.getString("name"), row.getString("description"))),
            jdbc.query("SELECT id, name, description FROM scripts", (row, index) ->
                new Entry(row.getLong("id"), row.getString("name"), row.getString("description"))),
            jdbc.query("SELECT language_id, area_id, important FROM language_areas", (row, index) ->
                new AreaAssignment(row.getLong("language_id"), row.getLong("area_id"), row.getBoolean("important"))),
            jdbc.query("SELECT script_id, area_id, important FROM script_areas", (row, index) ->
                new AreaAssignment(row.getLong("script_id"), row.getLong("area_id"), row.getBoolean("important"))),
            jdbc.query("SELECT language_id, script_id FROM language_scripts", (row, index) ->
                new LanguageScript(row.getLong("language_id"), row.getLong("script_id"))),
            jdbc.query("SELECT language_id, related_language_id, relation_type FROM language_relations",
                (row, index) -> new LanguageRelation(
                    row.getLong("language_id"), row.getLong("related_language_id"), row.getString("relation_type")))
        );
    }

    public record Atlas(
        List<Area> areas,
        List<Entry> languages,
        List<Entry> scripts,
        List<AreaAssignment> languageAreas,
        List<AreaAssignment> scriptAreas,
        List<LanguageScript> languageScripts,
        List<LanguageRelation> languageRelations
    ) {}

    public record Area(long id, String name) {}
    public record Entry(long id, String name, String description) {}
    public record AreaAssignment(long entryId, long areaId, boolean important) {}
    public record LanguageScript(long languageId, long scriptId) {}
    public record LanguageRelation(long languageId, long relatedLanguageId, String relationType) {}
}
