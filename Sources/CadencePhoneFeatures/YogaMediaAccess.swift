import Foundation
import FreeYogaDBPlusPlusMedia

/// Phone-side access to the fydb++ photos. The media product is linked only
/// into the phone app; the Watch shows text-only poses.
public enum YogaMediaAccess {
    public static func url(forMediaFile file: String) -> URL? {
        FreeYogaDBPlusPlusMedia.YogaMedia.url(forMediaFile: file)
    }
}
