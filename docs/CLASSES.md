# Verwendete Widgets und Klassen

Übersicht der in der App verwendeten Flutter-Widgets und weiterer Klassen. Die Liste wird im Verlauf
der Entwicklung ergänzt.

## Widgets

| Widget                    | Funktion                                                                                          |
|---------------------------|---------------------------------------------------------------------------------------------------|
| `AlertDialog`             | Standard-Dialog mit Titel, Inhalt und Aktions-Buttons.                                            |
| `AppBar`                  | Titelleiste oben auf einer Seite, optional mit Aktions-Buttons.                                   |
| `ChangeNotifierProvider`  | *(provider)* Stellt ein `ChangeNotifier`-Objekt (hier `BlogProvider`) im Baum bereit und ruft bei Bedarf `dispose()` auf. `ChangeNotifierProvider.value` stellt ein bereits erstelltes Objekt bereit (hier `AppSettings`), ohne es freizugeben. |
| `Consumer`                | *(provider)* Baut sein Kind neu, sobald sich das Objekt ändert. Hier baut es `MaterialApp.router` bei Theme- oder Sprachwechsel neu. |
| `CircularProgressIndicator` | Drehender Ladekreis, z. B. beim ersten Laden der Blogs.                                       |
| `Card`                    | Karte mit abgerundeten Ecken und Schatten zum Gruppieren von Inhalt.                              |
| `Column`                  | Ordnet Kinder vertikal untereinander an.                                                          |
| `Divider`                 | Waagrechte Trennlinie, z. B. zwischen Abschnitten.                                                |
| `Expanded`                | Lässt ein Kind einer `Row`/`Column` den restlichen Platz füllen.                                  |
| `FilledButton`            | Gefüllter Button für die Hauptaktion, hier „Speichern“ unten im Editor.                           |
| `FloatingActionButton`    | Runder Button unten rechts für die wichtigste Aktion einer Seite, hier „Bearbeiten“.              |
| `FutureBuilder`           | Baut je nach Zustand eines `Future` (läuft, fertig, Fehler) etwas anderes, hier Ladekreis oder Fehlermeldung. |
| `Form`                    | Fasst Eingabefelder zusammen, damit sie gemeinsam validiert werden können.                        |
| `Icon`                    | Zeigt ein Material-Icon an.                                                                       |
| `IconButton`              | Antippbarer Button, der nur ein Icon zeigt.                                                       |
| `InkWell`                 | Macht einen Bereich antippbar und zeigt einen Ripple-Effekt.                                      |
| `RefreshIndicator`        | Lädt die Liste beim Herunterziehen neu (`onRefresh`).                                             |
| `ListTile`                | Standardisierte Listenzeile mit Titel und optionalen Zusatzelementen.                             |
| `ListView`                | Scrollbare Liste mit fest übergebenen Kindern.                                                    |
| `ListView.builder`        | Scrollbare Liste, die Einträge erst beim Sichtbarwerden baut.                                     |
| `MaterialApp.router`      | Wurzel-Widget der App. Stellt Theme bereit und übergibt die Navigation an einen Router.           |
| `MultiProvider`           | *(provider)* Fasst mehrere Provider zusammen, statt sie zu verschachteln.                         |
| `MediaQuery`              | Liefert Bildschirm- und Geräteinfos, z. B. die Breite über `MediaQuery.sizeOf(context)`.          |
| `NavigationBar`           | Tab-Navigationsleiste unten (schmale Bildschirme).                                                |
| `NavigationDestination`   | Ein Eintrag (Icon + Label) in der `NavigationBar`.                                                |
| `NavigationRail`          | Seitliche Tab-Navigation (breite Bildschirme).                                                    |
| `Navigator`               | Verwaltet den Seiten-Stack. Hier wird damit ein Dialog geschlossen (`Navigator.of(context).pop`). |
| `Padding`                 | Fügt Innenabstand um ein Kind ein.                                                                |
| `Row`                     | Ordnet Kinder horizontal nebeneinander an.                                                        |
| `SafeArea`                | Hält Inhalt von Systembereichen fern (Notch, Gestenleiste).                                       |
| `ScaffoldMessenger`       | Zeigt `SnackBar`s an, auch über Seitenwechsel hinweg (z. B. nach dem Löschen auf der Liste). |
| `SegmentedButton`         | Leiste mit nebeneinanderliegenden Optionen (`ButtonSegment`), hier für Design, Sprache und Datenquelle.        |
| `Scaffold`                | Grundgerüst einer Seite mit Plätzen für AppBar, Inhalt und untere Leiste.                         |
| `SnackBar`                | Kurze Meldung am unteren Rand, hier für fehlgeschlagene Aktionen.                                 |
| `SizedBox`                | Box mit fester Größe, meist als Abstandhalter genutzt.                                            |
| `StatefulNavigationShell` | *(go_router)* Zeigt den aktiven Tab einer `StatefulShellRoute` an und wechselt Tabs.              |
| `Text`                    | Zeigt einen Text an.                                                                              |
| `TextButton`              | Flacher Button mit Text, typisch in Dialogen.                                                     |
| `TextFormField`           | Texteingabefeld mit Validierung.                                                                  |
| `Title`                   | Setzt den App-Titel für das Betriebssystem. `MaterialApp` erzeugt ihn aus `onGenerateTitle`.      |
| `BlogEntryBuilder`        | *(eigenes Widget)* Lädt den vollen Beitrag über `BlogProvider.loadEntry` und zeigt bis dahin einen Ladekreis bzw. bei Fehlern `RetryMessage`. |
| `RetryMessage`            | *(eigenes Widget)* Zentrierte Meldung mit „Erneut versuchen“-Button.                              |
| `Theme`                   | Stellt das `ThemeData` im Baum bereit. Abruf mit `Theme.of(context)`.                             |
| `VerticalDivider`         | Senkrechte Trennlinie.                                                                            |

