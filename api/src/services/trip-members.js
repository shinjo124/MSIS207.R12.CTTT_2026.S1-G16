// Everyone on each trip: the owner first, then invited members by join order of their account.
export async function loadTripMembers(db, tripIds) {
  if (!tripIds.length) return new Map();
  const placeholders = tripIds.map(() => '?').join(', ');
  const [rows] = await db.execute(
    `SELECT tripId, id, name, username, avatarUrl, isOwner FROM (
       SELECT t.id AS tripId, u.id, u.display_name AS name, u.username, u.avatar_url AS avatarUrl, 1 AS isOwner
       FROM trips t JOIN users u ON u.id = t.owner_user_id WHERE t.id IN (${placeholders})
       UNION ALL
       SELECT m.trip_id AS tripId, u.id, u.display_name AS name, u.username, u.avatar_url AS avatarUrl, 0 AS isOwner
       FROM trip_members m JOIN users u ON u.id = m.user_id WHERE m.trip_id IN (${placeholders})
     ) people ORDER BY tripId, isOwner DESC, id`,
    [...tripIds, ...tripIds],
  );
  const byTrip = new Map();
  for (const row of rows) {
    const tripId = Number(row.tripId);
    const list = byTrip.get(tripId) || [];
    if (list.some((member) => member.id === Number(row.id))) continue;
    list.push({ id: Number(row.id), name: row.name, username: row.username || null, avatarUrl: row.avatarUrl || null, isOwner: Boolean(Number(row.isOwner)) });
    byTrip.set(tripId, list);
  }
  return byTrip;
}
