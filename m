Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742968;
	b=F8T7oVANzMsnmCKru+/qzZQO97W16ZSEC0CiF45etlbDuR5Dr8frHbEk4bUErPYVhtVc
	 /jwnecBdoW9A49yI20jjhyMO9+3DvaUz8ZsdZDHsNSZSu1k5RHyRj9Yw4Wn5RyRo6SnMh
	 t/rHYCKU1VFFx4ejzrpGn/Rx9NaoihAChMXdAkIGJ3ODvstzIBnRnWO0MCw26zWK0sC0K
	 wUFQHU6JsS5zZqRJy7Zy40N+zUF4OjRqAiPHxgn+YPiO9NZDofhnTHwlm3n62r2HIG/rR
	 GvFLJzTgW2+J/PFGwhFY14PBYmVbTdQIcaPztNk4wAN+B/TA0XjqCmYLxyz9LExtTcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742968;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qDjKzmUDakkYTAVINIXqP58A8hLpCtffoc0IsgI0y7o=;
	b=Z97dshEyBFHyfUS55fv3jUrGqfFOYK6P/kJqFELoOfTFjDP6OToBJGvUJcgA+nt+8wLA
	 FpMADlRgh89/+dQTDdBlLrZlHFgycrqFeBUH25MOThsw05jZUtHJ9oUfvNlXfVAt5xtRS
	 Fagfvt6/5p6WZ+9sqgVmV2q3WjvTa6bozLjrPl1Usv8GpmfOFj4Ek8S1py7yMX+egyUkZ
	 NZCL6ALT7bikaKPcCnz+KsPM/zGkygnp8Z34HyjMfLKn5CtnrC8B0IiUAqY+nMuobNzn3
	 emqPPsmyXZ8tCjVobPYbjJSH/NqlxypyFJJBLq7AexnbgkpVhdc75tjbK7O7r8gQ5xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CT66Ux8x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C167606A32F;
	Tue,  8 Dec 2026 15:16:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CT66Ux8x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0B4D1F00936;
	Tue,  8 Dec 2026 15:16:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742967;
	bh=qDjKzmUDakkYTAVINIXqP58A8hLpCtffoc0IsgI0y7o=;
	h=From:To:Cc:Subject:Date;
	b=CT66Ux8xiK9PGEfUvsTe7yst//eRxMt13fIjR3g4Ps8Yee1flmW2qCXrJr69mBYSv
	 LccLyDnqcJhl4AYEi90n0yjDdl0oZaXWfpOHaFCOShWstzw4GAfww6rh4V5fsbJOSU
	 NLHc58b6aajdbmug3VbmeC+/efcYDbAmJuADKD9kasvq18YFtDlYbzl3+REhepn/ev
	 z+Yh1jNGtIPvaigQj4R8ZDe+98fT0C5/eLpQ4IRROSlVu5NuhaxY0KhGJkWOIlPHsb
	 y5tkmWmKHPA/zYDWGgJ7CtGwOHzJVf82PWv5aTbiIlV3CUOD21pKbYyr2iFCHF5c16
	 4Oyx9OyNtNVPQ==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	stable@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [RFC PATCH mm-hotfixes-unstable v3 0/2] mm/damon: fix infinite folio walk loops from PHYS_PFN() info loss
Date: Tue,  8 Dec 2026 07:15:50 -0800
Message-ID: <20261208151554.96430-1-sj@kernel.org>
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

Changes from RFC v2
- RFC v2: https://lore.kernel.org/20261207153830.92070-1-sj@kernel.org
- Fix wrong node_eligible_mem_bp type name in commit message.
- Add one more Fixes: for paddr fix.
- Remove unintended memblock.h inclusion and kunit change.
- Rebase to the latest mm-new.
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

 mm/damon/core.c  | 15 +++++++++++++--
 mm/damon/paddr.c |  7 ++++++-
 2 files changed, 19 insertions(+), 3 deletions(-)


base-commit: e5c9999bfe5331f468ac88b01dc7519575b46d05
-- 
2.47.3
