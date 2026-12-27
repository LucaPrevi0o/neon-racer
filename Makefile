CXX ?= g++
CXXFLAGS ?= -Wall -Wextra -std=c++11
PROJECT_CXXFLAGS := -Iinclude -Iinclude/neon_racer/editor -Isrc

# Use the platform's raylib package when available. For a non-standard
# installation, override these from the command line, for example:
# make RAYLIB_CFLAGS="-I/opt/raylib/include" RAYLIB_LIBS="-L/opt/raylib/lib -lraylib"
PKG_CONFIG ?= pkg-config
RAYLIB_CFLAGS ?= $(shell $(PKG_CONFIG) --cflags raylib 2>/dev/null)
RAYLIB_LIBS ?= $(shell $(PKG_CONFIG) --libs raylib 2>/dev/null)
RAYLIB_LIBS := $(if $(strip $(RAYLIB_LIBS)),$(RAYLIB_LIBS),-lraylib)

BUILD_DIR := build
APP := $(BUILD_DIR)/neon-racer
TRACK_TEST := $(BUILD_DIR)/tests/track_tests
TRACK_PROGRESS_GRAPH_TEST := $(BUILD_DIR)/tests/track_progress_graph_tests
RACE_PHYSICS_TEST := $(BUILD_DIR)/tests/race_physics_tests
VEHICLE_DYNAMICS_TEST := $(BUILD_DIR)/tests/vehicle_dynamics_tests
GHOST_REPLAY_TEST := $(BUILD_DIR)/tests/ghost_replay_tests
TIME_TRIAL_TEST := $(BUILD_DIR)/tests/time_trial_tests
TRACK_POSITION_TEST := $(BUILD_DIR)/tests/track_position_tests
CHECKPOINT_RECOVERY_TEST := $(BUILD_DIR)/tests/checkpoint_recovery_tests
PLAYABLE_IO_TEST := $(BUILD_DIR)/tests/playable_io_tests
PERSISTENCE_WORKFLOW_TEST := $(BUILD_DIR)/tests/persistence_workflow_tests
MAIN_MENU_FLOW_TEST := $(BUILD_DIR)/tests/main_menu_flow_tests
PLAYABLE_LIBRARY_FLOW_TEST := $(BUILD_DIR)/tests/playable_library_flow_tests
RACE_PAUSE_FLOW_TEST := $(BUILD_DIR)/tests/race_pause_flow_tests
RACE_RESULTS_FLOW_TEST := $(BUILD_DIR)/tests/race_results_flow_tests
PIECE_CATALOG_TEST := $(BUILD_DIR)/tests/piece_catalog_tests
EDITOR_CONNECTOR_GUIDE_TEST := $(BUILD_DIR)/tests/editor_connector_guide_tests
REPOSITORY_HARDENING_TEST := $(BUILD_DIR)/tests/repository_hardening_tests

DRAFT_PERSISTENCE_SOURCES := src/persistence/common/atomic_file_writer.cpp \
	src/persistence/draft_io.cpp \
	src/persistence/storage_paths.cpp \
	src/persistence/track_layout_codec.cpp

PLAYABLE_PERSISTENCE_SOURCES := src/persistence/playable/playable_library_storage.cpp \
	src/persistence/playable/playable_package_codec.cpp \
	src/persistence/playable/playable_package_store.cpp \
	src/persistence/playable/playable_package_validation.cpp

PLAYABLE_SOURCES := src/playable/playable_export.cpp

RACE_VEHICLE_SOURCES := src/race/vehicle_dynamics.cpp \
	src/race/race_physics.cpp

RACE_GHOST_SOURCES := src/race/ghost_replay.cpp

TRACK_POSITION_SOURCES := src/race/time_trial/track_position_geometry.cpp \
	src/race/time_trial/track_position_tracker.cpp

TIME_TRIAL_SOURCES := src/race/time_trial.cpp \
	$(TRACK_POSITION_SOURCES) \
	$(RACE_GHOST_SOURCES) \
	$(RACE_VEHICLE_SOURCES)

