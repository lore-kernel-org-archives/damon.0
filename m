Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795458;
	b=eG74CdKG3R8oWw5/uta/wPAMHYRgJo+N0qVVLMrpq/vRFpf6TtGr+1/4Kr7bNlkam8LO
	 DysszOsltRe9pUKlbhRGoJ0K17J6yuYckcBpadTPJ47AlLB1uYAQcT8TH5s5dZLiqgmti
	 7eSdhpUa/4pKLfxfd5kuFOEIxAuExKVmJXKNXUAS2W7vouYrjm5f83W+c4Y7smaOgDw1U
	 BTRMOy9B2o0K1c1JaWYeVW1YXwZR3I09hUp0kLMweGGXqHIUH5zRw95k4QK82XlQmioo/
	 U2NnxEvT0eSgQZfUWBP/MCl1CbPHRwPEgjqsr6Vi7ajZJgVn4WY79ERPwWLONfrPP6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795458;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CvWtG0MPkDdEnFs1gzb6yYrQTe6rf2+M+iPLrP3l6lM=;
	b=i+B4DdIaVI81mjJtE2asTBs3GQ4PS6HADEmmHv+OG0CQkBXOX6wT/12Diy1irTPx87L8
	 ReUVWGaDm3bGPYdmAJX7B7UehlAnqc8KMHls/pFROez2xHiUiUflkXlLZzms7V41hcLky
	 0ehAI1GkfHMuvBSsc8vdm3B+1ayr/norEZNFMvolYE3mHD6g1ADHfU23v8aZ2iyisQfA3
	 1MG/TBvExFX1+pf7yXwaEYsFur5XRUdf5Hj8sjhzaQM/rzTPxLK/D/1NF30zYCrICUBas
	 /G/L1P1f93FhCvvwSf7ME+LMOuNyu3qTiJY5zV0oElB/QtcvKtx4a2S+E3+ZBTdcZ4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nmew7rnN;
	arc=none smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8B7E606A32F
	for <damon@lists.linux.dev>; Sun, 20 Dec 2026 19:37:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8B7E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nmew7rnN
Received: by mail-yx2-f4.google.com with SMTP id 956f58d0204a3-681e43fa1dbso501517d50.1
        for <damon@lists.linux.dev>; Sun, 20 Dec 2026 11:37:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795457; x=1798400257; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CvWtG0MPkDdEnFs1gzb6yYrQTe6rf2+M+iPLrP3l6lM=;
        b=Nmew7rnN/QtXHUAHeIoyttzp0GUI1TV3daHj6rXd1cvbyM47rOnqj3uXC/hQW2HTRv
         4P5Aaic5PUlcySISaC9cKgbVVkV8/ctK5wsq26c0nHsuKYuBOqe2cmTCr+zuL9V6Z3qQ
         Xjl+IXQHbqC05XKZana+CUNljAVZS3onCGb+yWxK0DXm5Vg6K9P3/GGZn6ELRVCg9Ko0
         PO9Z7daj+9FC837FBklCdCWf/vS31smF7GbC9A47JQGDPUld1zdXwipEAUNGzxViiFMq
         NtYzCl7ItvkrLEnUnT/krMGYeuO6755T37yBof/wcC/LI6CjXEasy6l0v5JpQs8OEgf1
         wrpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795457; x=1798400257;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CvWtG0MPkDdEnFs1gzb6yYrQTe6rf2+M+iPLrP3l6lM=;
        b=fzaANuRK9zIrnRTKlpxC3R7mLogHII6YburGk82qfuu/sq6h9RzvmzZ4VgdN04hO8V
         jCMkN8ZSO3LOmnf14QwrPYSkqmOgTf8133UVb3sseW2QG8a0mZJR66hKdNM7JFdaGEey
         UQfLYTM/Z+bmBWuyTpjnyLCccw3OQSNasE2urf/zYjJSlf9qp+rSA6b2Mpj2WO0qvDXh
         hj3tmwUUA0tE16J38uE57WClKiyOLj4nmhpPCL/UvRFJn676vhe5TrpeYa03/i3DXMhl
         r6oe+sa73nOLliZLC68ryl0UX/KQ9S10Ji1ZYxT+pOrLF+ICOr05PkFfjRK8a4mNocV9
         JA2A==
X-Gm-Message-State: AB4q+uFrH3zxefp5IL9SmTZk4ChVR8BfiQyF9KamqrN/WXQZmtOPbVLL
	y8dV/GQ45v58ADffOs7oHhPqBGnX+6XrFnJHTDxHcXB799Aw0mFZ7Ds=
