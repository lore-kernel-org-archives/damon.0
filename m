Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796580745;
	b=YMirAO9pbeeOhR9+9O26243/fQW/zdUoH3tYCVstV4hVZAARmzV9p9ZG8yC2HoV3TzDd
	 mmA4OuUkD4MAUUbG3J8hj9J8pTIDmtWVdge+wXZsL5FDYfHQwlumzxvJi0JeBG1FSIKNM
	 NL92h5YfC8v9w7BwHpOXAAzKX4/n+sE6sqRoMPFqy1MOjAJI0TwtIAwwP2TwmFbLVRHFN
	 gOvrLgGU9IiD1zsROz76w/fl+d3Sdtzixo6cERJmbCQRuqiFPqH/Q9dy4XAuhlJl5lO9m
	 NaH1hSywDMhk0RabWxKy4QMRF/nfsWxo7oG5TkdWtlGpV8q2lU3iZM1FnG7Bx7y6Dyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796580745;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jhRy1T0AJkUyUI4JG2QRBo9vuSgAGnUftWAxDCl4Gjw=;
	b=xnXAJPTNbiUqWrVc+ke/ZVKlrzpepXPPQQC1YyQ1b31MoO7hIumpTJzRUWeqGt7Icqrw
	 XZJHPZMQAGyipSDE4kWl/+XCfaPnhqMZxygBTp54Z/HLAEOsVJheHOg4Ug+yyoMvUFTUP
	 YrKtGZjtCwF4gCd8ls2P7uLlHi9AChazKjocHKq6SUpLcF+mTyaX5HW8fHelEFdDyJmto
	 EPOwUDtpw3vYYon8PDgjROzyxqniQk+F7i4q54h32cEyDdhb3qKtO3DvJ7TNXzebZCqpN
	 CjUCcUfXZf1oL4xLlULv83NJS6xQER8C0SV9tHvmwni69/AgMwZId2WKsM4X2bFWAng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T19xO75D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12307606A31F;
	Sun,  6 Dec 2026 18:12:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T19xO75D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD9A21F00A10;
	Sun,  6 Dec 2026 18:12:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796580744;
	bh=jhRy1T0AJkUyUI4JG2QRBo9vuSgAGnUftWAxDCl4Gjw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T19xO75D+AOhyvonskhbXbXOZAvBma7MMuhE1PKIclbKE6N1K1KXigMM087w/8DHB
	 uGz6hcLSt8h0seGrwYjzuazrnaVzS7OVMWJP9co9a21fj+QF08YtCZ2qljSE4PwhdC
	 aNPOsbHf3i8TPyIetU60cPqpXHxAeu37TfhyvAtEayGWGw1FfnVJyHLw5+gck8igqK
	 emxKIMyFRpT+NBtVmkv+/rqkgp/Bf26FWXbnYLWqDSRtcr+J+P/EKKnyHTZEdkTmw2
	 qzB3V4I6G76fNtvKWQdV1NG50yddqsEI9YMDRtQvzvuM1ewykIJRaZOzRIl+LmRcS1
	 r+e+1kkgP0SZQ==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Enze Li <lienze@kylinos.cn>,
	SJ Park <sj@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	damon@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH 3/3] selftests/damon/access_memory: disable THP for deterministic access pattern
Date: Sun,  6 Dec 2026 10:12:14 -0800
Message-ID: <20261206181216.85373-4-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206181216.85373-1-sj@kernel.org>
References: <20261206181216.85373-1-sj@kernel.org>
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

From: Enze Li <lienze@kylinos.cn>

The WSS estimation selftest always reports zero with a 100% error when
the system runs with THP='always'.  The reason is that DAMON clears the
page table Accessed bits but does not flush the TLB.  If the TLB still
covers the whole workload, the CPU never walks the page table again, so
DAMON sees no accesses at all.

Commit 891d206e27dc ("selftests/damon/wss_estimation: test for up to 160
MiB working set size") tried to fix this by making the workload bigger.
That only works with base pages, though.  With THP='always', khugepage
turns the workload into 2MB pages, so even a big working set fits in
just a few TLB entries.  TLB sizes also differ a lot between CPUs, so
there is no single working set size that works everywhere.

On a 4 vCPU / 8 GB x86_64 VM, the test fails with THP='always':

    50-th percentile error 1.000000 (expect 10485760, result 0)

Setting THP to 'never' makes it pass at 20MB:

    50-th percentile error 0.001758 (expect 20971520, result 20934656)
    75-th percentile error 0.002734 (expect 20971520, result 21028864)

So make the workload itself predictable: turn off THP for access_memory
with prctl(PR_SET_THP_DISABLE).  Then it only uses base pages and DAMON
can see the accesses no matter how the system is configured.  It is a
process-wide setting, so one call before the allocations is enough.

Signed-off-by: Enze Li <lienze@kylinos.cn>
Reviewed-by: SJ Park <sj@kernel.org>
Signed-off-by: SJ Park <sj@kernel.org>
---
Changes from v1
- v1: https://lore.kernel.org/20261205145917.875356-1-lienze@kylinos.cn
- Collect R-b: from SJ.
- Rebase to the latest mm-new.

 tools/testing/selftests/damon/access_memory.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/tools/testing/selftests/damon/access_memory.c b/tools/testing/selftests/damon/access_memory.c
index 567793b11107..9bdd6244b3ba 100644
--- a/tools/testing/selftests/damon/access_memory.c
+++ b/tools/testing/selftests/damon/access_memory.c
@@ -7,6 +7,7 @@
 #include <stdlib.h>
 #include <string.h>
 #include <time.h>
+#include <sys/prctl.h>
 
 enum access_mode {
 	ACCESS_MODE_ONCE,
@@ -37,6 +38,11 @@ int main(int argc, char *argv[])
 	if (argc > 4 && !strcmp(argv[4], "repeat"))
 		mode = ACCESS_MODE_REPEAT;
 
+	if (prctl(PR_SET_THP_DISABLE, 1, 0, 0, 0)) {
+		printf("prctl(PR_SET_THP_DISABLE) failed.\n");
+		return -1;
+	}
+
 	regions = malloc(sizeof(*regions) * nr_regions);
 	for (i = 0; i < nr_regions; i++)
 		regions[i] = malloc(sz_region);
-- 
2.47.3