EDITOR_SOURCES := src/editor/core/editor.cpp \
	src/editor/interaction/editor_input.cpp \
	src/editor/model/editor_preview.cpp \
	src/editor/presentation/editor_scene.cpp \
	src/editor/presentation/editor_panel.cpp \
	src/editor/presentation/editor_tracking_graph.cpp \
	src/editor/persistence/editor_library_ui.cpp \
	src/editor/editor_camera.cpp \
	src/editor/editor_commands.cpp \
	src/editor/editor_history.cpp \
	src/editor/editor_library.cpp \
	src/editor/piece_catalog.cpp \
	src/editor/piece_palette.cpp \
	src/editor/editor_picking.cpp

APP_SOURCES := src/app/main.cpp \
	src/app/application.cpp \
	src/app/main_menu.cpp \
	src/app/main_menu_flow.cpp \
	src/app/playable_library.cpp \
	src/app/playable_library_flow.cpp \
	src/app/race_pause_menu.cpp \
	src/app/race_pause_flow.cpp \
	src/app/race_results_menu.cpp \
	src/app/race_results_flow.cpp \
	src/app/raylib_race_input.cpp \
	$(EDITOR_SOURCES) \
	$(DRAFT_PERSISTENCE_SOURCES) \
	$(PLAYABLE_PERSISTENCE_SOURCES) \
	$(TIME_TRIAL_SOURCES) \
	$(PLAYABLE_SOURCES) \
	src/render/car_renderer.cpp \
	src/render/race_scene.cpp \
	src/render/time_trial_renderer.cpp \
	src/render/track_renderer.cpp \
	src/track/track_graph.cpp \
	src/track/track_progress_graph.cpp \
	src/track/track_rules.cpp \
	src/track/track_road_geometry.cpp \
	src/track/track_surface_geometry.cpp \
	src/track/track_surface_query.cpp \
	src/track/track_validation.cpp \
	src/track/track_fingerprint.cpp \
	src/track/track_layout.cpp \
	src/track/track_piece_geometry.cpp \
	src/track/track_overlap.cpp \
	src/ui/neon.cpp

TRACK_TEST_SOURCES := tests/unit/test_track.cpp \
	src/track/track_layout.cpp \
	src/track/track_piece_geometry.cpp \
	src/track/track_overlap.cpp \
	src/track/track_graph.cpp \
	src/track/track_rules.cpp \
	src/track/track_road_geometry.cpp \
	src/track/track_surface_geometry.cpp \
	src/track/track_surface_query.cpp \
	src/track/track_validation.cpp \
	src/track/track_fingerprint.cpp \
	$(DRAFT_PERSISTENCE_SOURCES)

RACE_PHYSICS_TEST_SOURCES := tests/unit/test_race_physics.cpp \
	src/race/race_physics.cpp

RACE_TRACK_SOURCES := src/track/track_layout.cpp \
	src/track/track_piece_geometry.cpp \
	src/track/track_overlap.cpp \
	src/track/track_graph.cpp \
	src/track/track_progress_graph.cpp \
	src/track/track_rules.cpp \
	src/track/track_road_geometry.cpp \
	src/track/track_surface_geometry.cpp \
	src/track/track_surface_query.cpp \
	src/track/track_validation.cpp \
	src/track/track_fingerprint.cpp

TRACK_PROGRESS_GRAPH_TEST_SOURCES := tests/unit/test_track_progress_graph.cpp \
	$(RACE_TRACK_SOURCES)

VEHICLE_DYNAMICS_TEST_SOURCES := tests/unit/test_vehicle_dynamics.cpp \
	$(RACE_VEHICLE_SOURCES) \
	$(RACE_TRACK_SOURCES)

GHOST_REPLAY_TEST_SOURCES := tests/unit/test_ghost_replay.cpp \
	$(RACE_GHOST_SOURCES)

