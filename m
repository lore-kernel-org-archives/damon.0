Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541133;
	b=M48AydWWLf2Dp1tH+Gt6CscGGlG5S3YicZb1ae/sUaYtdNnCffZ/2r+bvyF6YY1Ys99d
	 DpNg1OgkWob6GUZWrl0LZYBf0qG5RTSmbOWz4zwT8UCgmYDcZM8AlzSwuIrPIh65e6Bok
	 Ju5WrkeRFXqHlrg36NDY+8fLTX8y/1OTjGUSoUNFQEfQn8tBypOUaOZ4Q+6wZzSrcd/YK
	 swc8S1jB/z32H2hdS2VJrTvgzQAd2feaw25G4bgRgb4SFkPJfst9l9kZvUHt+VAcNsuOa
	 DUYFWTTNUmSb8ntVyZo2qLJWkmMeT6PCHWdAmjvsyejUmD/DI6eGZ1Cdmq1JVD4PS1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tkayRUlYv2DZvEfGqpcP91KOuU4EcVGs+8oG/YG9KcU=;
	b=CdO48IZ1BTZ3nMlCmgqMU75aIjEzDm2xaxTgmtnoIqVjKwgc6VOFwIhv3HpO2F8pml8a
	 r7x/MDYgTEyeHl5Q8ZAEnjI+v3Pb7XiQ36BLQw1w0tlrW6SNY8U59kxCP44xX7Zm5MMtV
	 q390Tm3EVtpXf1GkO9l5uGZHS2LsEA8VJeoMvOp/6fJ1R8u19chtBlCvmDC2WXLZ46XML
	 dgonST/VwHc6ODFZkTvIt5Zm+g3tMUrC7FCfFmZgU57/l85waYSsqgLpd+m5ZkddSEwbt
	 lvqFV7ZNGnREXltKHvBTj7XDI5DCFj7LXL4URcoYCj6Uwsms4s6FdBO3RHgGAQjKhpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JKqdkE4p;
	arc=none smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD9AF606A32E
	for <damon@lists.linux.dev>; Thu, 17 Dec 2026 20:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD9AF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JKqdkE4p
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b7c62a4bcdso2962027b3.0
        for <damon@lists.linux.dev>; Thu, 17 Dec 2026 12:58:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541132; x=1798145932; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tkayRUlYv2DZvEfGqpcP91KOuU4EcVGs+8oG/YG9KcU=;
        b=JKqdkE4piI/LpXRxTEzPizghp+P9K9cTVMKSF1ZKAzKrWYg2zNoaw8izGoEUxSKlPP
         4HsAliO2SjWPyXvqEhUnhvuV6PYDhI1ijoRnwpq81F1PS4BbAm88On8jj5F6qhaNJ4W4
         trHpuUMgSUCduw2+MZUvo8CrQ6dMWQZqtmxmbCE0bzLCP3Gmq5J1rG51BOkiXRUZ6Q4n
         jFZeU3ilw+x3/Sdmbtud0J25U2fQKAka7k651qQ1wUAy3kuJWgMQjfnjG2eySFRXpJ2r
         cfdaF+3tz6roOG+bsSotAiPlWI+FlsF/wW02IvtPwxlMGGMm072a+0fvdt4Q5clP/O60
         ENXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541132; x=1798145932;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tkayRUlYv2DZvEfGqpcP91KOuU4EcVGs+8oG/YG9KcU=;
        b=g7eQc9l23XqD3XEPftnfCbDv1Qp5rF6IeDDz+3P/P5rYUCweC4UJjbkJwx8GCmhs6I
         neUbby7Uf/ySUiP6IRK6xaE3pz7tGpkUWZOv6LQDOhntyASlfiPX8HOJgr+WfZvrgQPb
         seLQeFL3O2tmda8CPhEkZJY5FwJsPXBwNbP/EN5y2Ty5PzoOU6bUa0WoASmOBPVI7S7n
         J3+YbITQG/ijR6o6Vkb9OePGLLMXeDcFPQw/zeePRtz5x0JUUvG3on0SQM15c75qTxUN
         TZeB9F4vupATB4UTfu2vSmr674JbSC2eKJwQPB3HjO5lAqQBE5LfJWDLnIaG/T06PttD
         r/gQ==