X-Gm-Gg: AZFdTZc11T9N/3u8nvNQ/9+Nv/89fpeUR9VuKJvctQvOWGyvsx2eKpqOc8yySzfW8nH
	H+0j+OOJIbAARQD5Gv3g8WiOcLaFc04oe5vE2tapNIF45oEXgMq2HbETS/RCuNV0yVUmYovxq6+
	R4kiUrRSTi7QYh46VpXTAFj5Lrd5rDnYsXY0HSG/n88WsWT3fAPuSCcnQqYfE3lc4/z+tl4G9db
	SxKTu+mQtow1IUdSZ+EN6spvoyMs37deTCyShseIdfyw7nxgQGHw7CEgMmcsziKkq4VH9rhjgUC
	q83QHcryS2hyX0oBwn4yVlckUYdck4Ht51NfvGDIMfUdNweKkyGm8nATkXQs9Tgft/CS3wMNp+X
	GlO3jrbmfjkoJaoW1prOZEwSF3w8JVv+gfsfQ2Q6y9qkxodt/srIpvXqv2GsoGAM7XPdHS3Vqr6
	eLwMI/XGDFhei34t4d6WpC26BoF3WF+6d8FtD7bbulG8ZPsDA/pu5kJJpH94Uzilf6RBHhEirr+
	ko5ZMQA+iXD0awtoDTtiq7/zITDc27AA8rqHOF3F3cb+CRu1ri3xIUHShedcTY82U9rJCME5J/t
	r1VAXt6DYWpFa5Q1Ir+7zzOOTfexnl6uai94i2DuGQTuw+kLuydgNRsgABZs4alUrk/eGexR5k+
	YMqigqANkWwffu8a5Uw==
X-Received: by 2002:a05:690e:b85:b0:681:fae8:c93d with SMTP id 956f58d0204a3-681fae8cb0amr25097d50.117.1797795457024;
        Sun, 20 Dec 2026 11:37:37 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:7817:66f8:a09f:a372])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94bdc0bsm1933359d50.13.2026.12.20.11.37.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 11:37:36 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org,
	dave@stgolabs.net
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	gourry@gourry.net,
	rientjes@google.com,
	weixugc@google.com,
	corbet@lwn.net,
	bijan311@gmail.com,
	ajayjoshi@micron.com,
	honggyu.kim@sk.com,
	yunjeong.mun@sk.com,
	akinobu.mita@gmail.com,
	lianux.mm@gmail.com,
	kunwu.chan@gmail.com,
	jic23@kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [RFC PATCH v6 0/9] mm/damon: PMU-agnostic hardware-sampled producer
Date: Sun, 20 Dec 2026 11:37:24 -0800
Message-ID: <20261220193733.65292-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217210002.42911-1-ravis.opensrc@gmail.com>
References: <20261217210002.42911-1-ravis.opensrc@gmail.com>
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

This RFC lets DAMON consume hardware-sampled physical memory
accesses. Samples enter DAMON's report queue. Physical-address
probes and DAMOS schemes can then use them.

This remains a prototype until the ABIs are explicitly
indicated as frozen.

Questions for review:
- Does reports/producers/<P>/ align with milestone 2 for
  hardware perf samplers, overflow PMUs now and Perf-AUX
  later?
- Should reports carry cpu/write fields for probe filtering?
  The earlier design example [1] had per-CPU write-only
  monitoring. producer_id gives coarse source separation, but
  not arbitrary CPU-group or write-only queries. cpu/write
  filtering can return as milestone 2 evolves.
- How much naming should the kernel do for perf events?
  Named values are limited to the hardware, software and
  raw event types, and the software page-fault events
  (page-faults, minor-faults and major-faults).
  This keeps DAMON from becoming another perf event-name
  parser or duplicating aliases already provided by PMU
  sysfs and perf tool. Everything else is numeric. That
  includes hw_cache, the cache-event type, and its cache,
  operation and result selectors, even though those are
  generic perf concepts. It also includes raw and
  extended/device PMU config values, whose encodings are
  device-specific.
  Is this partial kernel mapping the right direction, or
  should damo maintain the name-to-encoding mapping in
  userspace and write numeric values to the kernel?

Changes from v5 [3]:
- Add usage.rst documentation. Use human-readable type/config
  values for the supported generic names, rename
  sample_period to sample_period_events, and drop
  sample_phys_addr.
- Drop write-only report size/cpu/tid/is_write fields.
  Matching uses range, type, producer and time.
- Fix recursive cpus_read_lock nesting, hybrid/subset PMU
  arming, extended-type PMU filter bypass and software-event
  forwarding. Retain the report slot publication fix from
  v5 patch 1/6 as patch 1/9 of this RFC, and add safe queue
  initialization publication and zero-size handling.
- Use one value per stats file and correct locking claims to
  match the code.

