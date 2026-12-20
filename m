Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797796414;
	b=dJzo4EXStn4paU+Bvfkrrdid4kFSAu29XdqaNZUIXLpAmp9oOSMpc+z+WN1u6O0NmCSd
	 fY3COL5nh+Rp/xL4QG0fl9mpsp9SaZmkFE3hjNwRnA1kFq8PbgTLHJ2B/Q8pQXBRGOOZe
	 JWwb162wlBC/Nyjo6kWax9NVtU6/jZ+8M9flVCkNBXrb+r/ej5b+EJ3sj8fYlQh/pzSkv
	 /ycw7iKjlPKFjRswzy2LNDM9vwhe0aM9TodyTnNZs/6VbcU+ilHA7STIUs6rU8ToP4sRO
	 01TF3GLKAuZQehb4l8WDd1k71aluuiOaaRCvJxlNKfzZvjYkL/2/qSd0K4vyi1kb/VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797796414;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nUzvssua9x4gQ1BCGn14aqUj+6Paw21DfSBoe59KT6Y=;
	b=ZXzwg1Wlp0rgsumZPZxowHN4ARUJ98UWb/jCW/lbZ+DiUXQ1Ra+44/9Q3at3qP3W0iXT
	 E7MMq4H/khKCiryWdDNDjolo74Nfb1yDt4aad5IOd0pj1o7egRUqQ9Waej5wIie6kJ3Ti
	 w0R/xaE5GGJTD63WuPDj/Gh7rBbjJNh4zO+enQhXyS2FLXRnUK5JtvZ+ifrk20PRntLoq
	 Wgp4znQtWN+r7BS0yWfufLyO4EHjb83im4A3FJCgwEOvMMnTfTO3Vymw2A9LBncfa/StX
	 4GjYjVLmuTMqdmtVFfgibLkcXwbYgYqpw5n54VCwHxZfxHq43TWXJa63AmQnyLizZmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GBszwQX8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CC7B606A31A
	for <damon@lists.linux.dev>; Sun, 20 Dec 2026 19:53:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GBszwQX8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FB781F000D9;
	Sun, 20 Dec 2026 19:53:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797796414;
	bh=nUzvssua9x4gQ1BCGn14aqUj+6Paw21DfSBoe59KT6Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GBszwQX8M/zFMTe2pTBk9pc9EjQYzHfjMEv1fNu/QN4Ywq39J25HI/0JoXKKMCUxQ
	 cVbHbndokW4HzUnzahpUE3JGsjsbDZogm9Di3HMIFaD77tPRc7Ty8uAq6ykvGrM2zi
	 byu2gOty2bWFm+al3b9sL7MtugRDoapSPCyyi+kW/5zLtw2Fo48I1/hcKa6zOUZ4V1
	 jTpl7f43OTCjatCoLTJGmjxSBAU6S6V4OnVqHJUvzFSIVF1B7DW0iQOnrO0VXhGKlP
	 LHeOPRyvGoNoZ5uAeiPYm1ORisyX+SzFtQXqJKSrQ0mBCuNgxsggMyzA1CNjQ3QiRJ
	 uwk847EQP+LBA==
Message-ID: <sashiko-outbox-280650@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/2] mm/damon: factor report queue helpers and tests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ravi Jonnalagadda" <ravis.opensrc@gmail.com>
Cc: damon@lists.linux.dev
In-Reply-To: <20261220193713.65239-1-ravis.opensrc@gmail.com>
References: <20261217205845.42772-1-ravis.opensrc@gmail.com>
 <20261220193713.65239-1-ravis.opensrc@gmail.com>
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
Date: Sun, 20 Dec 2026 19:53:33 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220193713.6523=
9-1-ravis.opensrc@gmail.com
