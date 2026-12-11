Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020075;
	b=3YyBPz2iSfaXm5yinplL6JU5+wU3pavnL5oWccZDLklxmvprwV1MyJmEXMukOWQk7Omd
	 0+os6HcACRFlouDYhkAem+S18TVgQlUAetfmKOzMv4kxjVCy2XcDFEVqbSBsMKGfTiw+n
	 Yy4fzJPNxGan0gRq9Zf9Z6VgxaipHJKVhyHwGXMkBp7uIqsT3qQcaJPHzocPdokFvNKht
	 oGVIxDgk/+zr45sJ+g3LdAVj/ujFia7TYVkH2SAZriTgAYnZKM/8woDf0z7JeN5ekcwF6
	 Llb/lYfluL6jKsV6WFwyFLzRr6XUbYm6xwOqA4zEObrWvItk/oO9dZsn3z0aP81p1uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020075;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0ZFqklycN3zUd4LNvCd03ZMpdXlmU07B5GdbuF1hvdQ=;
	b=XT/3kucPoBEcDV8JshOazKOgUHwxzXJnA1+JiRV/9trFT40QqTQfV3lOJUSYWqU9ecwx
	 qAqct7OHCOdKIltvZ4xdZkCM4rJBZjr2qCzPniR30cJ533x2/Qe7zZ5740EFXpcJ9lMLX
	 1NINpxfdmusPfHwgyjfGnjxZfEg9Wb/Z78dZ1SLjXULPD5tOUamCcY7AFQKgyrkn4if69
	 WXJjg7Td9jWpQeMBrzR0nQxbZNpeLHWdumB6ClXszBmtdKn/Sg1OldqGs+cr/6dr6BlgR
	 Drt0ZudxaGQZWEhCM3zOEFpYtz9ul8+gJ0Sg8nsg4bH52ZJHTDwtvKWqFboKlLM2xBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RTEiEqyG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74756606A32D
	for <damon@lists.linux.dev>; Fri, 11 Dec 2026 20:14:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RTEiEqyG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EBD51F01563;
	Fri, 11 Dec 2026 20:14:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797020075;
	bh=0ZFqklycN3zUd4LNvCd03ZMpdXlmU07B5GdbuF1hvdQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RTEiEqyGNeX3mxFFj/uGTmQZ8VjcvK1IuBSneRZE+0Fc4yeOeDkEaeMfXAP1mVkGl
	 z/YnKLoS31O+rlFPIH1Mnbj1VEWu5407xUCKeGs5S1um4oaEvAwcyX6H53VWy0Rnge
	 oBYxMiIUqQrskkEcrNcBqHVbei7spWs+/9Wth8V8ockRXzWEZl5z4DPee60moNzOhi
	 2juEMvy54JbcJmYvug67k8o8YVlPssm6j8s6+dgSfrCrs918BtMuVKDxsApo7w5N7+
	 uZtORQcZWHA3bshJreTzsaMR9rKbMqUKZumybNB2AiEEGuCaeLO0/3jWoZIQU0Ovch
	 MHYAw6twhY5lA==
Message-ID: <sashiko-outbox-264508@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 00/65] Private NUMA nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?R3JlZ29yeSBQcmljZSAoTWV0YSk=?= <gourry@gourry.net>
Cc: damon@lists.linux.dev
In-Reply-To: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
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
Date: Fri, 11 Dec 2026 20:14:34 +0000

Sashiko has finished reviewing this 65-patch series:

- Patches 2-4, 6, 8-15, 18, 22, 24-26, 28, 29, 33, 37, 40, 41, 44, 46,
  48, 51, 54, and 56: no issues found.
- Patch 1 ("nodemask: add node-state iterators"): 1 potential issue (1
  Low)
- Patch 5 ("mm/mempolicy: keep interleave and tmpfs mount polici..."): 2
  potential issues (2 Medium)
- Patch 7 ("mm/memory-tiers: restrict demotion topology to commo..."): 1
  potential issue (1 Medium)
- Patch 16 ("mm/oom_kill: compare OOM constraints against common..."): 1
  potential issue (1 Medium)
