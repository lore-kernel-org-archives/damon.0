Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656263;
	b=GF/UxLRpmRG3OErp11Iz2+uOlyYt9YQLN09ajkeASOYd1v66fxgmH1fRU496guRRMsyt
	 UkKhOPaspOHkRhZ6DvyZ6OcZFVD1HLj2NlKuA6whqiTkSPcFCBTSO1/XxkngOYDBvSdbr
	 poxPoxFVurh3lp8g8/MSXpmTzEyCRbCkMqxu69lfsPMTfC+3SYXehu6iIQKSPb0V3QOVl
	 QCQosdOQ3HU4z/i82gUdwypGI0dHTojBPPlZlIF4SYAeF7DBTV0A7rX4ILGmt5S1799S2
	 wp7lmmqzVqNCIovE+NqnAfKEkbMIwV108roCggP4ACX2bMGe0MMJHkEYc2NKQtLIU4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656263;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ICSn1p7TrX+QTtejrlMktJmgg0Ew1QKvNNhjp3DFh8M=;
	b=PZenTERupxbn2uTRXnvPiGMbvQTgq0I6wa4S55E2+akm6V5/Kw2/Ir9zd5DfsbRQPPhE
	 pKDLGkYkcJJ3uOkkH7HZlK6nkadmiGHJddWxpd8lX6XWp5SFnjHq7eePXs6BOvD9VKbZ2
	 oeAMca1YKlDP6YhkOYkAIkBKUyUptMlvSbvNRCJv7sbYMRKi0QqnpXGwLiEa/42kxmkaO
	 GNfxxyZl5jnBy3e3W1YHb2P00fNV8yGOXBSGnyXGNcu8gzhFCRfpHw/3BLrJPT4kCguAU
	 jhKqpwpb0RKnD402mKRPj+uGOjHjiRU38uRXIb06migGJKQlXdNZoEHDofLF5WMq9zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fW7iqDP6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B577606A691;
	Mon,  7 Dec 2026 15:11:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fW7iqDP6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA2A31F0093B;
	Mon,  7 Dec 2026 15:11:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656263;
	bh=ICSn1p7TrX+QTtejrlMktJmgg0Ew1QKvNNhjp3DFh8M=;
	h=From:To:Cc:Subject:Date;
	b=fW7iqDP6HuB5CXG5lOccOsg/hMt3hrEoOIqMLQgZO0s5PoLVJfyecz76aOOW8IWR2
	 2m55IlJ2GVTCvhfLv69qIBVbWsGJLF4Lwn4FfeKzc/SpLiEcMpjJisGE/AER7qdJLy
	 Cjrbk79VCSZjotx7p3atnKCrB63wHB5Bu1V3NcuDIjuxpgH2t9OjN5Lr3rfyYeTfp1
	 rFAYq8vvBiWnurK/SggRaJKPyj++3I8aWHZIEUoTDaCZHmLsfZh2Db2vuDMXJK7WPx
	 giVwB/+YzRyAaT1EhhmGCyjlwgPWNdzPcdUXJhkmmAPcqD4PoRXnra2179d5IiH+jx
	 NU5JShY80EViQ==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	Aveline Noir <jm5905938@gmail.com>,
	Honggyu Kim <honggyu.kim@sk.com>,
	Hyeongtak Ji <hyeongtak.ji@sk.com>,
	Quanmin Yan <yanquanmin1@huawei.com>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	stable@vger.kernel.org
Subject: [PATCH v4 0/4] mm/damon/paddr: prevent address wrap in action walks
Date: Mon,  7 Dec 2026 07:10:44 -0800
Message-ID: <20261207151050.88453-1-sj@kernel.org>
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

From: Kyuwon Cho <kyuwon.cho@skku.edu>

The four physical-address DAMOS action walks advance a page-aligned cursor
by PAGE_SIZE or folio_size().  If the physical end of a region is near
PHYS_ADDR_MAX, either addition can wrap the cursor to zero.

Depending on where the wrap makes the loop restart, and on the folio
states and sizes in the address range, the walk can repeat multiple times.
In the worst case, it can be infinite.

As a result, kdamond can affect unexpectedly much memory and consume
system resources.  Users cannot stop it because the busy kdamond does not
respond to DAMON sysfs input.  Regions ending near PHYS_ADDR_MAX are rare
in practice, but the consequence is severe.

Calculate each converted end once before its loop and saturate every
PAGE_SIZE or folio-size advance at that end.  Keep the fixes split by the
commits that introduced the walks so they can be backported independently.

Changes from v3
- v3: https://lore.kernel.org/cover.1796405525.git.kyuwon.cho@skku.edu
- Collect R-b: from SJ.
- Wordsmith cover letter changelog.
- Rebase to the latest mm-hotfixes-unstable.
Changes from v2
- v2: https://lore.kernel.org/179636379461.1106205.17118044826561378975@skku.edu/
- Restore the impact description, including the indefinite repeat, using
  wording suggested by SJ Park.
- Hoist each end calculation before its loop and fold the separately
  posted endpoint optimization into the fixes, as suggested by SJ Park.
- Correct the Fixes tags after SJ Park noted that the pageout tag was too
  new.  Aveline Noir identified the commit that introduced the pageout
  walk.
Changes from v1
- v1: https://lore.kernel.org/all/179614474316.1073623.13833808548597202010@skku.edu/
- Split the four wrap sites into one fix per introducing commit, as
  requested by SJ Park.
- Use "size < end - addr ? addr + size : end" at each advance, without a
  helper.
- Move the unrelated endpoint-conversion optimization to a separate
  patch.

Kyuwon Cho (4):
  mm/damon/paddr: prevent address wrap in pageout walks
  mm/damon/paddr: prevent address wrap in LRU action walks
  mm/damon/paddr: prevent address wrap in migration walks
  mm/damon/paddr: prevent address wrap in stat walks

 mm/damon/paddr.c | 52 +++++++++++++++++++++++++++++++++---------------
 1 file changed, 36 insertions(+), 16 deletions(-)


base-commit: 9095e74135e9934b8961f50beb4f49f6841ed338
-- 
2.47.3
