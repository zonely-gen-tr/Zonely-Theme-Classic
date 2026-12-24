<div class="developer-page developer-page--catalog developer-page--games" data-developer-view="main.games">
<h1 class="developer-page-title">[% _("Oyunlar") %]</h1>
[% server:prepare_mvcfragmentvars %]


<section class="zn-games-page developer-games-grid vstack gap-3">
            [% server:if_games_rowcount %]
                <div class="classic-game-list">
                    [% server:loop_games_as_getgames %]
                        <div class="classic-game-item">
                            <button type="button" class="game-card classic-game-card card w-100 text-start overflow-hidden"
                                data-id="[% server:value_getgames_id_data_id %]" aria-controls="game-content" aria-expanded="false">
                                <div class="zn-game-media overflow-hidden">
                                    <img src="/Files/Assets/img/games/[% server:value_getgames_image_source %].[% server:value_getgames_image_type_source %]"
                                        alt="[% server:value_getgames_name_alt_text %]">
                                </div>
                                <span class="classic-game-caption">
                                    <span class="zn-game-name fw-semibold">[% server:value_getgames_name %]</span>
                                    <span class="classic-game-arrow" aria-hidden="true"><i data-feather="arrow-right" data-developer-action-icon></i></span>
                                </span>
                            </button>
                        </div>
                    [% server:end_games_as_getgames %]
                </div>
            [% server:else_games_rowcount %]
                <p class="alert alert-secondary mb-0">[% text:no_games_available_right_now %]</p>
            [% server:end_games_rowcount %]
            <section class="card classic-game-detail" data-game-panel aria-labelledby="developer-game-title" hidden>
                <header class="card-header"><h2 class="h5 mb-0" id="developer-game-title" tabindex="-1"></h2></header>
                <div class="card-body game-content" id="game-content" aria-live="polite"></div>
            </section>
        </section>

[% script "Scripts/Main/main.games.php" bundle="page-progress" config="pages_main_main_games_page_progress"  %]
</div>
