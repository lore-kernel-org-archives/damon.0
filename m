Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541130;
	b=Qfaafd41xPPgRI4frutMtjtQmp3Janw7UdotQ75aawkKqaKI7Q5DfD+QQDLny+JhhMm9
	 xBZB/ZXuZYTQ62GVu2PCzZvG+uaU9eu4HEYlHedCHOu2ZqPBrCqUt0iFxmbRJka+3vA92
	 49BgJhr2cIF9QYOw2yzBgmWaqZY6aQDT3lKoLV0yA0gI57eXTBkXGTxj7pUJldlvP1Ixy
	 CuwY2+NQf5sYBuM4RVzfqn7Uk5/CATmKiXcRmZzbdERoeJcQ8ZbkZ2dcME0K9zMb8WY+8
	 4p5OA8wyoXIu0R/dWOkJBhc5DZ0Xa3a4N262XHqGZidtkzhO8SQDSrn3Ov+HCIC44aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FeiRSn9LI9QMoUv6LSTI1ctprd5sGTfnXfV3CACPhgg=;
	b=L7YK9gCdam9a7SZnUMM/OMCqGcesJuev5prGdsTGwnbBWM3UVGngAqaZSyJSr1wqvB+/
	 v0pfSV6wXeW8hSmTCB0S1NwumsNu82ks5AkHB+5/6NU17Mol5KOioSGIOwat8Mfv4hDV7
	 EcgLzUVGyB+NJidO1/Bb/9stqjONst10uduWvlklYHBgYrPjqXhWQQ3OqPEi3LHvxcwu1
	 mWg3pOQURd3k8DOjeZH5i5hL/IO891C4Gcw3pd6JMPayfCCHx/VjyJb/Ra1Lkisa5y1g3
	 onkBMrtAv02rFQrFMzz4szeg2GTyMKFj+NewEuFqBv4oLxt7uQm/UQVozYF4za7GpJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j9iUHrny;
	arc=none smtp.remote-ip=74.125.224.136
Received: from mail-yx2-f8.google.com (mail-yx2-f8.google.com [74.125.224.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC37606A329
	for <damon@lists.linux.dev>; Thu, 17 Dec 2026 20:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EC37606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j9iUHrny
Received: by mail-yx2-f8.google.com with SMTP id 956f58d0204a3-67dadb25d08so424863d50.0
        for <damon@lists.linux.dev>; Thu, 17 Dec 2026 12:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541129; x=1798145929; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FeiRSn9LI9QMoUv6LSTI1ctprd5sGTfnXfV3CACPhgg=;
        b=j9iUHrnyOOcfArbbPLmgcchJoDVqkOm3/a7D0dUI/VNFuAN035fRhdqn3vQEiIExVG
         pTCSfL2EGKpC93srLZmbCMxg/x7Q/v8RQyL2Jcj/b0c7OObP8aUkBMFUEdJLdqBzE0X4
         VrGHzHPLQPlI6GEcOcoCLysZdngwdt0HuGRAf3jytWEk5V8auGkSXMOzEtYpceJNAFm3
         mUMXyrvl6HI9vV81jOrKxeE1E9O/KqcTQ1BypJbWYvN7F2kYNjbAe1YqiGnZTXMbjD35
         uMqlmfqxtsLBpib3SlbKQuTMWklrnuuPRzomhML3uW6IYq6FFbbhRzXD0RLnkBj58XBx
         prgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541129; x=1798145929;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FeiRSn9LI9QMoUv6LSTI1ctprd5sGTfnXfV3CACPhgg=;
        b=k78YDFOBvZIh9NeJMBy3wAZvzLHGDDkCUvdCZYFhztnvrUzkcNSjwBZU8WqIFZfRiU
         VwxTBw3c9SIvNN1ESJoVlJuA9OEyF22e+CKItovzyXAvV7ddWmsOIWWIk3mdAiFJASP3
         z6wUxIIM/AAqZ+nNMyg8V8eXN1NHvrmWQ46dyNsZL1GigVM/RzU1LnSqGzUDF3+exen1
         S4i2yWKI141j0rx0qQgdsartxVo0c98J3E6SKhGgmkGxVcCeriO2mf8t7imazeU4sZpa
         QkoczsOmueajCrUINue7XrdKklYKlaIU+rvQNuw0DnEFLDr5ZWE7JDgDpYzFHvRSDXMv
         LKZg==
X-Gm-Message-State: AB4q+uFQLMTOUmRKro2k/hT76keqo052gpDOBdaFvLx3DIxblHLjYmRI
	mTMR32eAkKmEv/Gv+7tFvrJuJTmt53lq6n8J2VfZXrLHjGUuJXCGvfM=
X-Gm-Gg: AZFdTZcOCLEdph91aHU7jsGTJv7ga47pqcJPzfnmy66CqiRa8IeyreCgKpduD2/hDqD
	wM0MQwGQWgKtzoZcFXUzNSxXDAEYjq5npO8Xjy5vV0tjLK1e8Gs0LmJhL8cjuSEHpTkgvO9aiZ5
	WTwbfPY7QbGqWkXaZwDA4/NQpMqDF10ZqknADKW2mxDmzaU5pFZ8A7TEq4icokveXo7boUy/rhI
	+1WeOQ/90MlVnqS9dGifHTFylTfilwrybFWNB1PkvTtQswQe6hv3h3iVvK/tUguJsiMerNzN4Yr
	8gvEIFxKFJxZtILuHhPaPPZkhJbGtXh74gJArOQDnyG4MxH5RNvmtLs2hi8pQcC0GN5S5LSRc/T
	QLjfs5XBnaCuzcyv0fQoQ1tiW6g3UGddmf2tu4a4RI+P5ZpkTrezGUmCWlpT3iNzQ8CSok1acTR
	VJ5yLWf/GpHuZW8QhZ9RGsXH7aW/be4vApCnKbHccjJhrM0oiB4r1DLCFjnCNKCjUVqgOFegKjH
	gy0IjlIMJ0EGLsLyttsBzJ/O4of4Z9KWatSUETEFbGVzPBRqrxL6R0wdsONaqzU20rhP5EpX76v
	/k5S4Q2PYMiN8f7gda0oavVguFi/3YXEg8TrDi29/px3N1kSdYpb536ZpPmIfSM6cUblP4LlGai
	sH64F0gg1SG2qj0JqHKuwrIfpGiHHxlzoau6J/f4=
X-Received: by 2002:a05:690e:4792:20b0:67b:efba:9b8c with SMTP id 956f58d0204a3-680bd5cf777mr884736d50.90.1797541129416;
        Thu, 17 Dec 2026 12:58:49 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:24ea:629f:b005:f95b])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680a76a7dcesm2435802d50.23.2026.12.17.12.58.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 12:58:49 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [PATCH 2/4] mm/damon: reject empty and inverted report ranges
