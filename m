Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795905007;
	b=lyCbSjsjIx68b/mrjI6gU55BqxQ2xQDFZEYZpg866mloeRkf3vIoD537tHKWAGqhuEBC
	 CCXLiaQNaJJuxckOs4ak77qF+Q/rAu5YNIORCiSKyTlIC4JAZjBDAMBItVLtOPmtX1k5t
	 j6DdaMFVlXQy5TNdLBpNM+2bOmRaz8wsIikLQw/Ej6Y8s3PFVptaZIRBV+4FcXwkwRUnI
	 ZgBbxIYB6n37wO26mr+LbAcZ4pg8Fw08O0kA31ygcsORUsZMLlvfca5l5+DASBWlunJsa
	 lOcm7Fx9wcGgudfWJY4EXY9V6gTaSDI5iM4mGUokcRTlXAb7noDWeFiKY08l6ffyFrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795905007;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ut91c4Hd++uH0CV7jYk9Nm8V2spWIrI57ZNqX4xdaf8=;
	b=kA/KaayjpFjnnivigWwHDJfP0hyl+BCbbEY9t5Zo8LELpB299KZVkXqcIsq3qgC2evvx
	 Q/l4oS/EfA6YOfUNN/hvUF2wg+iw9anCFRCznlCSPzqHLjhzlXaF51tzWJhUkpE4yqlWE
	 Eknn0iWak0GWgZH3tRxysmJtzBBPJAmAxRuGZh+gsE2eRzceGVcdaUo9oOXFTn5sJ6gi6
	 vltZyt9+C98lxw/NPmvCLJmu2tzwtz7N+/26JUKcGRMhvizI6MaYo7APKTAb5o8F9kwXf
	 TK3QPcLcQOY4ZVQvvafRTRbKrecMN6km18ZQbyzKKUBN6Y6on0vQdzBt40VPLWyJcKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eE3MhPI7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E6D9606A323
	for <damon@lists.linux.dev>; Sat, 28 Nov 2026 22:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eE3MhPI7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CB031F000C1;
	Sat, 28 Nov 2026 22:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795905006;
	bh=Ut91c4Hd++uH0CV7jYk9Nm8V2spWIrI57ZNqX4xdaf8=;
	h=From:To:Cc:Subject:Date;
	b=eE3MhPI7WZ7XlzuGuOiO76T617KYrXBDnKwNjmIB3oVOaS+JeYk63m6Un9KAHnyny
	 76/2vM0t+3CEYkxXM7YmHhjcn5jFqje1BHUCUE2PWoSKgzsyO2fwF949o3Ba9gBMpK
	 oDYFsz7DbUz/UDE+vugAWs5vlFFu50q0BbAJi/Z3lAwytudRFhnKUZP9raDSrLZncj
	 kIfL3slWnvRA/SBicoG/HcbmO5vReJFrytpe1oKwVaMdMyQJHtE7nL95Yjqvyg7O68
	 1jRP66OPHgI+SBtpmxjkhslQRSrq2MZjpw+g4CtLcv4Etpk2izLw43oMoi9I4RNCDV
	 JDoAEQ+mV83pA==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [RFC PATCH v2 0/4] mm/damon/sysfs: refactor state input matching
Date: Sat, 28 Nov 2026 14:29:54 -0800
Message-ID: <20261128222959.585723-1-sj@kernel.org>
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

Changes from RFC
- RFC: https://lore.kernel.org/20261126210619.97634-1-sj@kernel.org
- Collect R-b: from Lian.
- Remove unused NR_DAMON_SYSFS_CMDS.
- Rebase to the latest mm-new.

SJ Park (4):
  mm/damon/sysfs: define damon_sysfs_cmd_name type and array
  mm/damon/sysfs: use damon_sysfs_cmd_names in state_store()
  mm/damon/sysfs: use damon_sysfs_cmd_names in state_show()
  mm/damon/sysfs: remove damon_sysfs_cmd_strs and NR_DAMON_SYSFS_CMDS

 mm/damon/sysfs.c | 87 +++++++++++++++++++++++++++++++++++-------------
 1 file changed, 64 insertions(+), 23 deletions(-)


base-commit: 23cd682622886800b912219e307cf46a99f69c10
-- 
2.47.3
