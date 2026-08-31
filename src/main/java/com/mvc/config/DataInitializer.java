package com.mvc.config;

import com.mvc.model.Movie;
import com.mvc.repository.MovieRepository;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

import java.util.Arrays;

@Component
public class DataInitializer implements CommandLineRunner {

    private MovieRepository repository;

    public DataInitializer(MovieRepository repository) {
        super();
        this.repository = repository;
    }

    @Override
    public void run(String... args) throws Exception {
        if (repository.count() == 0) {
            
            Movie interstellar = new Movie(
                    null,
                    "Interstellar",
                    "Christopher Nolan",
                    "Sci-Fi",
                    2014,
                    169,
                    8.7,
                    "https://image.tmdb.org/t/p/w500/gEU2QvHOm5Whwza0j2UZxhOAUrB.jpg",
                    "https://image.tmdb.org/t/p/original/xJHokZbljvjC4nCVltwv34V46ea.jpg",
                    "The adventures of a group of explorers who make use of a newly discovered wormhole to surpass the limitations on human space travel and conquer the vast distances involved in an interstellar voyage.",
                    "https://www.youtube.com/embed/zSWdZVtXT7E",
                    true
            );

            Movie inception = new Movie(
                    null,
                    "Inception",
                    "Christopher Nolan",
                    "Sci-Fi",
                    2010,
                    148,
                    8.8,
                    "https://image.tmdb.org/t/p/w500/o012rCJq4v5V2tw9w2iY7phUHN1.jpg",
                    "https://image.tmdb.org/t/p/original/s3Tld8qqGmmwZ4h4J6t6H7m1e86.jpg",
                    "A thief who steals corporate secrets through the use of dream-sharing technology is given the inverse task of planting an idea into the mind of a C.E.O., but his tragic past may doom the project.",
                    "https://www.youtube.com/embed/YoHD9XEInc0",
                    true
            );

            Movie darkKnight = new Movie(
                    null,
                    "The Dark Knight",
                    "Christopher Nolan",
                    "Action",
                    2008,
                    152,
                    9.0,
                    "https://image.tmdb.org/t/p/w500/qJ2tWw3nOekV2g6N1mW72rN4s5v.jpg",
                    "https://image.tmdb.org/t/p/original/o86dB0Ui4qdKgIoe1n07G468mJS.jpg",
                    "When the menace known as the Joker wreaks havoc and chaos on the people of Gotham, Batman must accept one of the greatest psychological and physical tests of his ability to fight injustice.",
                    "https://www.youtube.com/embed/EXeTwQWrcwY",
                    true
            );

            Movie dune2 = new Movie(
                    null,
                    "Dune: Part Two",
                    "Denis Villeneuve",
                    "Sci-Fi",
                    2024,
                    166,
                    8.6,
                    "https://image.tmdb.org/t/p/w500/czemb6hm1Z6f724Ka4t6A8R4x8V.jpg",
                    "https://image.tmdb.org/t/p/original/xOM4Z6260df97q75zKBue7AViEv.jpg",
                    "Paul Atreides unites with Chani and the Fremen while seeking revenge against the conspirators who destroyed his family. Facing a choice between the love of his life and the fate of the universe, he endeavors to prevent a terrible future only he can foresee.",
                    "https://www.youtube.com/embed/Way9Dexny3w",
                    false
            );

            Movie pulpFiction = new Movie(
                    null,
                    "Pulp Fiction",
                    "Quentin Tarantino",
                    "Drama",
                    1994,
                    154,
                    8.9,
                    "https://image.tmdb.org/t/p/w500/fIE3lAGuSS16wP2h58wBC24SL43.jpg",
                    "https://image.tmdb.org/t/p/original/sua535UQA0rl6fk34v6nS2szvS6.jpg",
                    "The lives of two mob hitmen, a boxer, a gangster and his wife, and a pair of diner bandits intertwine in four tales of violence and redemption.",
                    "https://www.youtube.com/embed/s7EdQ4FqbhY",
                    false
            );

            Movie spiritedAway = new Movie(
                    null,
                    "Spirited Away",
                    "Hayao Miyazaki",
                    "Animation",
                    2001,
                    125,
                    8.6,
                    "https://image.tmdb.org/t/p/w500/393mh1e06422Jy874554b4Deokn.jpg",
                    "https://image.tmdb.org/t/p/original/Ab8ZbvJyVHDnGO2042f7gfMK47x.jpg",
                    "During her family's move to the suburbs, a sullen 10-year-old girl wanders into a world ruled by gods, witches, and spirits, and where humans are changed into beasts.",
                    "https://www.youtube.com/embed/ByXuk9QqQkk",
                    false
            );

            Movie avengersEndgame = new Movie(
                    null,
                    "Avengers: Endgame",
                    "Anthony Russo, Joe Russo",
                    "Action",
                    2019,
                    181,
                    8.4,
                    "https://image.tmdb.org/t/p/w500/or0645gK46ZJyPdgJ26cljwwjNz.jpg",
                    "https://image.tmdb.org/t/p/original/7RyJnE2z816o677jOI527qUvTyh.jpg",
                    "After the devastating events of Avengers: Infinity War, the universe is in ruins. With the help of remaining allies, the Avengers assemble once more in order to reverse Thanos' actions and restore balance to the universe.",
                    "https://www.youtube.com/embed/TcMBFSGVi1c",
                    false
            );

            repository.saveAll(Arrays.asList(
                    interstellar, inception, darkKnight, dune2, pulpFiction, spiritedAway, avengersEndgame
            ));

            System.out.println(">>> Database seeded with sample movies!");
        }
    }
}