Date: Thu, 17 Dec 2026 12:58:43 -0800
Message-ID: <20261217205845.42772-3-ravis.opensrc@gmail.com>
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

Report submission accepts ranges whose end is not greater than their
start.  These do not describe a nonempty interval, yet consume queue
entries.  The manual sysfs producer does not validate their ordering.

Reject such reports with -EINVAL before stamping their time or taking
the queue lock.  A range starting at zero with a greater end remains
valid; this check does not validate physical address resolution.

Update the DAMON sysfs selftest so submitting from an untouched [0, 0)
producer, an equal [start, start) range, or an inverted range is
expected to fail, and verify submission succeeds once addr_start <
addr_end is set.

Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 mm/damon/core.c                        |  3 +++
 tools/testing/selftests/damon/sysfs.sh | 14 ++++++++++++--
 2 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index a80fd1425d94..9e3dfbc54753 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -2378,6 +2378,9 @@ int damon_submit_report(struct damon_report *report)
 	struct damon_report_queue *queue;
 	int lock_old_val;
 
+	if (report->addr_range.end <= report->addr_range.start)
+		return -EINVAL;
+
 	queue = &damon_report_queue;
 	report->jiffies = jiffies;
 	lock_old_val = atomic_cmpxchg(&queue->lock, 0, 1);
diff --git a/tools/testing/selftests/damon/sysfs.sh b/tools/testing/selftests/damon/sysfs.sh
index 8a090b73c4e1..d18fff859356 100755
--- a/tools/testing/selftests/damon/sysfs.sh
+++ b/tools/testing/selftests/damon/sysfs.sh
@@ -520,8 +520,8 @@ test_producer()
 
 	ensure_file "$producer_dir/producer_state" "exist" "600"
 	ensure_write_succ "$producer_dir/producer_state" "on" "valid input"
-	ensure_write_succ "$producer_dir/producer_state" "submit" "valid input"
-	ensure_write_succ "$producer_dir/producer_state" "off" "valid input"
+	ensure_write_fail "$producer_dir/producer_state" "submit" \
+		"empty range"
 	ensure_write_fail "$producer_dir/producer_state" "foo" "invalid input"
 
 	ensure_file "$producer_dir/addr_start" "exist" "600"
@@ -533,6 +533,16 @@ test_producer()
 	ensure_write_succ "$producer_dir/addr_end" 123 "valid input"
 	ensure_write_fail "$producer_dir/addr_end" foo "uinvalid input"
 	ensure_write_fail "$producer_dir/addr_end" "1.23" "uinvalid input"
+
+	ensure_write_fail "$producer_dir/producer_state" "submit" \
+		"empty range"
+	ensure_write_succ "$producer_dir/addr_end" 122 "valid input"
+	ensure_write_fail "$producer_dir/producer_state" "submit" \
+		"inverted range"
+	ensure_write_succ "$producer_dir/addr_end" 456 "valid input"
+	ensure_write_succ "$producer_dir/producer_state" "submit" \
+		"valid input"
+	ensure_write_succ "$producer_dir/producer_state" "off" "valid input"
 }
 
 test_producers()
-- 
2.56.1

