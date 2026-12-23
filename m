Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798057971;
	b=wkJ3oGceAoR/2VxaKyNTR8Yoy+263vDLDL/Qr+lr29LA6RCankMdIcY2jf4WalzxtOwq
	 Kb24LIkb8Ru6EkdnzgheG/wkya8NaTD46lavS6l73/WCcjLWUDztzm0YFHlbnBHWm6q72
	 kpgh5m7xmhcRX8kMMTvrMBCiBW7XlD28nDkT6/lfWSO1cAmHHS5lhx1Tb/tMa4+o49kgI
	 wB8kKjLP6fmQWu6DKDWSWHxjccP/CTd2kxTob/hHF3H5Kaq1viqV+YMZAXXA+vXu/WUZ2
	 WSOA9OzmD2yVXF+Y1ofDvQjqn0rzKhb+3ukFg6V1Tq+6BqDzHQuZmwNEb0cUEPSfy2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798057971;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+7HVa98PI5hfohXJhOkZmfsCEO+w7P1qjze6NbZjruc=;
	b=zK9QGaKkWYV5byDCSo5ZcggAIo4PUko+3uJDHHukP4+OYQDEXWbYIfhGrYTu/ulSdBEE
	 2SyaCZgnXcWou33GFcOvL/NRaJiXZVKRKEreJmMFwHihf+U6hJMS03G4CxG4pb2WvKPIm
	 kfv1iUBE7GUJTFZdfPo1lRS46/P14ZC6QjVlJpRvBZM9r6dG+cjcvYfI23iYBafkdTuca
	 15EnKjoxRLM23SxMgLri9JzvJ80Q6adweeZFrPHQXOHJ9JtB0KUMKW07kUSeD/pTEfgoF
	 2AZVuHFJ9wQ0q7jIJ5BiT/iV4rLRB7Q3ecBfkD2lVFDzkOIDtLcINJCusbCAD5alTHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BqI6+/Zv";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7623D606A31A
	for <damon@lists.linux.dev>; Wed, 23 Dec 2026 20:32:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BqI6+/Zv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 008581F000D9;
	Wed, 23 Dec 2026 20:32:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798057971;
	bh=+7HVa98PI5hfohXJhOkZmfsCEO+w7P1qjze6NbZjruc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BqI6+/ZveNs8BiSr97GDq7MhDrO59cxEf2rupUASfly4kCMb3ryeOzFwJGA3/cHS0
	 8FRPlijeIXoN0Ux8WQvM62G+j/ux2hhdwDluPAFbzBJGW13iW/qQLM4uCZkiA18LjI
	 Nrp1x/1zhCUCdmuGTpxhDQVNIpXxMKbSiWeoRVAUTdrZptdaA+u5cQOdhfPP+jgV/3
	 CUgnztX9eWdTHTTw6m3lt1dh47GOx7UzTSD3cM3HFs0YEfUDGV9gof3ckrH4XoUgbe
	 wKBihE1IAOcMwy6JefvxKNw8qXDZJohp3ApgbeSDzcy5qOx6b50o7xHkWfN4hFjMBi
	 DvEDy5cOqoV7w==
Message-ID: <sashiko-outbox-286574@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/damon/paddr: keep the workingset classification on
 pageout
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arijit Desai" <arijit.desai@crusoe.ai>
Cc: damon@lists.linux.dev
In-Reply-To: <20261223-damon-paddr-ws-v1-1-fd46b02824e1@crusoe.ai>
References: <20261223-damon-paddr-ws-v1-1-fd46b02824e1@crusoe.ai>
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
Date: Wed, 23 Dec 2026 20:32:50 +0000

> From: Arijit Desai <arijit.desai@crusoe.ai>
>=20
> Under MGLRU, damon_pa_pageout() clears the workingset classification of
> a folio before paging it out, so memory PSI does not count its next
> swap-in.  Keep it, as MADV_PAGEOUT does: clear the young bit, then cap
> the refs at LRU_REFS_WORKINGSET.  The classic LRU is unchanged.
>=20
> Tested with a 256 MiB anon slice made workingset, paged out by DAMOS
> paddr, then read back.  Before, no swap-in was counted in PSI.  After,
> every swap-in was counted, as with MADV_PAGEOUT.
>=20
> Fixes: 65e4e46b5c31 ("mm/damon: convert to LRU refs based operations for =
MGLRU")
> Link: https://patch.msgid.link/20261209-mglru-fg-v9-12-9a20fce0c70d@tence=
nt.com
> Signed-off-by: Arijit Desai <arijit.desai@crusoe.ai>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-damon-padd=
r-ws-v1-1-fd46b02824e1@crusoe.ai?part=3D1
