Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542203;
	b=t2USe7K4aastu7jlQ3l3c9HwBbOz7B3xpXxEiDuUWQj59mXPEWIWyZN+htp8Z+04K1XX
	 0XW7NP+vC8fXHPlAcJif3VJNF6uGm7oktOa/IemkefkPApdQZhJ+Orc2m0Nxgm2QZ7Vsj
	 Bt1GnnRjdfs7Xk3BpOk0s6YoPZY6Eh85+x2IuK86Brjx5SZC7DF4F+WZblqe/TrefnrZj
	 oSfHoIDSzwpIRr7NdS8idXPIzix1Yv7dncvmIMaQboOjpQGu0kkeVQZpyhDVi3JYQ5Tqw
	 NdY6kEUOhI686lhJPM779bb8VdI/44vauseTEehCxNqSNuD35+7vA0W/iUhRLfrj28w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542203;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cLSA5zLc3tRnMKdTgNYQ8cI6Y4NpWPAUlUETPwXE1Ns=;
	b=wodauanMGMYhPTGpS1OLJ0eut3l2u5eQL51eObwO1zX3NOe0rWqS1zqfeEvmLWHMFCJ0
	 GPS4IXfDkVSPDPL2fCgSUhCvRCzrOwsCPgk3zcrqJKt2+29yd0KVPfeVIyr5qUW67sJTs
	 Z86VPNXbiEiHAysyuvw6SQNKl9G/6dlnskxcNerFDxap+5Urmoft7tPvEXlGDJpnYCJAQ
	 Emyg3m16mKpIj7IleN/Vahw79XgcH4aNcnXGodGLuDRG7y/3rvvLlv1YpQ7eFGNFKXfRO
	 Zfvapi7xlJet5IdUMpw9NbXvelDzVXzvZfbPhQOrGKRZB/x57iFVXYqqwmz4TQetq6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XQXSF14G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6230B606A33D
	for <damon@lists.linux.dev>; Thu, 17 Dec 2026 21:16:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XQXSF14G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB0101F000DB;
	Thu, 17 Dec 2026 21:16:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797542203;
	bh=cLSA5zLc3tRnMKdTgNYQ8cI6Y4NpWPAUlUETPwXE1Ns=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XQXSF14GlgfdN79dW4pVzVCh5mMzD/qznQS5vFgcdOTLB9xD4YWQU1z11lsdYFb2j
	 fZQv0reQxR8j9IRcgYTKAOc1u7sE08BonW8wZdb2xAF7OZhgaoknfQsglmnTAbks8J
	 41A+CTWnkryg66mqwwhh9Ud8tvs1firJUkavuOmX3XHSdvkqdodmmNmdP8mj6RQacH
	 xeYoczRX/RPLF2f2dle2/kYf5CxKE0DWwShJporNbeUtHOw8Dkfn6dX5hPb7DSbdeL
	 AdWeeJAhXT/d5N0ndT49OqacAjFepO+/ZCKpdGA2vSlO1Hz3cmoWjho1CNWPEjlA/U
	 5VPITJ4RsYMgg==
Message-ID: <sashiko-outbox-276229@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v5 0/6] mm/damon: PMU-agnostic hardware-sampled
 producer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ravi Jonnalagadda" <ravis.opensrc@gmail.com>
Cc: damon@lists.linux.dev
In-Reply-To: <20261217210002.42911-1-ravis.opensrc@gmail.com>
References: <20261217210002.42911-1-ravis.opensrc@gmail.com>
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
Date: Thu, 17 Dec 2026 21:16:42 +0000

Sashiko has finished reviewing this 6-patch series:

- Patch 4: no issues found.
- Patch 1 ("mm/damon/core: publish report queue slot before adva..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 2 ("mm/damon: add hardware-sampled memory access reports"): 5
  potential issues (2 Medium, 3 Low)
- Patch 3 ("mm/damon: add perf physical address sample producer"): 12
  potential issues (2 High, 8 Medium, 2 Low)
- Patch 5 ("mm/damon/sysfs: expose perf_event config and stats u..."): 2
  potential issues (2 Low)
- Patch 6 ("mm/damon/sysfs: arm and disarm hw_sample perf producers"): 7
  potential issues (1 High, 5 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 1-3, 5,
and 6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217210002.4291=
1-1-ravis.opensrc@gmail.com
