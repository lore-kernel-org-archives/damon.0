Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795906921;
	b=DcvjHtcWDgttaVTJmxsMQgjy3VMkPqvYRBWq08Jy1NC3Qc8GpJaTo34zCjuUzEWHy9xd
	 MeHPc5AJklqfH6kn0kIDmN6Ydlg6tzR9tMCnxG+YrGJ9d7eSdhwP4Kg26whsf1JmT6XOS
	 K29xkc5q8fSRKmcXU3PolylyGyhb+PRjfM6yv8lwFAE//keFVRhdNk7HVRORsSE1FvzTu
	 2lrVQKZOKsnBjVOOqZePo5UX/ygF918SlZR0pjvBfsEP4PUEsSTI69UMlmPN5TblvJprE
	 jTOUM8ii9KIZvY99Lk9Ib1izZZDvVmdQpsuRDI4gt9qPhiycY8uRp/vmPH9witxCZUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795906921;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5M1RUkI/ahMv7vKGcm5MrT5TEYEOPNZt4PA90gwmmeY=;
	b=ToC9SNuLmLN1oDvSikAswaY9Ji9WWfh08kNde/KzigkcyakRwqPlN4vISNH+rP4zQqGF
	 5hGfiUAYAX11bV9sLM5NUBHMVFckgOkSmVZ6w9reqcnoB5W+2ZhDl0SsxKgXne+N3MunG
	 9QWDoRbP1eam7lu++4Ekrid/jKOfTAImK+bnMP+eigwP581EdLCOQ4paxX7Kg8hbC9gMX
	 3y9qfAFx45oUZY0ve2fI1O7rLNrdGlegu156ZDCqmCC49rkk2mKzYv27U6oDtvjQEo4eA
	 gdg/EYCwB78/0WrtgAktdR33fLf4nJpBRGqN/NSkAJkGCn4DZaLo7+dDZBG6f6NcCyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZambDvYC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F5BA606A325;
	Sat, 28 Nov 2026 23:02:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZambDvYC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 075531F00898;
	Sat, 28 Nov 2026 23:02:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795906921;
	bh=5M1RUkI/ahMv7vKGcm5MrT5TEYEOPNZt4PA90gwmmeY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZambDvYCcdmcjnA+Y0Z4GUtEBsYI0YdDYljgFMAJIa+dtMUPXi54o3DaEkDr+W5PO
	 vA5MfdXfSl/3EYLhXwBIlP2t8LSQfh7FiR018ACsT+FjZADhapm4IGUj9eR/f7osjz
	 qp59EAjRRlSGdaNhcDTqkDF1kIOBbDBDyMFo6LvIOCq0dDd/WDYSJjZSvwrqCpkQ91
	 o4A9wRe9w13UDiA8qCpp9WjSnyW795U7IrVZunWxqCowfA1X8yk7zGi7m8N32WCLcy
	 WpqlfLbl7F24KbQ6muxCZsenX8g9w5dGTYXbp9Ls6g8XwTmQ432OchkVvCrNe3ne6l
	 w48EczQENAk9A==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Brendan Higgins <brendan.higgins@linux.dev>,
	David Gow <davidgow@davidgow.net>,
	damon@lists.linux.dev,
	kunit-dev@googlegroups.com,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org
Subject: [RFC PATCH 2/2] mm/damon/Kconfig: clarify kunit scope of kunit configs
Date: Sat, 28 Nov 2026 15:01:52 -0800
Message-ID: <20261128230153.590355-3-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128230153.590355-1-sj@kernel.org>
References: <20261128230153.590355-1-sj@kernel.org>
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

Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/Kconfig | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/mm/damon/Kconfig b/mm/damon/Kconfig
index 651b4fd1a844..7054fc8f3196 100644
--- a/mm/damon/Kconfig
+++ b/mm/damon/Kconfig
@@ -23,11 +23,11 @@ config DAMON_DEBUG_SANITY
 	  If unsure, say N.
 
 config DAMON_KUNIT_TEST
-	bool "Test for damon" if !KUNIT_ALL_TESTS
+	bool "Kunit tests for DAMON core" if !KUNIT_ALL_TESTS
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