TIME_TRIAL_TEST_SOURCES := tests/unit/test_time_trial.cpp \
	$(TIME_TRIAL_SOURCES) \
	$(RACE_TRACK_SOURCES)

TRACK_POSITION_TEST_SOURCES := tests/unit/test_track_position_tracker.cpp \
	$(TRACK_POSITION_SOURCES) \
	$(RACE_TRACK_SOURCES)

CHECKPOINT_RECOVERY_TEST_SOURCES := tests/unit/test_checkpoint_recovery.cpp \
	$(TIME_TRIAL_SOURCES) \
	$(RACE_TRACK_SOURCES)

PLAYABLE_IO_TEST_SOURCES := tests/unit/test_playable_io.cpp \
	$(PLAYABLE_SOURCES) \
	$(PLAYABLE_PERSISTENCE_SOURCES) \
	$(DRAFT_PERSISTENCE_SOURCES) \
	$(TIME_TRIAL_SOURCES) \
	$(RACE_TRACK_SOURCES)

PERSISTENCE_WORKFLOW_TEST_SOURCES := tests/unit/test_persistence_workflows.cpp \
	$(PLAYABLE_SOURCES) \
	$(PLAYABLE_PERSISTENCE_SOURCES) \
	$(DRAFT_PERSISTENCE_SOURCES) \
	$(RACE_GHOST_SOURCES) \
	$(RACE_TRACK_SOURCES)

MAIN_MENU_FLOW_TEST_SOURCES := tests/unit/test_main_menu_flow.cpp \
	src/app/main_menu_flow.cpp

PLAYABLE_LIBRARY_FLOW_TEST_SOURCES := tests/unit/test_playable_library_flow.cpp \
	src/app/playable_library_flow.cpp

RACE_PAUSE_FLOW_TEST_SOURCES := tests/unit/test_race_pause_flow.cpp \
	src/app/race_pause_flow.cpp

RACE_RESULTS_FLOW_TEST_SOURCES := tests/unit/test_race_results_flow.cpp \
	src/app/race_results_flow.cpp

PIECE_CATALOG_TEST_SOURCES := tests/unit/test_piece_catalog.cpp \
	src/editor/piece_catalog.cpp \
	$(RACE_TRACK_SOURCES)

EDITOR_CONNECTOR_GUIDE_TEST_SOURCES := tests/unit/test_editor_connector_guides.cpp \
	$(RACE_TRACK_SOURCES)

REPOSITORY_HARDENING_TEST_SOURCES := tests/unit/test_repository_hardening.cpp \
	$(DRAFT_PERSISTENCE_SOURCES) \
	$(RACE_TRACK_SOURCES)

.PHONY: all build run test docs clean help publish-tag neon-racer racer racer-test

help:
	@echo "Usage:"
	@echo "  make build                Build Neon Racer"
	@echo "  make run                  Build and run Neon Racer"
	@echo "  make test                 Build and run headless unit tests"
	@echo "  make docs                 Generate HTML documentation with Doxygen"
	@echo "  make publish-tag TAG=vX   Push main and one version tag to GitHub"
	@echo "  make clean                Remove generated build products"

all: build

build: $(APP)

docs:
	@mkdir -p $(BUILD_DIR)
	doxygen Doxyfile
	@echo "Open $(BUILD_DIR)/docs/html/index.html"

$(APP): $(APP_SOURCES)
	@mkdir -p $(dir $@)
	$(CXX) $(CXXFLAGS) $(PROJECT_CXXFLAGS) $(RAYLIB_CFLAGS) -o $@ $(APP_SOURCES) $(RAYLIB_LIBS)

run: $(APP)
	./$(APP)

$(TRACK_TEST): $(TRACK_TEST_SOURCES)
	@mkdir -p $(dir $@)
	$(CXX) $(CXXFLAGS) $(PROJECT_CXXFLAGS) -o $@ $(TRACK_TEST_SOURCES)

