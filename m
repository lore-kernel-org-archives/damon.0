Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744056;
	b=qOISX/N/KzOgHHTD4pug4Q3dV6Y0jiVUL3BebMEvovvG2Z0VgPePucv7zHiQxYDs+B3L
	 GbOm45ZcwJfOZDc+N/fDqOGVvwTyD51TRD2JRGZaLrVpw9VWMRAeOrytRsHqlXxTzn0N4
	 eogGR4qHEr7El7a0iqssplYp1cTxR8NdyrYUcQC3G+pG0GGaa5QJ+ae4VUUmWPc1okysY
	 gfAVs/sw5FDP7o1xan5ze53pj603GmXUxNfNK6rHDSJ4idrwtPnbLGx8X6xWwY168Gb93
	 lhFzVE6p2Z141uWzNFgxoAL2BQttofjgEwPwz6FGpowr1ifRAIPr/El8Zs8IhRAeYJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744056;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=y7pwDSdNq8p9J1SeaV8gsrsXAOBmiWoNzyzu1Cl9KrY=;
	b=Lv1OMDQFMsxeiWeB8OvW0Qzl5o4dlujjbWQncSqQCC24Zt6fU5gh7wUTF9o2/budEjQJ
	 9RyGdZ4nMRTLUZvu9YJhyPRpWVgtGIOxH8FAPanRtYBuHWDgEt5Aygov3Q0YXj+nikxBH
	 1TFMAJs8OluTy3FnINJdUYZFQMoVchNjxWql/7QaTib/6eB8WmSE5gikJLwJUHJrTjl7K
	 y5Y1/q9FUvRyO9S7yvBEfCjHmg43axkhTiJBOADKuRisEDNdFsgf0pUAS3lu+yrbky0Mq
	 lKyQVAthrvWfOySFL018yNQeNB9U8g5P1AXEbHM5LWptHaFapIZygXLQDU0Ry/LSIuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DI1CicYQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE976606A69F
	for <damon@lists.linux.dev>; Tue,  8 Dec 2026 15:34:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DI1CicYQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38C631F0092B;
	Tue,  8 Dec 2026 15:34:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744056;
	bh=y7pwDSdNq8p9J1SeaV8gsrsXAOBmiWoNzyzu1Cl9KrY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DI1CicYQRZvAII5vCXh7L6INN8O9wrM7RWZEtcXSeC8ynNzx1DKFTIWWr0G5EHMwD
	 TBWjp9At2YojZk6+Hpx6aaP1yAIQFuh6BMQEGskGR9jpz0+zvPqkxOxHXHvYYIeYpG
	 2LcoJnoO+uCXkl0V/a/pTyKrln5sPPiFjFvAyjUp93IlkV0Iq9+gNdY6U/tUjnUkfM
	 24Yfqhrs1IhQHLqoOYDy3hrtgMXvGMRjbvxJc+MbfO4CIJeK/Mm1zNN8o2m6iUeV1i
	 awsJN89FwME0clcfS/cKtHHwiudfsjxehBZ8/K+cHP537hE3k2k5akQ7Ojy9k/bKPz
	 gxHPHC0bPkFvw==
Message-ID: <sashiko-outbox-256909@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH mm-hotfixes-unstable v3 0/2] mm/damon: fix infinite
 folio walk loops from PHYS_PFN() info loss
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>
Cc: damon@lists.linux.dev
In-Reply-To: <20261208151554.96430-1-sj@kernel.org>
References: <20261208151554.96430-1-sj@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 15:34:15 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208151554.9643=
0-1-sj@kernel.org
