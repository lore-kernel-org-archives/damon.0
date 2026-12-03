Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310840;
	b=028V/tevAaAVmKlXjghNrN10YuVRjkDVYsHisW2Mdo8m4ACFsfCsjXGzgSPlVDKuKqUa
	 JW+AR70ZaK4qpY8HRGLsrjPpUqCyaxsZcE36cu6cZ4ZAO8dP4UuRQ6NFcVl7eYlYNnjKu
	 cSPcE3uBqbMjXjF5yvRpyZLyU8N04qJEqGRH7ja+iibDGeP/LGKkP2wjIHzwrdOhk/5po
	 9Ds89nr3H/1PhS1bnb/qmAFqA7dLDPXRGD9ZMZ4P330Lk9kdpSQ9ZDA5fr+9QtFzdX89s
	 JA2deoU2CMccpQveeJ/5CYZTpU2/muBKo5erPFcdn+Hq4fjPpUAUwxwGld2mh9mEUyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310840;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kibMimPTMMIsO8bK/NpWDwNh5pkOaJB61GRybm0YPaU=;
	b=0clPUzpgwE6SWKqjaNnG7lIjkr+H5D0Pn9w4yjOCxmkEGPpuCGNI56O3maAVpCZ48Q9G
	 dxc+c/Mn+AilceTUFBw26sbxP8V+C7CBEeFv9od/ZOyUS1hQR2raSvWkuKTP/qTBUDs/I
	 b8jW2mHt8W47kR5oAJmATCS140Jg47sAUeDT59teFfNsHDHiuVtqvhMGrOCZGdzshRlGj
	 mkjC7jpd4zbeEtOUCk06/fL2If7WukILISATw3DDy1Vld1ToI8HvJk/CohBMowPYLRxoG
	 ebi4brpbRoPKdLiIj87SFAla4izQ6YcdA2ZxW5PSd+Yby0fEGaa1sCiZGFG/HooSrMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gfrsRxC0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33429606A32D
	for <damon@lists.linux.dev>; Thu,  3 Dec 2026 15:14:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gfrsRxC0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CE4C1F0089C;
	Thu,  3 Dec 2026 15:13:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796310839;
	bh=kibMimPTMMIsO8bK/NpWDwNh5pkOaJB61GRybm0YPaU=;
	h=From:To:Cc:Subject:Date;
	b=gfrsRxC079154Aco/Y/7iZ8qHXQi5/DJoWLEiy5wK8Zu7GKDYUvICoCGKCXfQrduA
	 U3ubidysUxiWVn9/WCdiKaPe6FC86N3OP2DKfpE0bVy0zKMxoUzaQCLF2BvVdyS3Id
	 o7fDXKmw4U8/961QpZZGQR9JboJ9Dd/pa/ZAcG4E6MdjHOEFP+8rM2g1o+3XpmVg4Q
	 Eyvqe6HpD3HJnHtlJT54x/UeR4JOdcgUhZ5BuMms5Zam9XJ5XlgOKneRgvmG2l/nPf
	 II27PcTqIyfBOD+HsO1CnBUMr9MS7yOwVfKGNkVs4wXWStbXgk/XORGxKgeN7FAg7X
	 adQ/7NXaDUY3Q==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH 0/2] mm/damon: aware attr-only mode in DAMOS quota region selection
Date: Thu,  3 Dec 2026 07:13:49 -0800
Message-ID: <20261203151352.731319-1-sj@kernel.org>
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

DAMOS quota's region prioritization/selection is not aware of the data
attributes only monitoring mode.  It uses wrong information for the
decision and therefore becomes useless in this mode.  Make it be aware
of and properly work in the mode.

Introduce a core API function for determining if it is in the mode, via
patch 1.  Update the prioritization score calculation to use the
attributes monitoring results in the mode, via patch 2.

Changes from RFC v3
- RFC v3: https://lore.kernel.org/20261202022833.93546-1-sj@kernel.org
- Collect R-b: from Aveline Noir.
- Rebase to the latet mm-new.
- Drop RFC tag.
Changes from RFC v2
- RFC v2: https://lore.kernel.org/20261201032655.123822-1-sj@kernel.org
- Fix the wrong mode check in hotness calculation.
- Wordsmith commit messages.
- Rebase to the latest mm-new.
Changes from RFC
- RFC: https://lore.kernel.org/20261130001530.173703-1-sj@kernel.org
- Scale freq_subscore denominator for the probe weights.
- Rebase to the latest mm-new.

SJ Park (2):
  mm/damon/core: expose damon_has_probe_weights()
  mm/damon/ops-common: use probe hits weighted sum in damon_hot_score()

 include/linux/damon.h |  1 +
 mm/damon/core.c       |  2 +-
 mm/damon/ops-common.c | 23 ++++++++++++++++++++---
 3 files changed, 22 insertions(+), 4 deletions(-)


base-commit: 1a7610248a3802e38124ce66b07eef12277be9a0
-- 
2.47.3
