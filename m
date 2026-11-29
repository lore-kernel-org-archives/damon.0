Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795979310;
	b=0fuw1K8DBpt6pjJyHpKSfjeXqvZP8WbY2rYkhgB7HHESLGDAJl9Cy79MWQPutWbL6oCz
	 0JCtdBKh+kFBwpv8wkIg8HRvl9yp+x8UPfRt6sekZWwvopz5ZP/RxP5bON3u2Sgf4d/fg
	 0rCAVyitzG54dMSIOypRDnhBDMw5jJUWGoGstltphUUNvIzFScIPHNPJbuSa2ufrplvlV
	 hmIfhLqJ7bziz7jeOQcoEkaUUktNxcXMlzrzyMuwF6VDvZ9w+PPjEUJQLaG9jc7bbKcow
	 R93rrGfbi/zeCSVe9Q4JyN/boKFrOtnGIpBlz1VU5lXgSNqGOvA8vDIIX1UKpAC2dMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795979310;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wiugPSpBet7k0OKorZlmdNTgz7x6gI7zV9nxg7Xj408=;
	b=wyJBpS0QScAWvfxYb197TgRzQMwZ8MBAcA9L84X6fLjjRoS+v3BVF/XEWb4J42x2roK+
	 BnRjM5UASjzgyv4poPTnVzCzXR/d98VHjCiQnAMhmZKyxGHz+e/n6na1VdtnoViNDYaCj
	 T90BXsDRoi+yv0M7AScV9UBflDMTwoFfRjkDgvFK3rhJfbyyiwptVvReJPtmjuZxnm5MZ
	 fXiqyjlLNpI/ssLaLJWjxxzGWPz8M4PQOvkZ5Gg+kkInrz9wV1zRR9Tt+LZmQQSD3THo0
	 N1PQvDx+ZXyWkFQEwWKpedsPiGhQgTkw6AmVRQUTpbI7r+PUw6UpzkpGPIqB/cDEtBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BlU9EUZK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67881606A329;
	Sun, 29 Nov 2026 19:08:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BlU9EUZK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0D781F000C1;
	Sun, 29 Nov 2026 19:08:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795979310;
	bh=wiugPSpBet7k0OKorZlmdNTgz7x6gI7zV9nxg7Xj408=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BlU9EUZKs3XOBvd3WWDDE9AKHi/wI23u+kSLuJmlXE9sMYa/tnA5vCpo/t9ZWpwR/
	 HN2z7bLOpmWDSQGaDa6BmHbMoAv1ZnMadEWT8Qbr7g7pjRe3JMGceEVh6jzT5p2lig
	 1LcJdBFmFE6gycUsDNWVYDmZr5aM3dm/UprTzbyzxHaXotXDD1flwH9wY2ylDcy5F1
	 3XJ5RBIExulspoSARidwRYv1SzrUM77BPlXo1QopN5vSGwO+E9sFyAGnHGn2JeF9xc
	 25095Ec6U8KOFNsCE0BZTHrRoXouwT3ZhOX+I6F72QDX9bywi3tv1uhT8hxSi7TUSO
	 ntL8PLzrETefA==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	Brendan Higgins <brendan.higgins@linux.dev>,
	David Gow <davidgow@davidgow.net>,
	damon@lists.linux.dev,
	kunit-dev@googlegroups.com,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org,
	David Gow <david@davidgow.net>,
	Aveline Noir <jm5905938@gmail.com>,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH 2/2] mm/damon/Kconfig: clarify kunit scope of kunit configs
Date: Sun, 29 Nov 2026 11:08:16 -0800
Message-ID: <20261129190821.91390-3-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129190821.91390-1-sj@kernel.org>
References: <20261129190821.91390-1-sj@kernel.org>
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

The prompts for DAMON kunit configs are not clearly saying it is for
kunit tests.  DAMON_KUNIT_TEST is only for the core layer, but the help
message is not clarifying that.  Clarify those.

Acked-by: David Gow <david@davidgow.net>
Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Reviewed-by: Enze Li <lienze@kylinos.cn>
Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/Kconfig | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/mm/damon/Kconfig b/mm/damon/Kconfig
index 651b4fd1a844..4c32a6242d51 100644
--- a/mm/damon/Kconfig
+++ b/mm/damon/Kconfig
@@ -23,11 +23,11 @@ config DAMON_DEBUG_SANITY
 	  If unsure, say N.
 
 config DAMON_KUNIT_TEST
-	bool "Test for damon" if !KUNIT_ALL_TESTS
+	bool "KUnit tests for DAMON core" if !KUNIT_ALL_TESTS
 	depends on DAMON && KUNIT=y
 	default KUNIT_ALL_TESTS
 	help
-	  This builds the DAMON Kunit test suite.
+	  This builds the DAMON Kunit test suite for DAMON core.
 
 	  For more information on KUnit and unit tests in general, please refer
 	  to the KUnit documentation.
@@ -53,7 +53,7 @@ config DAMON_PADDR
 	  physical address space.
 
 config DAMON_VADDR_KUNIT_TEST
-	bool "Test for DAMON operations" if !KUNIT_ALL_TESTS
+	bool "KUnit tests for DAMON virtual address operations" if !KUNIT_ALL_TESTS
 	depends on DAMON_VADDR && KUNIT=y
 	default KUNIT_ALL_TESTS
 	help
@@ -65,7 +65,7 @@ config DAMON_VADDR_KUNIT_TEST
 	  If unsure, say N.
 
 config DAMON_PADDR_KUNIT_TEST
-	bool "Tets for DAMON physical address operations" if !KUNIT_ALL_TESTS
+	bool "KUnit tests for DAMON physical address operations" if !KUNIT_ALL_TESTS
 	depends on DAMON_PADDR && KUNIT=y
 	default KUNIT_ALL_TESTS
 	help
@@ -85,7 +85,7 @@ config DAMON_SYSFS
 	  the interface for data access/attribute monitoring and operations.
 
 config DAMON_SYSFS_KUNIT_TEST
-	bool "Test for damon sysfs interface" if !KUNIT_ALL_TESTS
+	bool "KUnit tests for DAMON sysfs interface" if !KUNIT_ALL_TESTS
 	depends on DAMON_SYSFS && KUNIT=y
 	default KUNIT_ALL_TESTS
 	help
-- 
2.47.3
