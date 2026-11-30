Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795997739;
	b=P0bftxFkltC+ND2vV5mebPZJ1omY972MSPkUDB6YDnnywJED9E/G5BUlbtwux0rnMUoH
	 GzNOU9ylrEjqHTdC8dUqtXdyRn4rArZ9totO/jipIyaLYlTA1KNQiaCjLyb/FpAhP4Nyh
	 MD/Eg1qM6VOY4Ao/+ZwVKT6dAbw2yWpTWW69ucwRog5z4WkPtY/ZV9r3uA/bSDdWM8v4M
	 V5pCpTOMpaWWVHrd/W9dmG+fXJdV121qpedUz4ikKEMSKuKsC3BzRhIip6ytmphuSoGZC
	 IhtfodiIc3bbH5M+H0TtLztOLqmk67BKR/yVxmgo0TQySABLGnf6OzLsEmYPebyvCfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997739;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lxhcMhnMfe+7fcTlMzZeIRzD9JihL5zE8EWLY9bkRoY=;
	b=SUPUtMM9HpBZ+gWG+9dMxBBk8pcTgXqW/Y9amEyC8UlR//XRfji6Ov9DQjw/x94S5ayc
	 Id8bzcubPqG2ckyyRtJsgZG1TazZNrZggppTcdiL5/fSWGpdW90rtIe2KfXJKKVOHPPUZ
	 GPFKDvk+RXMgNpKVicsp91gtkvAKDA1XPBIgIMV7rt0prTVtsVO4sUR+zENAO9GsVI7QF
	 I8tMyhHn9lhUsWNVeH7l13DtK7Vef4hgEn+yML3OQkjaaZ+NPEvdgNBCM6LCFYA96MpRj
	 hOKWABhs1nm+Kmbi1FgAfuOnoRnqwMxj45FI5QoAyEx1HYfDvvozijMFbqrC080K9Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NgMe7ZMI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6031606A31C
	for <damon@lists.linux.dev>; Mon, 30 Nov 2026 00:15:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NgMe7ZMI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A49A61F000C1;
	Mon, 30 Nov 2026 00:15:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795997738;
	bh=lxhcMhnMfe+7fcTlMzZeIRzD9JihL5zE8EWLY9bkRoY=;
	h=From:To:Cc:Subject:Date;
	b=NgMe7ZMIUxGjvky1s0c61tQxjwtRp5gHYhdzfO3F8pvE5WELILBjO+5QIQI9E7+CJ
	 GqSyIwrS3jPAz7BYAOBBv84FsDl3RWwfAx7EKyhT2TttSLny0uaMBeNpl3//hYdLl6
	 62TfLU7eDvEZSK78CMRK0N+1IshcyTe2GjGJSaG8tVP9g05+mqw9eYkm/kKBbF+Exq
	 RfocTr1mVbtPjmQqDEyeGC/7X1yDhVetcIJcVvp5CReOWZsYV1qLamz4RZgvS0je5H
	 35zMq38IO5KKWDwVvtLiWtXqyl4kOqCEOpIOPBFlu0SSfMrxdOmnpYVeQvsuSU344a
	 fP9ItlVDGDbbg==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [RFC PATCH 0/2] mm/damon: improve DAMOS quota region prioritization in attr-only mode
Date: Sun, 29 Nov 2026 16:15:27 -0800
Message-ID: <20261130001530.173703-1-sj@kernel.org>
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

DAMOS quota's region prioritization is not aware of the data attributes
only monitoring mode.  As a result, it becomes useless in the mode.
Improve it to be aware of it and use the attributes monitoring results.

Introduce a core API function for knowing if it is in the mode, via
patch 1.  Update the prioritization score calculation to use the
attributes monitoring results in the mode, via patch 2.

SJ Park (2):
  mm/damon/core: expose damon_has_probe_weights()
  mm/damon/ops-common: use probe hits weighted sum for hotness

 include/linux/damon.h | 1 +
 mm/damon/core.c       | 2 +-
 mm/damon/ops-common.c | 9 +++++++--
 3 files changed, 9 insertions(+), 3 deletions(-)


base-commit: b7ee96f81dbca196a4aed69e280a444e8369dac2
-- 
2.47.3
