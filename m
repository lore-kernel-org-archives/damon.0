Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663127;
	b=fWoLETpgUUu6atDklLwBNVXEH3IpTIWoKsqRHsZyfHYgxGUaJjL7FubvVrKzwsTUotHI
	 PRJxM93lbcoQXld6TPTPHgY6iM8J/LwkI1gx9WOwOiDGHhWtb8Xkjn3YxgiV1ZRZ7dsST
	 iNvIZZJWZ+psyKYZaIFTryidFNsSGEU8JWjEoPJbvcst8T6eROKmC54tiAU+Mhfeq5KUi
	 kY5ItF5yjeVxPnv0AzPgcqMMoknRpPZph8EppDCT5bzMkzeCGAmy7c6DXm2ZIYFdES9ps
	 +dRujeTb4ichgyZ84lt17q2IzpzmUVngqL/9GTxRwYvmVJEueGt1GOegpFEPfZQ3btw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663127;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=c/PMs0pwSHMmHTXfrQc/XZUzwiFixlDlmg3GGBJU9PU=;
	b=LezBh3L9+b+MmquZUH6tgkIzs4BBIdbmGtOnZOxu+FMC1AKuYw1PttkehRVoCpC2XRSb
	 hYtk7l8K6R2jIb7p9jUvuaUVJx2WOiUiczX4SRx/iOZKYkrjO3s6zZ5J7YfixtrntwGUQ
	 X7qQJiuTsD5SD8ijQr9pra+54VuNjBB8TtjRpgSy8eJrJt7YV9bzuc7+tWNww9KOsAhzJ
	 lNUyU1XBxeCE7E1FVR9R0Dskxr+/t/V3xIGW3Nwgnf1EOfX5aJAUtlZvJSF8hNSWvn93w
	 VA2s6zbaJpzbF3zdh+MwepNN+Sq85k1BqNRU4biS0zEHWmnabvAWW0SREbOLgv3BKYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="AvO/M12e";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43A80606A31D
	for <damon@lists.linux.dev>; Mon,  7 Dec 2026 17:05:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AvO/M12e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC6A41F00936;
	Mon,  7 Dec 2026 17:05:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796663127;
	bh=c/PMs0pwSHMmHTXfrQc/XZUzwiFixlDlmg3GGBJU9PU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AvO/M12eCVkClxghMDX5iMKr662pNtBb2bTLZsOHNOBw7mrXKp3wcUmvVRwUod1KK
	 y2zLq/nqkBJdHQKJLz1AtNIHunKzsTQQk+YtITFrRSaQwkzGnL87gpj/DPVLIGp5jt
	 ykm6oOZ1cx2GYf9vUhDHo1iDUET3/etFAifXxSrhc7o2rEuLmDGtU0xGsJodHGsq3C
	 4YD1AXcBRUkPLNhncX3xxkQfMzZyWbznt5SfLl9qCpahCAYPyhTPNWRE9vDrGdOu6Z
	 LHb3+tJYJGbPRXOn6fQoFJoQ0RIiD5s0tggtTekAEYZvST9p0IOGKzGQd/kQObhT6A
	 3pZU0fNBaSz0w==
Message-ID: <sashiko-outbox-254541@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/4] mm/damon/paddr: prevent address wrap in action
 walks
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>
Cc: damon@lists.linux.dev
In-Reply-To: <20261207151050.88453-1-sj@kernel.org>
References: <20261207151050.88453-1-sj@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:05:26 +0000
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list

Sashiko has reviewed this 4-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207151050.8845=
3-1-sj@kernel.org
