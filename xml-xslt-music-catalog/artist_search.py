import xml.etree.ElementTree as ET
import sys

def load_data(xml_file):
    """Load and parse the XML file with error handling."""
    try:
        tree = ET.parse(xml_file)
        root = tree.getroot()
        
        # Create artist dictionary for quick lookup
        artists = {artist.get('no'): artist for artist in root.findall('artiste')}
        
        # Group albums by artist
        albums_by_artist = {}
        for album in root.findall('album'):
            artist_ref = album.find('ref-artiste').get('ref')
            if artist_ref not in albums_by_artist:
                albums_by_artist[artist_ref] = []
            albums_by_artist[artist_ref].append(album)
            
        return artists, albums_by_artist
        
    except FileNotFoundError:
        print(f"Error: File '{xml_file}' not found.")
        sys.exit(1)
    except ET.ParseError:
        print("Error: Invalid XML format.")
        sys.exit(1)

def search_artists(artists, search_term):
    """Search artists by name (case-insensitive partial match)."""
    search_term = search_term.lower()
    return [
        artist for artist in artists.values() 
        if search_term in artist.get('nom').lower()
    ]

def display_artist(artist, albums):
    """Display artist details and their albums."""
    print("\n=== Artist Information ===")
    print(f"Name: {artist.get('nom')}")
    print(f"City: {artist.get('ville')}")
    
    # Display website if available
    site = artist.find('site')
    if site is not None:
        print(f"Website: {site.get('url')}")
    
    # Display biography if available
    bio = artist.find('biographie')
    if bio is not None and bio.text:
        print(f"\nBiography: {bio.text}")
    
    # Display albums
    if albums:
        print("\n=== Albums ===")
        for album in albums:
            print(f"\n• {album.find('titre').text} ({album.get('annee')})")
            print("  Songs:")
            for song in album.find('chansons').findall('chanson'):
                print(f"  - {song.text}")
    else:
        print("\nNo albums found for this artist.")

def main():
    print("=== Artist Search Application ===")
    print("Loading data from artists.xml...")
    
    artists, albums_by_artist = load_data("artists.xml")
    
    while True:
        print("\nOptions:")
        print("1. Search artist by name")
        print("2. Exit")
        
        choice = input("Enter your choice (1-2): ").strip()
        
        if choice == "1":
            search_term = input("Enter artist name to search: ").strip()
            if not search_term:
                print("Please enter a search term.")
                continue
                
            results = search_artists(artists, search_term)
            
            if not results:
                print(f"No artists found matching '{search_term}'")
            elif len(results) == 1:
                artist = results[0]
                display_artist(artist, albums_by_artist.get(artist.get('no'), []))
            else:
                print(f"\nFound {len(results)} matching artists:")
                for i, artist in enumerate(results, 1):
                    print(f"{i}. {artist.get('nom')}")
                
                selection = input("Enter number to view details (or 'b' to go back): ").strip()
                if selection.lower() != 'b':
                    try:
                        index = int(selection) - 1
                        if 0 <= index < len(results):
                            artist = results[index]
                            display_artist(artist, albums_by_artist.get(artist.get('no'), []))
                    except ValueError:
                        print("Please enter a valid number.")
        
        elif choice == "2":
            print("Goodbye!")
            break
            
        else:
            print("Invalid choice. Please enter 1 or 2.")

if __name__ == "__main__":
    main()