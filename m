Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541128;
	b=5r63lIxzeP2dulwJgzFQGSdSxzyZm5g5QUQjcz7Xm690xd+ms7OW9SkxF+Zp+LIVQRmY
	 gJimAD5ExxwW3AgbBL6LOn2DrJA9Dl/aj9YbrG7PE0275kHEgyEsILe66JZ6WDPOe2ijv
	 JnqNFf9j6Wy/14oihNr/LrC6KtEU8id339ykZhjd4WxJ1IslM3jap0E3IuyJXZ17JdFij
	 19379tOiKaeyWqqys6TIINT2tK8tCG0mwd/yxxY5eW0hABl1x/RnTFjeIliY+Ah03uUzg
	 Q8RRTejPii/AmbDpIlsJu1J8bNCW1MrwgXyLhqWcM6kNhWsI7YgduFODu+eBw14FZKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Z6MmjFd18v69XsVupEZMB1uYPerhn29IEfoohnvskqE=;
	b=Tkotx7l52xqNDBK84VWx04jA8IGoPKx3Ng4q6LN1NAmBfDxaScOMEo9H85Jsil+yuRrR
	 5R7myBe5II3H2Rj2mauqCsi+eiqxWYl2DezhXnQcbyuTXH3VP8SIEJMFf0NTQoRmSoiSv
	 dXhH1BP417i2sF8eK479/H2xcbPb3fAb6DjTNEgB1WB6BKwHKa1mIdk1CnaaCdYtACgQe
	 0T2ngqxOeaVUQ4sp71z9yOD5ZTNtjt+/a7mk+ZIuHrmoPcnuAC+9iW69czn+vX/7sxPHg
	 AgEHQ5kC8Q6ZX3ynHsNB7phjUTNF0WNsFeRMu3bOHMlCcD1pIkLUC7256vakiEb558A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RZV305Un;
	arc=none smtp.remote-ip=74.125.224.136
Received: from mail-yx2-f8.google.com (mail-yx2-f8.google.com [74.125.224.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F404606A329
	for <damon@lists.linux.dev>; Thu, 17 Dec 2026 20:58:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F404606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RZV305Un
Received: by mail-yx2-f8.google.com with SMTP id 956f58d0204a3-67eb1a27e56so422002d50.0
        for <damon@lists.linux.dev>; Thu, 17 Dec 2026 12:58:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541127; x=1798145927; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z6MmjFd18v69XsVupEZMB1uYPerhn29IEfoohnvskqE=;
        b=RZV305UnovtWjrt/W36wRVZ+I0awqJK1g9JQpMFmXVW5qTstjWvXYMhQoQmkFSp1my
         yYOHTPOnTsmdR3JOmBEwMAer3FFKDd4aYW7CS/Y23vigmcgRXayc6dMIwpgztqFwZiIN
         mkgHTvuSWydT6sz1rpmCuWV2enGIk7nLl8xzaNLZsNMAxZixcocfpCR6pKu25THI/awp
         QsfccaYsMFeZSEmZACai8EZbqyUsJpg+2UjCLbpIng0l61eWZpSts9fFlOUP6p+Q1JnE
         4tYyz+ycX5AdSkLcsG9O2sCDesTegBJcro0GtMyQQGxYY4J0UUDSHDavmZProYzDt3rP
         d5zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541127; x=1798145927;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z6MmjFd18v69XsVupEZMB1uYPerhn29IEfoohnvskqE=;
        b=rHZiBGelDSfGsk9GR7ga6zWYXDw8vZAReeTpw6BCUBX0nmZG8d8bOcKwzMNQ63HmSI
         brDioll0mUjzcwa9pgkOmFNt7WXlR8lKUwoEajb4ZGRpwMe3H70503arb+KOWD1spNcT
         i7WFah/Q9gf4qwn1HiZJdSUHsaBnPfImdJ8cM8FWkwm9eslZSl+M/rEctbN0QFhLGezT
         22GgGXggfJmgTQ8G882mw7q/hfOsCkNw3Yo4BMxc5am4SyMCalm6Kjg4mbZ4BXE+xBEF
         +QOjuC8ornLiig0w82SsyfRNsyibPOaDaczeOg3xazQ27+tH/hQPdk0W16lDPQhi6pxI
         7IjA==
X-Gm-Message-State: AB4q+uG6Iz0CIsDSVCbWGwzPdeRMh3ItHmz22gG9iC7vAYLnuK+qaTu4
	5Pc5QEz3009IT+Q+6jUqwpprYMNDXI9Slg/D7JIs/k6gbZX9LtZHUlM=
X-Gm-Gg: AZFdTZeEE4IVcO/YAtV4/gof3yv72y7o+GUvQuG7BhBonW3+zYmWoalz51rrBJRse9/
	WRQNgac19J/ef4ITV78SF/0lcVM7TgPEe24GVNz77OMN4aFf93ryijmFnNp8q8j8SArSnwsKTDX
	s9uRM40GZDyQcIuDCUNfvGIZW469zjwK10sIJiIgPvHAn6GdKDjdzdwcXtELjFpT3YJxiEHwYZw
	BE6saJkS67KZQMO+nloLLzxcLvQFJjfIrw+xHZB3z7cQBS0/GqEDvqJs6luKVwgR+RHeOLYjFPO
	Zdz8SquUjlkg5DsxyT6GovML/qSZKRc2TnxqWeNqxZmbnjJnPESTRGd8M12z9LgjJFdGAGE9tv7
	Cj5/u0BvpadBgdCf3eJCX2iq/Oj137iD877JP4QNBahEc9I+DGt6vIJ/CrcLOFk+bPcT8J1tQyi
	wJIQZXOb/LCxmC7bAyj5JgII2TqNDntSexmaFZKNOCilSLreefxqKsgiFiquJWFCFl8vEpf0Gle
	MwOTyAzvU57pP7siyF9J1rjRpBS2zjvuerrxifoBdrHzaWokcHTNItiRMFnFblW1HjWZMDDcYTB
	ghLAfcjTjYj68dhqBw1pt5ht8MFqjfSRtAf/+BiYfao6F2zL5+enyzQQts0qLdApMSQ088MzlYQ
	ZpzuA4ubmskSvoZ2piUo=
X-Received: by 2002:a05:690e:13cf:b0:67d:a7fe:a90a with SMTP id 956f58d0204a3-680bd5b708emr1681682d50.79.1797541127174;
        Thu, 17 Dec 2026 12:58:47 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:24ea:629f:b005:f95b])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680a76a7dcesm2435802d50.23.2026.12.17.12.58.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 12:58:46 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [PATCH 0/4] mm/damon: harden report queue validation, accounting, and tests