## Weitere Klassen (keine Widgets)

Konfigurations-, Hilfs- und Zustandsobjekte. Sie zeichnen selbst nichts, sondern werden von Widgets
verwendet.

### Navigation (go_router)

| Klasse                | Funktion                                                                                                       |
|-----------------------|----------------------------------------------------------------------------------------------------------------|
| `GoRouter`            | Router-Konfiguration mit Start-URL und allen Routen. Wird an `MaterialApp.router` übergeben.                   |
| `GoRoute`             | Verbindet einen URL-Pfad mit einem `builder`, der die Seite erzeugt. Verschachtelte Routen bilden einen Stack. |
| `GoRouterState`       | Infos zur aktuellen Route, z. B. Pfad-Parameter wie `:id`.                                                     |
| `StatefulShellRoute`  | Route mit gemeinsamem Rahmen (z. B. Navigationsleiste) um mehrere Tabs, die ihren Zustand behalten.            |
| `StatefulShellBranch` | Ein Tab innerhalb einer `StatefulShellRoute` mit eigenem Navigations-Stack.                                    |

### Formulare und Zustand

| Klasse                  | Funktion                                                                                       |
|-------------------------|------------------------------------------------------------------------------------------------|
| `FormState`             | Zustand eines `Form`. `validate()` prüft alle Felder, `save()` ruft `onSaved` aller Felder auf. |
| `GlobalKey`             | Eindeutiger Schlüssel, über den man auf den `State` eines Widgets zugreift (hier `FormState`). |
| `State`                 | Veränderlicher Zustand eines `StatefulWidget`. `initState()` läuft einmal beim Erstellen (z. B. Daten laden), `setState()` löst einen Neuaufbau aus. |
| `BuildContext.watch` / `read` | *(provider)* `context.watch<T>()` abonniert das Objekt (Neuaufbau bei `notifyListeners()`), `context.read<T>()` greift einmalig zu, z. B. in `onPressed`. |
| `ChangeNotifier`        | *(Flutter)* Hält Zustand und benachrichtigt Zuhörer mit `notifyListeners()`.                  |
| `AppSettings`           | *(eigene Klasse)* `ChangeNotifier` mit dem gewählten `ThemeMode`, der Sprache (`locale`, `null` = Systemsprache) und der Datenquelle (`useBackend`: Backend oder Beispieldaten). Speichert beides mit `SharedPreferencesWithCache`. |
| `SharedPreferencesWithCache` | *(shared_preferences)* Speichert einfache Werte dauerhaft auf dem Gerät. Liest synchron aus einem Cache, die erlaubten Schlüssel stehen in einer `allowList`. |

### Daten

| Klasse           | Funktion                                                                                                   |
|------------------|------------------------------------------------------------------------------------------------------------|
| `Blog`           | *(eigene Klasse)* Ein Blog-Eintrag, wie ihn das Backend unter `GET /entries` liefert.                      |
| `BlogProvider`   | *(eigene Klasse)* Bekommt das `BlogRepository` per Konstruktor. `ChangeNotifier` mit dem appweiten Zustand der Blog-Liste (`blogs`, `isLoading`, `error`) und den geladenen vollen Beiträgen (`entry(id)`, `loadEntry`). `useRepository` wechselt die Datenquelle; Antworten der alten Datenquelle werden danach verworfen. Lädt beim Start, nach Hinzufügen, Bearbeiten, Löschen, Liken und Herunterziehen neu. |
| `BlogDataSource` | *(eigenes Interface)* Datenquelle für Blogs (`fetchBlogs`, `fetchBlog`, `createBlog`, `updateBlog`, `deleteBlog`, `setLiked`). Wird vom Repository verwendet und lässt sich austauschen (Backend, Speicher). |
| `BlogApiDataSource` | *(eigene Klasse)* `BlogDataSource` für das Blog-Backend (`/entries`) mit `http.Client`. Hängt ein Bearer-Token an, sobald eines da ist, und wirft bei Fehlerstatus eine `BlogApiException`. |
| `BlogApiException` | *(eigene Klasse)* Fehlerstatus vom Backend. `isUnauthorized` ist bei 401 wahr (nicht angemeldet). |
| `BlogEntry`      | *(eigene Klasse)* Vollständiger Beitrag, wie ihn `GET /entries/{id}` liefert (die Liste hat nur eine Vorschau). |
| `http.Client`    | *(http)* Schickt HTTP-Anfragen. Wird übergeben, damit Tests einen `MockClient` verwenden können. |
| `BlogRepository` | *(eigene Klasse)* Einziger Zugriffspunkt auf Blog-Daten für den State. Bekommt eine `BlogDataSource` per Konstruktor. `getBlogs()`, `addBlog()`, `updateBlog()`, `deleteBlog()`, `toggleLike()` (entscheidet anhand von `likedByMe`, ob geliked oder entliked wird). |
| `InMemoryBlogDataSource` | *(eigene Klasse)* `BlogDataSource`, die die Blogs im Speicher hält. Startet mit den Beispieldaten aus `sample_blogs.dart`. |

