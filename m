Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923635;
	b=R2AdCEUiT69GfFQUIlAQMyMQdhZoZoK1md1fN/wtwMuZ4YJHjPI+YoItPof1+MjDBKV+
	 PHYoVADLFT5qXKZfanO/kMiT9jOhf5031vGOP/U0JhirWj0u34lni6rJn/CBVGc2FsaJL
	 bRbzsZzLoeTX2UmmCTGvb5tc0tvLBp5H1vv9WzVzOWvi+OlErQDBMSiI1MfRXqCX+ND1D
	 g59ABX13MEKf6JbZJXoL7l7Ajxd8uVreh3DRC1Q7il6F6KOoCPG5AV4PAY9RTcg2MfAa6
	 lWX67gMXkbGNWAITsOFCxwnx6lMKhAyE4+NMOgjEGIwZfjJkCb1C1u+eS3Ee/YX7d7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923635;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Z1i4KjAopVRBiFhgZCJWRKPBhdcr8eJWCvlv/BRCKzc=;
	b=Ju7T/pipBISRtsffPAyb2sIpnszvvgX1KUUszuFQ7Z+zfPTg7VjrJfPrBMDF9EIwg2yX
	 goA/ss6K4iCqwDIHCdzA7tzBMjPqDUnv2B8ww6SRCVvhzOZ/E23cjD/JwpDupzaJlCZXZ
	 B3k5EhLCiTzO3ft0EEpQjK1ZAAkwdGPMP6ydBw2iLQGmTJDwB0jlN4N426YtdN0r3rpvL
	 SeWqtUSbw9cnvVU2qrzOgV/+gd368Zg5UmaBusWJp0sni8U5E+1QoGdyzFtMIOYJCzUQ+
	 IrMGx4v1Hu5EbYWVjdoTb5KVKA24P8cva/mS2+99srQeD0DOkZp8rba1FobACB/Enxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DQ/XSZYI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 960BD606A31A
	for <damon@lists.linux.dev>; Thu, 10 Dec 2026 17:27:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DQ/XSZYI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62D911F00936;
	Thu, 10 Dec 2026 17:27:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796923635;
	bh=Z1i4KjAopVRBiFhgZCJWRKPBhdcr8eJWCvlv/BRCKzc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DQ/XSZYItKcaAkwa6nvCjRsA1eOUvB1VMHBaOdXQ4G6cYsMz57N8X3NrcOUUeZzeg
	 xvy/x1PMtrw01RHBNNm1vsBVFcyWwLdOJKXXYrh0e9lKShpqwq57G/14cz07nlHl2p
	 UYEkwGhgd6O+i7aWccq5kb1sbNsov94GF8uiyrSQK7/MisimHCd/8lmSr+wvRt76sA
	 kayeBeLkaKDtXJsdX06WBgWqYfxccPOSzFPFqQZ/W+ubAJ3g5uIwdqkrBqnLLu4PXL
	 uEVxoYJAD2c2S9HCegTCg2UiAqrQ0PZwk65Y4QmcYq2lY11bJr6n5UMw6OvYgXST0D
	 MZv5ec+DBGyqA==
Message-ID: <sashiko-outbox-261745@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/mglru: clear the idle flag on explicit folio
 accesses
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aveline Noir" <jm5905938@gmail.com>
Cc: damon@lists.linux.dev
In-Reply-To: <20261211-mm-mglru-clear-idle-v1-1-935825d3a967@gmail.com>
References: <20261211-mm-mglru-clear-idle-v1-1-935825d3a967@gmail.com>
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
Date: Thu, 10 Dec 2026 17:27:14 +0000

> With MGLRU, folio_mark_accessed() returns right after updating the LRU
> refs and never clears the idle flag. A buffered read of an unmapped
> file folio leaves no young PTE either, so page idle tracking and DAMON
> paddr monitoring miss the access.
>=20
> Fall through to the existing idle clear for MGLRU as well.
>=20
> Fixes: ac35a4902374 ("mm: multi-gen LRU: minimal implementation")
> Signed-off-by: Aveline Noir <jm5905938@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-mm-mglru-c=
lear-idle-v1-1-935825d3a967@gmail.com?part=3D1