Date: Thu, 17 Dec 2026 12:58:41 -0800
Message-ID: <20261217205845.42772-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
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

DAMON's global report queue currently has three gaps: busy submission
rejections (-EBUSY) are invisible from user space, empty or inverted
address ranges are accepted, and there is no KUnit coverage for report
submission or queue behavior.

- Patch 1 counts -EBUSY submissions and exposes them owner-read-only
  (0400) at /sys/kernel/mm/damon/admin/reports/nr_dropped with ABI,
  usage docs, and sysfs selftest coverage.
- Patch 2 rejects reports with end <= start with -EINVAL before
  timestamping or locking (without incrementing nr_dropped) and updates
  tools/testing/selftests/damon/sysfs.sh for empty, inverted, and valid
  ranges.
- Patch 3 is a preparatory refactor for patch 4.  Submission and
  lookup currently hard-code the global damon_report_queue, so tests
  of ordering, wraparound, or busy accounting would disturb active
  producers.  Extract static damon_report_queue_submit() and
  damon_report_queue_exist() helpers taking an explicit
  struct damon_report_queue *queue argument, so KUnit can pass a
  private queue instance.  damon_submit_report() and
  damon_report_exist() remain wrappers passing &damon_report_queue,
  so production behavior is unchanged.
- Patch 4 adds KUnit tests for public range rejection and private-queue
  timestamp cutoffs, ring-wrap replacement, and -EBUSY drop accounting.

Verification (on mm-new 14b95caa9960, x86_64):
tools/testing/selftests/damon/sysfs.sh passed in QEMU.  Concurrent
NMI contention was not exercised by the selftest or the KUnit test;
instead, KUnit deterministically models a held queue lock on its
private queue to check -EBUSY accounting.  That is a coverage limit
only: submission remains NMI-callable as before.

Ravi Jonnalagadda (4):
  mm/damon: expose busy report submission count
  mm/damon: reject empty and inverted report ranges
  mm/damon: factor report queue helpers behind an explicit queue argument
  mm/damon: add KUnit tests for report rejection and queue behavior

 .../ABI/testing/sysfs-kernel-mm-damon         | 10 +++
 Documentation/admin-guide/mm/damon/usage.rst  | 13 ++++
 include/linux/damon.h                         |  1 +
 mm/damon/core.c                               | 71 ++++++++++++------
 mm/damon/sysfs.c                              | 10 +++
 mm/damon/tests/core-kunit.h                   | 72 +++++++++++++++++++
 tools/testing/selftests/damon/sysfs.sh        | 15 +++-
 7 files changed, 169 insertions(+), 23 deletions(-)

base-commit: 14b95caa99603d7d1c5554485075c7363a5d50f8
-- 
2.56.1