$(TRACK_PROGRESS_GRAPH_TEST): $(TRACK_PROGRESS_GRAPH_TEST_SOURCES)
	@mkdir -p $(dir $@)
	$(CXX) $(CXXFLAGS) $(PROJECT_CXXFLAGS) -o $@ $(TRACK_PROGRESS_GRAPH_TEST_SOURCES)

$(RACE_PHYSICS_TEST): $(RACE_PHYSICS_TEST_SOURCES)
	@mkdir -p $(dir $@)
	$(CXX) $(CXXFLAGS) $(PROJECT_CXXFLAGS) -o $@ $(RACE_PHYSICS_TEST_SOURCES)

$(VEHICLE_DYNAMICS_TEST): $(VEHICLE_DYNAMICS_TEST_SOURCES)
	@mkdir -p $(dir $@)
	$(CXX) $(CXXFLAGS) $(PROJECT_CXXFLAGS) -o $@ $(VEHICLE_DYNAMICS_TEST_SOURCES)

$(GHOST_REPLAY_TEST): $(GHOST_REPLAY_TEST_SOURCES)
	@mkdir -p $(dir $@)
	$(CXX) $(CXXFLAGS) $(PROJECT_CXXFLAGS) -o $@ $(GHOST_REPLAY_TEST_SOURCES)

$(TIME_TRIAL_TEST): $(TIME_TRIAL_TEST_SOURCES)
	@mkdir -p $(dir $@)
	$(CXX) $(CXXFLAGS) $(PROJECT_CXXFLAGS) -o $@ $(TIME_TRIAL_TEST_SOURCES)

$(TRACK_POSITION_TEST): $(TRACK_POSITION_TEST_SOURCES)
	@mkdir -p $(dir $@)
	$(CXX) $(CXXFLAGS) $(PROJECT_CXXFLAGS) -o $@ $(TRACK_POSITION_TEST_SOURCES)

$(CHECKPOINT_RECOVERY_TEST): $(CHECKPOINT_RECOVERY_TEST_SOURCES)
	@mkdir -p $(dir $@)
	$(CXX) $(CXXFLAGS) $(PROJECT_CXXFLAGS) -o $@ $(CHECKPOINT_RECOVERY_TEST_SOURCES)

$(PLAYABLE_IO_TEST): $(PLAYABLE_IO_TEST_SOURCES)
	@mkdir -p $(dir $@)
	$(CXX) $(CXXFLAGS) $(PROJECT_CXXFLAGS) -o $@ $(PLAYABLE_IO_TEST_SOURCES)

$(PERSISTENCE_WORKFLOW_TEST): $(PERSISTENCE_WORKFLOW_TEST_SOURCES)
	@mkdir -p $(dir $@)
	$(CXX) $(CXXFLAGS) $(PROJECT_CXXFLAGS) -o $@ $(PERSISTENCE_WORKFLOW_TEST_SOURCES)

$(MAIN_MENU_FLOW_TEST): $(MAIN_MENU_FLOW_TEST_SOURCES)
	@mkdir -p $(dir $@)
	$(CXX) $(CXXFLAGS) $(PROJECT_CXXFLAGS) -o $@ $(MAIN_MENU_FLOW_TEST_SOURCES)

$(PLAYABLE_LIBRARY_FLOW_TEST): $(PLAYABLE_LIBRARY_FLOW_TEST_SOURCES)
	@mkdir -p $(dir $@)
	$(CXX) $(CXXFLAGS) $(PROJECT_CXXFLAGS) -o $@ $(PLAYABLE_LIBRARY_FLOW_TEST_SOURCES)

$(RACE_PAUSE_FLOW_TEST): $(RACE_PAUSE_FLOW_TEST_SOURCES)
	@mkdir -p $(dir $@)
	$(CXX) $(CXXFLAGS) $(PROJECT_CXXFLAGS) -o $@ $(RACE_PAUSE_FLOW_TEST_SOURCES)

