Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795442;
	b=HB5kMuuDm0DzYA4Qhf7IRJfxmwf7COh6PYv8kVUZzXju7/cZX7St54TRTESt9+ZuYVlQ
	 i7ntuvNMy6JWbHcRoey/t0kS78c4q/tQmlqImArxc1DHB3TMRQI8U3LaZpJ2uFuNHwsyi
	 ivNNd8p7tSm9aedbN9Q3Vi+R1K+w/XY4DVciOEzE8QpwVKsr0tZkVBlTnodkvZqHRSywN
	 0Fc5vVTVK+dMlu0s/E54USjFJaS+npp5+FyYriwGVB1VKKu76WrZICcjCLEhzkrH6u0lk
	 3Dhejaw5sPD/9yG1WZ0ZotX7nhItOQrsAxLUJHjOMSO/yM4nLJDE2Sq01qncgmrzGGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dM7LZEMphihD4py1rXmfXuy0XAMVgOJJjxPSirjtFD8=;
	b=Q+XeUsxYqKIubqFmh7YUCsryPFCVzNgZx+e+UpWoCmgvqSoRNSAKWyzgyjjsELVNIWDa
	 po9kH6y8B9cbmXz7mofDq0lzpM7LqguPkRUcU+n4GkCz0fgms2MZjPuBU+BZG6ZRNR8cb
	 IP0MEy7xRx4NHkz5FnMR/H7iQ+ij7SYanv35aQuGL0lMQNLExnQ3rz/WIepfGM4wzjrUx
	 Lwy81JAeMQjuLG7D5Xs+8c9FxP5b21zUl8idfX09CRwRQSOEdq7PNpTKQl+XYfO4+AFk3
	 c70hZgCVtp3l7+9X9yaagiYU5n1l2qqFVF08LfjldImL9yPmqOxaZVEGi7QYHjp3xjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K4vIdnY6;
	arc=none smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A96C606A32F
	for <damon@lists.linux.dev>; Sun, 20 Dec 2026 19:37:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A96C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K4vIdnY6
Received: by mail-yx2-f4.google.com with SMTP id 956f58d0204a3-681e43fa1dbso501459d50.1
        for <damon@lists.linux.dev>; Sun, 20 Dec 2026 11:37:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795441; x=1798400241; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dM7LZEMphihD4py1rXmfXuy0XAMVgOJJjxPSirjtFD8=;
        b=K4vIdnY6SoWNThJY5BHS6tU39cSExVaS240ERVj54Zui2QPUBMFrgNK7HMyk38dCEa
         38w1xbVfnZU+azH/0IsX9jTlUVtFZBdEqIp0QzBw8XUvqN1T1+BtW+6fvHtb2EgpMBCe
         sgjzUh7sgsthrTeuTOmtz2zeXersSNjq+STEk9OGQ5GRhwawAZTnZxVpM9YE3g04k7cM
         NRJM4zvHpV5yvIiFE3mL61ea5PYuFqLjjYzLa/wvNQujzfvu3u+cIYBxJUu+9oAVW122
         00FtbZUXXwcdQg5NMFAQQJyuv2Eyu88HzXjngouddk8AW92p7G3VfHl0uw6Rk1gcl/Fo
         /IRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795441; x=1798400241;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dM7LZEMphihD4py1rXmfXuy0XAMVgOJJjxPSirjtFD8=;
        b=DiagpgcpZjMhnmlpgBzlaJSNHVmGkmr9hezPE+/IOLAWgDA1oKoVmTpfTjqXsdrkkw
         ztzoCoeo7Hn5ibKA1j8J4Z3FLfVdP6p2tud9IYxoG5iSdRb1q/dP0Qs3ZP/NLZykwcsE
         etVISRpxOQAE2eJlUddv3EGHV3PKdjO1wGr5BZtUCBlhfp0gqLIZJBAf1KvX7SI334o3
         ThjFUlSOdvulq9M8lAU+vNP0fejMvE8pLT+kmypvECqxzMeM/U1hpIiqO5WPt5cRXmt0
         EI+pFOaewf5gIPCQLiOnKJclBgN2nSk93FYvG+ZGKBohT/cDDlvWxwVj0qMJ+UPPUSN2
         C6GQ==
X-Gm-Message-State: AB4q+uGvcPfOlEU9Ma8gfc6Qzzy4JMentLCev8BrNuioarIf4ijL3Px0
	m5sxzVcz70eDqQRySitDlmnYlQN6G0YHuxjUIZoNxtGul/kls3IGNSc=