X-Gm-Message-State: AB4q+uEgo42XM9QKn153p1aTqZToX7lH7m4A1zzYXpp2jUi3UzMmlFum
	2JzxINRHcW2Ia8RkwXxb/tZx4i7lMm8wx9VNVIacUDQsfAReSyii/Yw=
X-Gm-Gg: AZFdTZc+oPxIMEdyyqmE1EIiGZ6uK61A6rab47OloERiUOQ8Br8XpGlxgeK26z54v0h
	6fpXCARlMM5BuAfPFCfC28KNWV8q2abUeT2p/gnC+eoSWOThttZ9jbXiZLEnIKyFGYhHOnCaEr0
	LMchhUQjz7WR78DZrbIdpPvosXEz9eroBDJATcZW/hceUCHCoY7bAdxDelHYEolpvkn+da0Zw6H
	zcMbQAnfMNH7vxfN9iF7y3lg3EnAdFUHQXtJedkxnk6YbWsLbYoKPHbkIUQZIUZAkCFFe9pZFjy
	IYDkknkV9SbDDY85No1SybV05XeqVYuRLUv9wfpVRuJd18jXFGcX5DwmpCoWNuREZfFnP/10fAc
	98qleUpd+0FrFtpBHO94qIvwd0YIn4ToAnaxxJoIPJd7CLJ7EMCKtKAPICKlIqLf10YoYSs8ABJ
	lg+o9EwbSDDWXyLCiA19GIMDF3I7MsWqkxDvfUS0WkCZvbY/Ig+EuhjpCb01hRE8CDmZsqipDtP
	TTg9LzdbxPArnZFDn0T0kpE7yK1hzZ/VejzIpD3gBgq6qN5EXouf+YiXD5O4tronm16T+vcPHRW
	AuwyU2fw+N13yeQb+75o9pmOwsYY7jxpexh9i/iSKPQgoTj3PPCEjIUa1S3Zqd3DNWSd58AgnMr
	sLcGnLthjsfa3IPFxNw==
X-Received: by 2002:a05:690e:4007:b0:680:c218:7d7a with SMTP id 956f58d0204a3-680c2187faamr1085886d50.8.1797541131915;
        Thu, 17 Dec 2026 12:58:51 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:24ea:629f:b005:f95b])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680a76a7dcesm2435802d50.23.2026.12.17.12.58.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 12:58:51 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [PATCH 4/4] mm/damon: add KUnit tests for report rejection and queue behavior
Date: Thu, 17 Dec 2026 12:58:45 -0800
Message-ID: <20261217205845.42772-5-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217205845.42772-1-ravis.opensrc@gmail.com>
References: <20261217205845.42772-1-ravis.opensrc@gmail.com>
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

The report queue currently has no KUnit coverage for range validation,
timestamp cutoffs, ring wraparound, or busy-submission accounting.

Add damon_test_report_reject_ranges() to verify public API rejection of
empty and inverted ranges without altering timestamps, and
damon_test_report_queue() using a private four-entry queue to verify
zero-based ranges, timestamp cutoffs, ring-wrap replacement, and -EBUSY
drop accounting under a deterministically held lock.

Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 mm/damon/tests/core-kunit.h | 72 +++++++++++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)

diff --git a/mm/damon/tests/core-kunit.h b/mm/damon/tests/core-kunit.h
index e7cef4792923..ed5efa05233c 100644
--- a/mm/damon/tests/core-kunit.h
+++ b/mm/damon/tests/core-kunit.h
@@ -2537,6 +2537,76 @@ static void damon_test_call(struct kunit *test)
 	damon_destroy_ctx(ctx);
 }
 
