-- Update students table to use section_id instead of section
-- This script migrates the existing students table to the new structure

USE cms_db;

-- Add the new section_id column
ALTER TABLE students ADD COLUMN section_id INT AFTER name;

-- Update section_id based on existing section names
-- Assuming sections table exists with the data
UPDATE students s
JOIN sections sec ON s.section = sec.name
SET s.section_id = sec.id;

-- Drop the old section column
ALTER TABLE students DROP COLUMN section;

-- Add foreign key constraint
ALTER TABLE students ADD CONSTRAINT fk_students_section_id
FOREIGN KEY (section_id) REFERENCES sections(id);