Companion patches, posted separately:
- node eligibility core filters v2
  https://lore.kernel.org/damon/20261220193706.65209-1-ravis.opensrc@gmail.com/
- damos_quota_goal tracepoint v3
  https://lore.kernel.org/damon/20261220193709.65224-1-ravis.opensrc@gmail.com/
- report queue helpers/tests v3
  https://lore.kernel.org/damon/20261220193713.65239-1-ravis.opensrc@gmail.com/

The report queue helpers/tests series should be applied
first. This RFC is based on it and extends its explicit-queue
helpers with producer matching, so the two series do not
duplicate the queue factoring.

Reference configuration, software minor-faults, on a fresh
setup. This needs CONFIG_DAMON_PERF_SOURCE and perf
permission for per-CPU kernel sampling. A CPU rejecting
the event with a skip error (-ENOENT, -ENODEV, -EINVAL
or -EOPNOTSUPP) is skipped, so coverage can be partial;
any other error aborts arming. Arming succeeds only if at
least one CPU accepts the event; otherwise it fails with
the rejection error. cpus_armed counts attached armed
events:
  echo 1 > /sys/kernel/mm/damon/admin/reports/producers/nr_producers
  echo hw_sample > /sys/kernel/mm/damon/admin/reports/producers/0/report_type
  echo software > /sys/kernel/mm/damon/admin/reports/producers/0/perf_event/type
  echo minor-faults > /sys/kernel/mm/damon/admin/reports/producers/0/perf_event/config
  echo 1009 > /sys/kernel/mm/damon/admin/reports/producers/0/perf_event/sample_period_events
  echo on > /sys/kernel/mm/damon/admin/reports/producers/0/producer_state

For report_made probes, setting filter_producer_id to
zero matches reports from all producers of the selected
report type. Setting it to a specific producer_id matches
only that producer. Two matching, allow filters in one
probe match reports from either producer; separate probes
match their producers independently.

Verification was done in a QEMU x86_64 guest on the
combined RFC and companion-patch tree. Hot pages moved
directionally with each target change using
node_eligible_mem_bp with the perf-based hotness source.
Isolation and E2E checks passed, with no ring drops. The
test harness is in the damon-perf-sources repo [2].

Automatic-tiering references will follow once the interface
shape is frozen.

Earlier versions: v4 [4], whose cover records the changes
from v3.

[1] https://lore.kernel.org/damon/20261017195747.89961-1-sj@kernel.org/
[2] https://github.com/ravis-opensrc/damon-perf-sources
[3] https://lore.kernel.org/damon/20261217210002.42911-1-ravis.opensrc@gmail.com/
[4] https://lore.kernel.org/linux-mm/20261005-damon-perf-rfc-v3-send-2026-10-03-v4-0-b03452e137f3@gmail.com/

Ravi Jonnalagadda (9):
  mm/damon/core: publish report queue slot before advancing tail
  mm/damon: add hardware-sampled memory access reports
  perf/core: add a kernel counter for physical address sampling
  mm/damon: add perf physical address sample producer
  mm/damon/sysfs: add monotonic producer_id to report producers
  mm/damon/sysfs: add report_made filter_producer_id
  mm/damon/sysfs: expose perf_event config and stats under producers
  mm/damon/sysfs: arm and disarm hw_sample perf producers
  Docs/mm/damon: describe perf sampling in the usage guide

 .../ABI/testing/sysfs-kernel-mm-damon         | 234 ++++++-
 Documentation/admin-guide/mm/damon/usage.rst  | 259 ++++++-
 Documentation/mm/damon/design.rst             |   9 +-
 include/linux/damon.h                         | 122 +++-
 include/linux/perf_event.h                    |   4 +
 kernel/events/core.c                          | 171 ++++-
 mm/damon/Kconfig                              |  21 +
 mm/damon/Makefile                             |   1 +
 mm/damon/core.c                               | 118 ++--
 mm/damon/paddr.c                              |  47 +-
 mm/damon/perf_producer.c                      | 657 ++++++++++++++++++
 mm/damon/perf_producer.h                      |  50 ++
 mm/damon/sysfs.c                              | 568 ++++++++++++++-
 mm/damon/tests/.kunitconfig                   |   5 +
 mm/damon/tests/core-kunit.h                   |  63 +-
 mm/damon/tests/paddr-kunit.h                  |  27 +
 mm/damon/tests/perf-producer-kunit.h          | 149 ++++
 mm/damon/tests/sysfs-kunit.h                  | 281 ++++++++
 mm/damon/vaddr.c                              |   8 +-
 19 files changed, 2675 insertions(+), 119 deletions(-)
 create mode 100644 mm/damon/perf_producer.c
 create mode 100644 mm/damon/perf_producer.h
 create mode 100644 mm/damon/tests/perf-producer-kunit.h