+static void damon_test_report_reject_ranges(struct kunit *test)
+{
+	struct damon_report report = {
+		.type = DAMON_REPORT_TYPE_USER_REPORT,
+		.addr_range = { .start = 2, .end = 2 },
+		.jiffies = 123,
+	};
+
+	KUNIT_EXPECT_EQ(test, damon_submit_report(&report), -EINVAL);
+	report.addr_range.end = 1;
+	KUNIT_EXPECT_EQ(test, damon_submit_report(&report), -EINVAL);
+	KUNIT_EXPECT_EQ(test, report.jiffies, 123UL);
+}
+
+static void damon_test_report_queue(struct kunit *test)
+{
+	struct damon_report reports[4] = {};
+	struct damon_report_queue queue = {
+		.lock = ATOMIC_INIT(0),
+		.drops = ATOMIC_LONG_INIT(0),
+		.size = ARRAY_SIZE(reports),
+		.reports = reports,
+	};
+	struct damon_report report = {
+		.type = DAMON_REPORT_TYPE_USER_REPORT,
+		.addr_range = { .start = 0, .end = 1 },
+	};
+	struct damon_addr_range first = report.addr_range;
+	unsigned long first_jiffies, last_jiffies;
+	unsigned int i;
+
+	KUNIT_ASSERT_EQ(test, damon_report_queue_submit(&queue, &report), 0);
+	first_jiffies = report.jiffies;
+	KUNIT_EXPECT_TRUE(test,
+			  damon_report_queue_exist(&queue, report.type,
+						   &first, first_jiffies));
+	KUNIT_EXPECT_FALSE(test,
+			   damon_report_queue_exist(&queue, report.type,
+						    &first,
+						    first_jiffies + 1));
+	for (i = 0; i < queue.size; i++) {
+		report.addr_range.start = 10 + i;
+		report.addr_range.end = 11 + i;
+		KUNIT_ASSERT_EQ(test,
+				damon_report_queue_submit(&queue, &report), 0);
+	}
+	last_jiffies = report.jiffies;
+	KUNIT_EXPECT_EQ(test, queue.nr_reports, queue.size);
+	KUNIT_EXPECT_FALSE(test,
+			   damon_report_queue_exist(&queue, report.type,
+						    &first, first_jiffies));
+	KUNIT_EXPECT_TRUE(test,
+			  damon_report_queue_exist(&queue, report.type,
+						   &report.addr_range,
+						   last_jiffies));
+	KUNIT_EXPECT_EQ(test, atomic_long_read(&queue.drops), 0L);
+
+	/* A private queue models a held lock without disturbing producers. */
+	atomic_set(&queue.lock, 1);
+	KUNIT_EXPECT_EQ(test, damon_report_queue_submit(&queue, &report),
+			-EBUSY);
+	KUNIT_EXPECT_EQ(test, atomic_long_read(&queue.drops), 1L);
+	KUNIT_EXPECT_EQ(test, queue.nr_reports, queue.size);
+	report.addr_range.end = report.addr_range.start;
+	KUNIT_EXPECT_EQ(test, damon_report_queue_submit(&queue, &report),
+			-EINVAL);
+	KUNIT_EXPECT_EQ(test, atomic_long_read(&queue.drops), 1L);
+	atomic_set(&queue.lock, 0);
+}
+
 static struct kunit_case damon_test_cases[] = {
 	KUNIT_CASE(damon_test_target),
 	KUNIT_CASE(damon_test_regions),
@@ -2583,6 +2653,8 @@ static struct kunit_case damon_test_cases[] = {
 	KUNIT_CASE(damon_test_last_region_quota_reset),
 	KUNIT_CASE(damos_test_sz_ops_filter_passed_last),
 	KUNIT_CASE(damon_test_call),
+	KUNIT_CASE(damon_test_report_reject_ranges),
+	KUNIT_CASE(damon_test_report_queue),
 	{},
 };
 
-- 
2.56.1