### Darstellung und Allgemeines

| Klasse                      | Funktion                                                                                   |
|-----------------------------|--------------------------------------------------------------------------------------------|
| `BuildContext`              | Position eines Widgets im Baum. Wird für Navigation, `MediaQuery`, Dialoge usw. gebraucht. |
| `EdgeInsets`                | Beschreibt Abstände (oben, unten, links, rechts), z. B. für `padding`.                     |
| `Icons`                     | Sammlung der Material-Icon-Konstanten (z. B. `Icons.edit`).                                |
| `InputDecoration`           | Gestaltung eines Eingabefelds (Label, Hinweis, Rahmen).                                    |
| `AlwaysScrollableScrollPhysics` | Liste lässt sich immer ziehen, auch wenn sie kürzer als der Bildschirm ist (nötig für `RefreshIndicator`). |
| `NavigationRailDestination` | Beschreibt einen Eintrag (Icon + Label) in der `NavigationRail`.                           |
| `TextStyle`                 | Schriftgestaltung (Größe, Gewicht, Farbe) für `Text`.                                      |

### Theme und Gestaltung

| Klasse          | Funktion                                                                                                  |
|-----------------|-----------------------------------------------------------------------------------------------------------|
| `AppBarTheme`   | Einheitliches Aussehen aller `AppBar`s (Farben, Titelschrift).                                            |
| `CardThemeData` | Einheitliches Aussehen aller `Card`s (hier der Aussenabstand).                                            |
| `Color`         | Eine Farbe als ARGB-Wert, z. B. `Color(0xFF2E5E8C)`.                                                      |
| `ColorScheme`   | Farbpalette der App. `ColorScheme.fromSeed` leitet alle Farben aus einer Grundfarbe ab (hell und dunkel). |
| `TextTheme`     | Definierte Textstile (`headlineSmall`, `titleMedium`, `bodyLarge` …), die die Texte der App verwenden.    |
| `ThemeMode`     | Wählt zwischen hellem, dunklem oder System-Theme (`MaterialApp.themeMode`).                               |
| `ThemeData`     | Gesamtes Theme der App (Farben, Schriften, Komponenten-Themes). Wird an `MaterialApp` übergeben.          |

### Internationalisierung

| Klasse                        | Funktion                                                                                     |
|-------------------------------|----------------------------------------------------------------------------------------------|
| `AppLocalizations`            | *(generiert)* Aus `lib/l10n/app_*.arb` erzeugte Texte. Abruf mit `AppLocalizations.of(context).save`. Platzhalter wie Datum und Zahlen werden passend zur Sprache formatiert. |
| `GlobalMaterialLocalizations` | *(material_ui)* Übersetzungen der Material-Widgets (z. B. Tooltip „Zurück“). Eingebunden über `GlobalMaterialLocalizations.delegates`. |
| `Locale`                      | Eine Sprache, z. B. `Locale("de")`. `MaterialApp.locale = null` folgt der Systemsprache.     |
| `LocalizationsDelegate`       | Lädt die Texte für eine Sprache. `MaterialApp.localizationsDelegates` listet alle Delegates. |

### Tests

| Klasse / Funktion | Funktion                                                                                                  |
|-------------------|-----------------------------------------------------------------------------------------------------------|
| `Mock`            | *(mocktail)* Basisklasse für Mocks. `class MockX extends Mock implements X {}` ersetzt eine echte Abhängigkeit. |
| `when` / `verify` | *(mocktail)* `when(() => …).thenAnswer(…)` legt das Verhalten eines Mocks fest, `verify(() => …)` prüft, ob ein Aufruf stattfand. |
| `testWidgets`     | *(flutter_test)* Test, der Widgets in einer Test-Umgebung aufbaut und bedient (`tester.tap`, `pumpAndSettle`). |
| `InMemorySharedPreferencesAsync` | *(shared_preferences_platform_interface)* Speicher im Arbeitsspeicher statt auf dem Gerät, damit jeder Test mit leeren Einstellungen startet. |
| `IntegrationTestWidgetsFlutterBinding` | *(integration_test)* Lässt `testWidgets` auf einem echten Gerät oder Emulator laufen statt in der Test-Umgebung. |
| `MockClient` | *(http/testing)* `http.Client`, dessen Antworten der Test festlegt. Prüft Methode, URL, Header und Body ohne echtes Netzwerk. |
