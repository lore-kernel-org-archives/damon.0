Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657924;
	b=ln0AKzRdPl7H81vHNuhZeFs/trk7Dpt/3kRQ+BYDT1gvJ9OqHTkvADOan6VA+cNdWCwh
	 tFYpoi0jfQrBgswJrcHMnlHdaOIuPJcpO4pnSfkS4gu062kwzBnuHZUVgcZ8zkTooUVrR
	 fcpfQCY2Limn6FnUKQw486WTvFpNl1zABQYlXhbU4z96Tk6dHhZr8LPFaV1ltT4UuIzJ5
	 5P4Gi6z28tH6h9tDwc+HEkQsT7ua2Mmgc6etr0LR8vMXEpxIY0uSUi0rBezO1tJN6tERc
	 CWBt3elYlX2V0K2Z8MtBW00xBRh0fMsyUM3ig9tW/PAtgJdTHoIuX0tAeEZ44ePCysA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657924;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kOasqakrTOWE2NObVAClg6+PjYcY3KA4uGIZcNQaiGo=;
	b=5EJurwGPJqetjtAOYeC3uFHafjIIOA+Utkg90A06rtYusB+04a8Pq4j6RdqzgPxqUhr7
	 IzDaYS7PqU8G1thp89QFbUbg2ltZgileo9Sx+Y6CgrZSXj2UnWGm7PeULm7Z/PdKEVA1G
	 Z6EekAceUWsd3PgdW2uHF+QrY+Rl0eVUyPsMbu2ShAhtoyIfVmzRmURi6dX2EPytAajs9
	 z5FVQEprw1OAD/eXVlw49N4G62v5A9qcizyNnzxwBeov7uSYBZTWgG+k57Gz49PdEbZXa
	 dJh1y92ztYNr7nBAW4AdnpER0I6q4f6ok77EbfEwJCqQFqzqVKnGiYUWO2d7iwSIPrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nvvA5eWy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0844B606A326;
	Mon,  7 Dec 2026 15:38:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nvvA5eWy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A024F1F00A1A;
	Mon,  7 Dec 2026 15:38:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796657923;
	bh=kOasqakrTOWE2NObVAClg6+PjYcY3KA4uGIZcNQaiGo=;
	h=From:To:Cc:Subject:Date;
	b=nvvA5eWyebHSF5Clb0BpNnaYgKQvsYhLyZr970Iw0hmkwshcAQ/Z3JEkwAoJydgHx
	 ooIqwZFWDzd5FeYh9hEilrDWqa/fHFwASgRfjyr9l6ogRbniABHcO+HPuj8SkHA/b1
	 nZ87TRwcTaaXCgwV+EIBGkg0q4FGoW+o663yzT6Ics/J/ig0+TG+rZ5yVAmR9rJwF9
	 1EDdK24x3twJp7nQBU7evY6sJ3nZxT1928KMDvViCqCiq8V5VwPMgs5rTxlt4/55Zf
	 FkTPFIXjGDgTTUH9WrV/5H2NpjjOylr70lwZLWsXLAZdg7bT4PTLK2jBnLMhRCo6Qu
	 9o92TK3XkzAsg==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	stable@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [RFC PATCH mm-new v2 0/2] mm/damon: fix infinite folio walk loops from PHYS_PFN() info loss
Date: Mon,  7 Dec 2026 07:38:26 -0800
Message-ID: <20261207153830.92070-1-sj@kernel.org>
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

The DAMON physical address space operation set and the core layer could
have infinite loops under certain theoretical setups.  It requires the
system to have different types for physical addresses and pfns.  For
example, Physical Address Extension enabled 32-bit systems. Users should
also use DAMON with regions that have very high addresses that cannot be
covered by pfns.

The issue should be only rare as sane users ain't set such DAMON
regions.  But the consequences, infinite loops, are bad.  Fix the
problem by limiting DAMON code to use only pfns-covered addresses.

Fix the issue in the core layer and the physical address space operation
set, via patches 1 and 2, respectively.

---

Reviewer note.  This series is for hotfixes.  But given the timeline, it
may be better to be a part of mm-stable PR.  Hence this series is based
on mm-new.

Changes from RFC
- RFC: https://lore.kernel.org/20261206214519.85869-1-sj@kernel.org
- Increase the limit to any pfns-covered address, instead of max_pfn.
- Fix the issue in the core layer eligible_mem handling.
- Fix wrong Fixes:.
- Wordsmith commit messages.
- Rebase to the latest mm-new.

SJ Park (2):
  mm/damon/core: use pfns covered physical addresses for eligible_mem_bp
  mm/damon/paddr: return pfns covered address from damon_pa_phys_addr()

 mm/damon/core.c              | 15 +++++++++++++--
 mm/damon/paddr.c             |  8 +++++++-
 mm/damon/tests/paddr-kunit.h |  3 ++-
 3 files changed, 22 insertions(+), 4 deletions(-)


base-commit: 7591a647c7f31081a71c7092c2529b0dd36cd016
-- 
2.47.3
