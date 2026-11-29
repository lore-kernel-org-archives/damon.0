Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795979309;
	b=xp75euRb+Gd0cOguH9vwR5/XDTN7zckwQgXQmG8i9wzNpXMM7yDHd2GQLtFo3gv3hI03
	 KUUraA0o3MaOawKWGhWJt+K2sOGp6uOQ5ybR7NIK3PidV12oQVn0V4L96A55SaE9A27ag
	 ezOSLf7sJXak7DGwsKG1+QFlEsYXC5ZoNOdyPZDe66vQNTRpzOdEQQYmk2kVfk8Vh/kq6
	 fuPwDV9rVR6CUHk+RCmU6UF2g6lBT0Cx1M1eQQmEsaD5ZJJX8b5JGg3BRHQ/TwTWaXdEA
	 4l67GC3TOb/B3o4cv/uWqNrjgIVuEy8qCQL68Q5CRidsqzGzYObMYQ8XidhKdLLZsCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795979309;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oh6Ilx9xsAu2ipGboV71grCrNvNdR5HeSw+DvJd9QrM=;
	b=buX7RA6cAubGM1PVnIRxdBCmjGyGEU08m8TIWQsPr3v/xWjC1jde4yKWvl3yF2TxLV2u
	 qM2sqlZn1XAVS+X9DsDqKv9eveV4Dp1uNNPiJ+5oqdSJryeePFogE+9pPff/op73Vt5n8
	 g2tg6fXYqITPxQBSbyl3d32FsYgM/g1wz5UDqRkf7f6k4u7pYBmlY9y2EgS6cpMpp6i5b
	 oBzKASwt+WAVwZQo0PIvWPpy5yoVtb13Oz6juEAheuYkreInOKjtp3WNcGHvAVz3u3n/A
	 lzOaXTXq6PM6Vu2oOnP09nxrvsbBEeUe1uwgb2D5m5Qxliw685Ooa6snpsxQh7CbJjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OdcSOUp+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DBBC606A31C;
	Sun, 29 Nov 2026 19:08:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OdcSOUp+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D10501F00896;
	Sun, 29 Nov 2026 19:08:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795979309;
	bh=oh6Ilx9xsAu2ipGboV71grCrNvNdR5HeSw+DvJd9QrM=;
	h=From:To:Cc:Subject:Date;
	b=OdcSOUp+4K5jtamx3DAaOGiNe/ovtQZBq7hPUCsZSxzd4YN0Opo6hbvptybG/lTjS
	 g7jYQWwLekTxK8t9XM33DdNiy5/lVmpeViXhCouySay/3fEdDExFDCQclS11iqdPRW
	 sxiLKysPSmJw7BFPgdqy842CS2PTDx8FRAExfe7bI7b1vISFQ4fbkyUBp6H9kL37Rj
	 b0ADldCkjboteIBDv5h+zf07IMILrsHaN0/idGKZNUGXQdx9I6Ky13WOYTgb2FpHin
	 NHy+PEe1vyZCaQfqaBOcFP0Pd03ON9HFrUbqE5dSpK/rqHlG/Ufzjcul/lxwpPtMSh
	 8lKkUL6x0/ZwA==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	Brendan Higgins <brendan.higgins@linux.dev>,
	David Gow <davidgow@davidgow.net>,
	damon@lists.linux.dev,
	kunit-dev@googlegroups.com,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH 0/2] mm/damon/Kconfig: update documentation for features and kunit scopes
Date: Sun, 29 Nov 2026 11:08:14 -0800
Message-ID: <20261129190821.91390-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

At the beginning, DAMON was doing only data access monitoring.  DAMON
evolved a lot to do many more works in addition to the access
monitoring.  Kconfig documentation is not updated for the fact.  It also
does not clearly explain the kunit test scopes.

Update the documentation for all features via patch 1.  Clarify the
kunit test scope via patch 2.

Changes from RFC
- RFC: https://lore.kernel.org/20261128230153.590355-1-sj@kernel.org
- Fix inconsistent prompt: s/Kunit/KUnit/
- Collect R-b: from Enze Li.
- Rebase to the latest mm-new.
- Drop RFC tag.

SJ Park (2):
  mm/damon/Kconfig: update for features other than access monitoring
  mm/damon/Kconfig: clarify kunit scope of kunit configs

 mm/damon/Kconfig | 33 ++++++++++++++++-----------------
 1 file changed, 16 insertions(+), 17 deletions(-)


base-commit: b7ee96f81dbca196a4aed69e280a444e8369dac2
-- 
2.47.3