- Patch 17 ("PM: hibernate: size the image from common memory"): 1
  potential issue (1 Medium)
- Patch 19 ("mm: add folio_is_common_memory() and page_is_common_..."):
  2 potential issues (2 Low)
- Patch 20 ("mm/ksm: restrict merging to common memory"): 1 potential
  issue (1 High)
- Patch 21 ("mm/khugepaged: restrict collapse to common memory"): 1
  potential issue (1 Medium)
- Patch 23 ("mm/damon: restrict DAMON-native folio operations to..."): 1
  potential issue (1 Medium)
- Patch 27 ("mm/page_reporting: report only free common memory"): 2
  potential issues (2 Medium)
- Patch 30 ("mm: keep private memory out of the system memory totals"):
  1 potential issue (1 Medium)
- Patch 31 ("mm/memory_hotplug: keep private memory out of the au..."):
  1 potential issue (1 Low)
- Patch 32 ("cgroup/cpuset: inherit common memory when a nodemask..."):
  3 potential issues (3 Medium)
- Patch 34 ("cgroup/cpuset: ignore private nodes when matching OO..."):
  1 potential issue (1 High)
- Patch 35 ("mm/mempolicy: don't rebind policies onto private nodes"): 1
  potential issue (1 Medium)
- Patch 36 ("mm/mempolicy: keep private nodes out of migrate_page..."):
  1 potential issue (1 Medium)
- Patch 38 ("mm/page_alloc: keep private memory out of reclaim re..."):
  1 potential issue (1 Low)
- Patch 39 ("mm/page_alloc: refuse contiguous allocation from pri..."):
  1 potential issue (1 Medium)
- Patch 42 ("mm/page_alloc: relax a private request whose node be..."):
  1 potential issue (1 Medium)
- Patch 43 ("mm: fail private placement on exhaustion instead of..."): 2
  potential issues (2 Medium)
- Patch 45 ("mm/page_alloc: fall back when a bind policy's nodes..."): 3
  potential issues (1 High, 2 Medium)
- Patch 47 ("mm/compaction: restrict compaction to N_MEMORY_COMPA..."):
  1 potential issue (1 Medium)
- Patch 49 ("mm/vmscan: keep kswapd's MGLRU OOM kill on common nodes"):
  1 potential issue (1 Low)
- Patch 50 ("mm/shrinker: skip global non-NUMA-aware shrinkers on..."):
  2 potential issues (1 Medium, 1 Low)
- Patch 52 ("mm/page_alloc: give reclaim-capable private nodes wa..."):
  1 potential issue (1 Medium)
- Patch 53 ("mm/vmscan: allow explicit reclaim of N_MEMORY_RECLAI..."):
  1 potential issue (1 Low)
- Patch 55 ("mm/vmscan: reclaim private nodes for memcg"): 2 potential
  issues (2 Medium)
- Patch 57 ("mm: restrict explicit migration to N_MEMORY_MEMPOLICY"): 1
  potential issue (1 Medium)
- Patch 58 ("mm/mempolicy: add MPOL_F_PRIVATE_NODES for private n..."):
  1 potential issue (1 Medium)
- Patch 59 ("mm/migrate: route explicit NUMA migration to private..."):
  2 potential issues (2 Medium)
- Patch 60 ("mm/memory_hotplug: online and offline private memory..."):
  1 potential issue (1 Low)
- Patch 61 ("dax/kmem: add a private memory mode"): 1 potential issue (1
  Medium)
- Patch 62 ("selftests/dax: test private kmem devices and services"): 4
  potential issues (1 Medium, 3 Low)
- Patch 63 ("selftests/dax: test memory policy on private nodes"): 6
  potential issues (2 Medium, 4 Low)
- Patch 64 ("selftests/dax: test cpuset interaction with private..."): 3
  potential issues (1 Medium, 2 Low)
- Patch 65 ("Documentation/mm: describe private memory nodes"): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 1, 5, 7,
16, 17, 19-21, 23, 27, 30-32, 34-36, 38, 39, 42, 43, 45, 47, 49, 50, 52,
53, 55, and 57-65.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net
