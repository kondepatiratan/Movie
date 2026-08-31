package com.movie.management.model;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Entity
@Table(name = "movies")
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Movie {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String title;
    
    private String director;
    
    private String genre;

    @Column(name = "release_year")
    private Integer releaseYear;

    private Integer duration; // in minutes

    private Double rating; // scale of 0.0 to 10.0

    @Column(name = "poster_url", length = 500)
    private String posterUrl;

    @Column(name = "banner_url", length = 500)
    private String bannerUrl;

    @Column(length = 1000)
    private String description;

    @Column(name = "trailer_url", length = 500)
    private String trailerUrl; // YouTube Embed URL or similar

    private Boolean featured; // Spotlight carousel banner status

	public static Object builder() {
		// TODO Auto-generated method stub
		return null;
	}
}
