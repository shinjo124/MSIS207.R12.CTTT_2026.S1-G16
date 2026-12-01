import { useEffect, useState } from 'react';
import { apiRequest } from '../../lib/api.js';
import { getLanguage, t } from '../../lib/i18n.js';
import PlaceIdeas from '../trips/PlaceIdeas.jsx';
import ProvinceMap from './ProvinceMap.jsx';
import { placeCategories, provinceName, provinceSummary } from './explore-data.js';
import './explore.css';

// One province: its summary, the places worth visiting (catalogue), and more ideas from Google Maps.
export default function ProvincePage({ destinationId }) {
  const [province, setProvince] = useState(null);
  const [places, setPlaces] = useState([]);
  const [status, setStatus] = useState('loading');
  const [error, setError] = useState('');
  const [category, setCategory] = useState('');
  const [ideas, setIdeas] = useState([]);
  const [failedPhotoUrls, setFailedPhotoUrls] = useState({});
  const language = getLanguage();

  useEffect(() => {
    const controller = new AbortController();
    setStatus('loading');
    Promise.all([
      apiRequest(`/destinations/${destinationId}`, { signal: controller.signal }),
      apiRequest(`/destinations/${destinationId}/places`, { signal: controller.signal }),
    ]).then(([destination, list]) => {
      setProvince(destination.data);
      setPlaces(list.data || []);
      setStatus('ready');
    }).catch((loadError) => {
      if (loadError.name === 'AbortError') return;
      setError(loadError.message);
      setStatus('error');
    });
    return () => controller.abort();
  }, [destinationId]);

  if (status === 'loading') return <p className="empty-state" role="status">{t('Loading…')}</p>;
  if (status === 'error') return <section className="panel empty-panel"><h1>{t('Could not open this place.')}</h1><p>{error}</p><a className="primary-button" href="/explore">{t('Back to Explore')}</a></section>;

  const name = provinceName(province, language);
  const categories = placeCategories(places);
  const hasPlacePhoto = (place) => Boolean(place.imageUrl) && failedPhotoUrls[place.id] !== place.imageUrl;
  const visible = category ? places.filter((place) => place.category === category) : places;

  return (
    <article className="province-page">
      <a className="back-link" href="/explore">{t('← Explore')}</a>
      <header className={`province-hero${province.imageUrl ? ' has-photo' : ''}`} style={province.imageUrl ? { '--hero-photo': `url("${province.imageUrl.replace(/"/g, '%22')}")` } : undefined}>
        <p className="eyebrow">{t(province.region)} · {province.adminLevel === 'city' ? t('City') : t('Province')}</p>
        <h1>{name}</h1>
        <p>{provinceSummary(province, language)}</p>
        {province.mergedFrom && <p className="province-merged">{t('Since 2025 this includes the former provinces: {names}.', { names: province.mergedFrom })}</p>}
        <a className="primary-button" href={`/trips?new=1&destination=${encodeURIComponent(province.id)}`}>{t('Plan a trip to {name}', { name })} <span aria-hidden="true">↗</span></a>
      </header>

      {province.latitude != null && province.longitude != null && (
        <ProvinceMap center={{ latitude: Number(province.latitude), longitude: Number(province.longitude) }} places={visible} ideas={ideas} />
      )}

      <section className="province-places" aria-labelledby="places-title">
        <div className="province-places-heading">
          <h2 id="places-title">{t('Places worth visiting')}</h2>
          {categories.length > 1 && (
            <div className="category-filters" role="group" aria-label={t('Filter by type')}>
              {['', ...categories].map((item) => (
                <button key={item || 'all'} type="button" aria-pressed={category === item} onClick={() => setCategory(item)}>{item ? t(item) : t('All')}</button>
              ))}
            </div>
          )}
        </div>
        {!places.length && <p className="empty-state">{t('No places listed here yet.')}</p>}
        <ul className="province-place-grid">
          {visible.map((place) => (
            <li key={place.id} className="province-place has-photo">
              <figure className={`province-place-photo tag-${place.category.toLowerCase()}`}>
                <span aria-hidden="true">{place.name.slice(0, 1)}</span>
                {hasPlacePhoto(place) && (
                  <img
                    src={place.imageUrl}
                    alt={place.name}
                    loading="lazy"
                    onError={() => setFailedPhotoUrls((previous) => ({ ...previous, [place.id]: place.imageUrl }))}
                  />
                )}
              </figure>
              <span className={`place-tag tag-${place.category.toLowerCase()}`}>{t(place.category)}</span>
              <h3>{place.name}</h3>
              {place.address && <small>{place.address}</small>}
              <p>{provinceSummary(place, language)}</p>
              <a href={`https://www.google.com/maps/search/?api=1&query=${encodeURIComponent(place.mapQuery || `${place.name}, ${name}`)}`} target="_blank" rel="noreferrer">{t('Open in Google Maps ↗')}</a>
            </li>
          ))}
        </ul>
      </section>

      <PlaceIdeas key={province.id} destination={{ id: province.id, name }} onResults={setIdeas} />
      {(() => {
        const credits = [
          ...(province.imageUrl && province.imageCredit ? [{ key: 'hero', name, credit: province.imageCredit, license: province.imageLicense, url: province.imagePageUrl }] : []),
          ...places.filter((place) => hasPlacePhoto(place) && place.imageCredit).map((place) => ({ key: place.id, name: place.name, credit: place.imageCredit, license: place.imageLicense, url: place.imagePageUrl })),
        ];
        return credits.length > 0 && (
          <details className="photo-credits">
            <summary>{t('Photo credits ({n})', { n: credits.length })}</summary>
            <ul>
              {credits.map((item) => (
                <li key={item.key}>
                  <strong>{item.name}</strong>: {item.credit}{item.license ? ` · ${item.license}` : ''}
                  {item.url && <> · <a href={item.url} target="_blank" rel="noreferrer">Wikimedia Commons</a></>}
                </li>
              ))}
            </ul>
          </details>
        );
      })()}
    </article>
  );
}
