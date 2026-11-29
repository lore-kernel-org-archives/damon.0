Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795978921;
	b=M2qhUCxgjOUPaxGO7Pjb/2Yxk4SI/O9x9Vsk3DCE06Wnqkx+flBU1Jq1ur3bTflkwg8g
	 t0k2WMU6FwKR9uokElcJOUCBcVGpL0Elr87AxRtN8mclwGTOG87zGYVNYszFqKnwrGHqP
	 FB3x8td603k3bozKMxi08FqUgv89Ngxf9k3E1xURPbqJ7PiMNVL0Bq3mChz3KtuTNkQa7
	 MNyWXEUG1JnuhMQ3eElzKkyu0jzrLpxXmzFZzneL+7VZOP1FN4P8nc7RGUTqZUUqm+Ct7
	 IIHbfaf289/VH6APdtAy1DdPvqXR0hLsRTZ0ngG42UxOs+4yzw429vumUAQAvRqqhEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978921;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wCsZzsFPCDDZQIDiVW27TFW54q1SWfe09wNvy2J+juA=;
	b=47v1aQf7L5CG+6VZ53tVZAQHa13lkGqGKKawdLJI0Ri5bUbJeb7CFM95mJV1ZWCP0YTX
	 LEMi8Atd7rzkyE4BtuRdUWzByVRUvj+RghPk3OuZCHbq4MwdgyLsSppRRLQtY7J3R9xSD
	 bK6123SP9LsCnXWAkuwosoKzdGmhZZ4/7Fej82omhtDTnh5KKheVujou1PVlZbCmTMoRL
	 Iwfm3GUFyKHbWlGgzo6OaH7D/QxJm3bR9jlK+EfeK0evxujy+zmCyDkIVD5+UIk4A5BKT
	 6byturbkzpNEarInmWsWAcB4+Qwp5D4SI1m23dbHg3k0rRlsutdyOgvUs5dcVsTrC3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L3AnKB0x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0ED3606A31C
	for <damon@lists.linux.dev>; Sun, 29 Nov 2026 19:02:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L3AnKB0x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 116B51F000C1;
	Sun, 29 Nov 2026 19:02:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978921;
	bh=wCsZzsFPCDDZQIDiVW27TFW54q1SWfe09wNvy2J+juA=;
	h=From:To:Cc:Subject:Date;
	b=L3AnKB0xuymq0GRIp1Qs6ZmGIVnppvoQECJ6IM0TUFZQlqPZglvrlz4agLOelOTq1
	 58SO6WiBfr5Sk9+nRbJP+iryFdvEpVGPQxcZWot3aanSxjorukokZQeKeIqtaRKg3+
	 Otko69BNyKAvY9yNeTLyAYEsQgzyzMUvozEsaikj9Ti9zqbcviSBTk4mk+wpYdGDNy
	 Y8Zw997CcDbTexPdp06g3zOVlmt0yJe8C684xv0RzwSzvp2WaEjAvX0hJGWQ2e3ggB
	 4hIj+ZUM5ew+aKnuyRRX08n81ZJ8QlSBHx+zusQK1p2/d0DX02o5sp/PO8Dj8dzGGA
	 VeqzpKgNDTFAw==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH 0/4] mm/damon/sysfs: refactor state input matching
Date: Sun, 29 Nov 2026 11:01:47 -0800
Message-ID: <20261129190152.89889-1-sj@kernel.org>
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

DAMON sysfs interface uses an array of strings, damon_sysfs_cmd_strs,
for kdamond state file input matching.  The array has expected input
strings in an order that matches that of enum damon_sysfs_cmd.

It is easy to mistakenly make the order broken.  Other file input
handling functions use dedicated structs for such matching.  Use the
pattern for kdamond state file.

Define a dedicated struct for the matching, and an array of the structs
for the existing inputs, via patch 1.  Change kdamond state file write
and read handling functions to use the array of the new struct, via
patches 2 and 3.  Finally, remove the input string array,
damon_sysfs_cmd_strs, which is no more being used, via patch 4.

Changes from RFC v2
- RFC v2: https://lore.kernel.org/20261128222959.585723-1-sj@kernel.org
- Fixup commit messages.
- Collect R-b: from Enze Li
- Rebase to latest mm-new.
- Drop RFC tag.
Changes from RFC
- RFC: https://lore.kernel.org/20261126210619.97634-1-sj@kernel.org
- Collect R-b: from Lian Wang.
- Remove unused NR_DAMON_SYSFS_CMDS.
- Rebase to the latest mm-new.

SJ Park (4):
  mm/damon/sysfs: define damon_sysfs_cmd_name type and array
  mm/damon/sysfs: use damon_sysfs_cmd_names in state_store()
  mm/damon/sysfs: use damon_sysfs_cmd_names in state_show()
  mm/damon/sysfs: remove damon_sysfs_cmd_strs and NR_DAMON_SYSFS_CMDS

 mm/damon/sysfs.c | 87 +++++++++++++++++++++++++++++++++++-------------
 1 file changed, 64 insertions(+), 23 deletions(-)


base-commit: b7ee96f81dbca196a4aed69e280a444e8369dac2
-- 
2.47.3
