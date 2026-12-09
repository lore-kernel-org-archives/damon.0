Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826408;
	b=epMPmE16/ZALPngYbVwp6CnpkG6E7axjt8lvEtFu1ifsAsFMSQmm/IeXsWsRV+NxpAWf
	 q2H1SSU6+r7iymgw0L09JgXUToAAjgjU/uUrpUDurspvyRxkx3bXb9DsEPbT1h+IFQkC8
	 s+bAFjeHQ3CRrBuQmId5PmoFP+ZygWawoG7Ae4gYpw/NIE/c3iOMZ9WuM4oDLlcyEhL75
	 q4V8X24iI4RRCtN/zACKCp8v8DLPh1KEE4eSyWzlIbIFLLE22tG4Q5dqSs5POYlmBmvJA
	 3X/O4AGVhqF6vdLH8U7EfdSfm6lGCtN8y8t4RYHQSYee145RgFBTJCsWHKmcD6b/yPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826408;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fYVsBfA/yExKOrXU1aq4+hQYdFwBuJuMgwSCPaJw3Ik=;
	b=AUeW1J9lKuNqOriuc7EeG287eiSkMcmemXHkDDk0fVF9et2khB+joLIJlYdzfUlP2fey
	 nDOfImLkJksA0l7xbos9gDzNi6uHueZe/krSgHcGfr5C91wYSd+YKpe1q0FYMQ39s4SDo
	 dOkzlMOG4X7iLcA7/Fe4Q2YQz5YiPSqxDYQQ6m7UwNJVfwQzfXkejIHTbqK515cuIVFNa
	 jVr3Hc5Bewj9y3ZxfknL+wraylGjm4jqgRTFSzhy5AGvdl9hz9KuV8/+rFG4xO9AkgbFX
	 R+xhdYzGmsmk1QyanxD3EqoIDC7I+VCgIDfIR1RWHCOCk+2uFIJtM/TFD94F7xK59aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KqsDnq7M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56E93606A31D;
	Wed,  9 Dec 2026 14:26:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KqsDnq7M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C09CD1F00A06;
	Wed,  9 Dec 2026 14:26:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796826408;
	bh=fYVsBfA/yExKOrXU1aq4+hQYdFwBuJuMgwSCPaJw3Ik=;
	h=From:To:Cc:Subject:Date;
	b=KqsDnq7M2RcTekSztkwGJhoRdGV73J3Fxcs9jU9Yp6D5kV1aZDCwKyNlHJe0yawNR
	 yHF4+jck6gCMJ2spATNJP+D6WpXde7ejhPJtVsVrvX8IC77CHSDsll1kCsnY4bk+rG
	 EpN+0fqxs1OFojMH5wk1HtaXlwYK7DCWGwT3P+Jp949Xk0B9KA8hpfngtxofC5qWig
	 K/oqm434UxY6QKuFNqTMfEPrcqhviCUOnOo1lBhWvrL3+3AmrqoTMWFkeIKkM8yoT6
	 LE6p3hYKhmTbD4I02rGYrkvMfAkc4Gc/6Sq9CNFuAaKBEQUHhK+zk2j1fI3ehCbUoY
	 rMYL/548D99QA==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	stable@vger.kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH mm-hotfixes-unstable 0/2] mm/damon: fix infinite folio walk loops from PHYS_PFN() info loss
Date: Wed,  9 Dec 2026 06:26:36 -0800
Message-ID: <20261209142639.87202-1-sj@kernel.org>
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

Changes from RFC v3
- RFC v3: https://lore.kernel.org/20261208151554.96430-1-sj@kernel.org
- Rebase to the latest mm-hotfixes-unstable.
- Drop RFC tag.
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


base-commit: 273b0eaade4d9d8e93378f7397f45073de6f30c8
-- 
2.47.3