X-Gm-Gg: AZFdTZeJDhowwqn01JQ5myFBgZvnh9l8zPmjqY0+rhNGZfsg5fFuru19X9bIXsXkThz
	h8+yE7aNejWNge0vvzFv2F/FPeNuXm7i4ZtnPXEm4dgVkk5jQRTgmvNjPQriVjMBb97LyHllsxq
	DB/TmOewUGRzx9shEK3587ZBxHPizP31/lIjbRg5ymiMOJQ2Cal1ROLTi5i4rL2w89vzs9KQl+D
	AsWkU2p71UPeVKMcjAG4QKl6qaEJ8vpkSw17ChQLL3gxzLmz9Z/xwSmUQ4s2MmyHtoBJ73fBRJz
	KGwFfFRW3nElJxt+k0shP/uc/xUmeCYVXVVgYOkLL4pQjRwPhcBFSMm1aofZOhRCZEfK6Gi6lUs
	ILfx+dDImJ0byqRI3VTN7wNsgL5fMCeAavphy9uAKK0otikakrQvp0N+i0dm6xOUeZXIcSp+hVD
	/X0Za3ZpbQHUgBNLDJK6+J6uykEO/mp1U0yzLVVPQtPwYx0t8v8HO5WZk0+6OnGwFHw1+YGbcol
	sgDuJ0WOWHhqWmo8KjK7R67f156Gxhug3Hyb2fgMxubPEXH8X3eBKk1WGKLHoa+K1H3pEG01CQ/
	R09+vnSDt0fmVcxNAoim5DlpvseIwTY4zKs//J1QAiahzha6fJ89VXMfw4bMsTjgulpm0eRdF4a
	bEmWpyJqZhnrLQCaMHg==
X-Received: by 2002:a05:690e:1182:b0:680:ccaf:a09e with SMTP id 956f58d0204a3-681d9e7f85dmr1576164d50.45.1797795441343;
        Sun, 20 Dec 2026 11:37:21 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:7817:66f8:a09f:a372])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681e6d0e23fsm1226029d50.14.2026.12.20.11.37.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 11:37:20 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [PATCH v3 2/2] mm/damon: add KUnit tests for report queue behavior
Date: Sun, 20 Dec 2026 11:37:13 -0800
Message-ID: <20261220193713.65239-3-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220193713.65239-1-ravis.opensrc@gmail.com>
References: <20261217205845.42772-1-ravis.opensrc@gmail.com>
 <20261220193713.65239-1-ravis.opensrc@gmail.com>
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

The report queue lacks unit coverage for timestamp cutoffs, ring
wraparound, and busy submissions.

Add a test using a private queue to cover zero-based ranges,
timestamp cutoffs, replacement of the oldest report when the
queue wraps, and -EBUSY under a deterministically held lock.
The private queue avoids interfering with active producers.

Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 mm/damon/tests/core-kunit.h | 44 +++++++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/mm/damon/tests/core-kunit.h b/mm/damon/tests/core-kunit.h
index fdc2ac51ccbb..323bb0280404 100644
--- a/mm/damon/tests/core-kunit.h
+++ b/mm/damon/tests/core-kunit.h
@@ -2556,6 +2556,49 @@ static void damon_test_phys_addr_over_4g(struct kunit *test)
 #endif
 }
 
+static void damon_test_report_queue(struct kunit *test)
+{
+	struct damon_report_queue queue = {};
+	struct damon_report report = {
+		.type = DAMON_REPORT_TYPE_USER_REPORT,
+		.addr_range = { .start = 0, .end = 1 },
+	};
+	struct damon_addr_range first = report.addr_range;
+	struct damon_addr_range *last = &report.addr_range;
+	unsigned long first_at, last_at;
+	unsigned int i;
+
+	queue.reports = kunit_kzalloc(test,
+			4 * sizeof(*queue.reports), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, queue.reports);
+	for (i = 0; i < 4; i++)
+		seqcount_init(&queue.reports[i].seq);
+	queue.size = 4;
+
+	KUNIT_ASSERT_EQ(test, damon_submit_report_to(&queue, &report), 0);
+	first_at = report.jiffies;
+	KUNIT_EXPECT_TRUE(test, damon_report_exist_in(&queue, report.type,
+			&first, first_at));
+	KUNIT_EXPECT_FALSE(test, damon_report_exist_in(&queue, report.type,
+			&first, first_at + 1));
+	for (i = 0; i < queue.size; i++) {
+		report.addr_range.start = 10 + i;
+		report.addr_range.end = 11 + i;
+		KUNIT_ASSERT_EQ(test,
+				damon_submit_report_to(&queue, &report), 0);
+	}
+	last_at = report.jiffies;
+	KUNIT_EXPECT_FALSE(test, damon_report_exist_in(&queue, report.type,
+			&first, first_at));
+	KUNIT_EXPECT_TRUE(test, damon_report_exist_in(&queue, report.type,
+			last, last_at));
+
+	atomic_set(&queue.lock, 1);
+	KUNIT_EXPECT_EQ(test, damon_submit_report_to(&queue, &report),
+			-EBUSY);
+	atomic_set(&queue.lock, 0);
+}
+
 static struct kunit_case damon_test_cases[] = {
 	KUNIT_CASE(damon_test_target),
 	KUNIT_CASE(damon_test_regions),
@@ -2604,6 +2647,7 @@ static struct kunit_case damon_test_cases[] = {
 	KUNIT_CASE(damon_test_call),
 	KUNIT_CASE(damon_test_phys_addr),
 	KUNIT_CASE(damon_test_phys_addr_over_4g),
+	KUNIT_CASE(damon_test_report_queue),
 	{},
 };
 