$(RACE_RESULTS_FLOW_TEST): $(RACE_RESULTS_FLOW_TEST_SOURCES)
	@mkdir -p $(dir $@)
	$(CXX) $(CXXFLAGS) $(PROJECT_CXXFLAGS) -o $@ $(RACE_RESULTS_FLOW_TEST_SOURCES)

$(PIECE_CATALOG_TEST): $(PIECE_CATALOG_TEST_SOURCES)
	@mkdir -p $(dir $@)
	$(CXX) $(CXXFLAGS) $(PROJECT_CXXFLAGS) -o $@ $(PIECE_CATALOG_TEST_SOURCES)

$(EDITOR_CONNECTOR_GUIDE_TEST): $(EDITOR_CONNECTOR_GUIDE_TEST_SOURCES)
	@mkdir -p $(dir $@)
	$(CXX) $(CXXFLAGS) $(PROJECT_CXXFLAGS) -o $@ $(EDITOR_CONNECTOR_GUIDE_TEST_SOURCES)

$(REPOSITORY_HARDENING_TEST): $(REPOSITORY_HARDENING_TEST_SOURCES)
	@mkdir -p $(dir $@)
	$(CXX) $(CXXFLAGS) $(PROJECT_CXXFLAGS) -o $@ $(REPOSITORY_HARDENING_TEST_SOURCES)

test racer-test: $(TRACK_TEST) $(TRACK_PROGRESS_GRAPH_TEST) $(RACE_PHYSICS_TEST) $(VEHICLE_DYNAMICS_TEST) $(GHOST_REPLAY_TEST) $(TIME_TRIAL_TEST) $(TRACK_POSITION_TEST) $(CHECKPOINT_RECOVERY_TEST) $(PLAYABLE_IO_TEST) $(PERSISTENCE_WORKFLOW_TEST) $(MAIN_MENU_FLOW_TEST) $(PLAYABLE_LIBRARY_FLOW_TEST) $(RACE_PAUSE_FLOW_TEST) $(RACE_RESULTS_FLOW_TEST) $(PIECE_CATALOG_TEST) $(EDITOR_CONNECTOR_GUIDE_TEST) $(REPOSITORY_HARDENING_TEST)
	./$(TRACK_TEST)
	./$(TRACK_PROGRESS_GRAPH_TEST)
	./$(RACE_PHYSICS_TEST)
	./$(VEHICLE_DYNAMICS_TEST)
	./$(GHOST_REPLAY_TEST)
	./$(TIME_TRIAL_TEST)
	./$(TRACK_POSITION_TEST)
	./$(CHECKPOINT_RECOVERY_TEST)
	./$(PLAYABLE_IO_TEST)
	./$(PERSISTENCE_WORKFLOW_TEST)
	./$(MAIN_MENU_FLOW_TEST)
	./$(PLAYABLE_LIBRARY_FLOW_TEST)
	./$(RACE_PAUSE_FLOW_TEST)
	./$(RACE_RESULTS_FLOW_TEST)
	./$(PIECE_CATALOG_TEST)
	./$(EDITOR_CONNECTOR_GUIDE_TEST)
	./$(REPOSITORY_HARDENING_TEST)

# GitHub Actions receives a tag only after Git pushes it. Publish exactly one
# validated main-history version tag so a release workflow gets one event.
publish-tag:
	@test -n "$(TAG)" || { echo "Usage: make publish-tag TAG=vX.Y.Z"; exit 2; }
	@case "$(TAG)" in v*) ;; *) echo "TAG must begin with v"; exit 2;; esac
	@git rev-parse --verify --quiet "refs/tags/$(TAG)" >/dev/null || { echo "Unknown tag: $(TAG)"; exit 2; }
	@git merge-base --is-ancestor "$(TAG)" main || { echo "Tag $(TAG) is not reachable from main"; exit 2; }
	git push origin main "refs/tags/$(TAG)"

clean:
	$(RM) -r $(BUILD_DIR)
