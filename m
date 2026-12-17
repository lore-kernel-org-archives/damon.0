Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541207;
	b=z7bxVDHwB/++FlkH2cyKf1PWPxP5/EYZURRQHKexOrZSgyjssIcBiXhZVyFFyuWqvKQv
	 YJNR+4+5981FjFoOd2SQvOTFOUHi29mB6ympd6UEiPxN2FJHwUPdkuE6og+0DNBlyC+Gz
	 yQn2/aoFAY6lsnSXhqSHTc5ub8a8Z1o+jHevL9HJGPLoA0sKlBvX7R5IQRrXZDDVD51Pw
	 VCWd/igSJEZzmgWiRyS3LWsUI+8r5duih6kB+TadwsBk0OmPYvvBUq1nPATUA+0415OgR
	 a5CEekMjQC1LCldQ/syQlv5WB6Bq6CHYgU1gXRE2FA17VOLuZLOg96hHRqw4a4O9ecg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=3nJv/yxpBHkakdRgN+DPS3TFRFwIGQY3NfMylFaFdhY=;
	b=wEHF2fxdarqtAUT+UIej3MQpIvOFa31Cnt03wlgMhDADNcIWbUsPX2U18AjNKk0lg/ow
	 bNiybzbDN/+KL3W4Pp2jq10gJv/dKZ1/lrtecJb0DcWcFiNeTG1AZvZ2Wl49tjacL6VLy
	 YWj/CNV0jnwPWXnZZ/7vfPt3qu1DzHqWlsGko/RWZeexgNSNJ717HMJiX7WJSXv65R/qm
	 qswsPAO/VgWSV3BjZGdMvMObn9J3bIAh6QR/8FebMMd9u1LhBr++JRIRQHsIO3fSnpG61
	 sQGsF9ohvNaSXe0LAyylFqRwsTFGDL78K02NL5+FgA20vuiVikLtpcHGv+4/q1phOfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PHRtzQTQ;
	arc=none smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A887C606A329
	for <damon@lists.linux.dev>; Thu, 17 Dec 2026 21:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A887C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PHRtzQTQ
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b7d1c50fddso2590047b3.0
        for <damon@lists.linux.dev>; Thu, 17 Dec 2026 13:00:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541206; x=1798146006; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3nJv/yxpBHkakdRgN+DPS3TFRFwIGQY3NfMylFaFdhY=;
        b=PHRtzQTQRgcDB91h5t4c7udwz61kYnE98Wjh3FW9Z8L8BpR2i8vu+WqTgKOrOOA3LE
         5Vb+DvXeya8hylpPASA8mQKyNdzY3ikzNUiXojRKnSELpQ8EwmX14htOmUIp3g6IyRSu
         UryYWLGRDgTBtWHzpNtBz5xRopcmMXMu4F6iUhV2wfB+JO5+wcY7jL9pfajNek/SsPf9
         2PBO0XwSFvanBLBdysb3OQcBAJUeH9TJxSTvTSaKnDdeVClRZUT8YdrxqitzpHRTkHvs
         Ylqt6AwHWoPibydPkDPJdMkPqwzkw9awNddgypmJDgg7cXRFmRw1lrJUb2ZUcMVecHmn
         Nlnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541206; x=1798146006;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3nJv/yxpBHkakdRgN+DPS3TFRFwIGQY3NfMylFaFdhY=;
        b=TmiCi/ECQVZk6S0CpFkbxGCo61D9PfmDl+j7DLa2jgzCE5Ix9fFagSUk0NhC6MDoFo
         kdPWcw2dX4Ve/gzsTfZpCNyIjCoJDbXuJ6w8EUfnxFlByk3tnJu8uz9cmgL0zo4wHYSm
         A6W2l5069Rl4dx3El8qzYsrKSLQE7rIPO+FxuKP3uf+p2mbYuo3NR13/aKxMxV/mXbJh
         cXZ7bRcuDJbhD7kTGlVy8A4V+5IFN6pNO3e20/0/FyURnHuLmHArdILogHD2UZ4yBppQ
         V4PuLj03UKyTTWfebO+QffPWW6VfJQoW1kTjuOEalUtEoeoaDTZKsKkoY0KWAb81dIf6
         rHpw==
X-Gm-Message-State: AB4q+uGIawTetaWp38BB32DDC18ElOdVKuF2ubhV14I49aseg799N+w6
	qpPjXL2pizSrhEgOSLlHRPaIVysZ3CFCJRAQ9Tszba/vID1TZBYHFUQ=
X-Gm-Gg: AZFdTZfKq9gEx7Vq5TabTcWKkusijOpR4Q4CkFD+ZO3yrE4JI8dhc6D3rsqRNiG7lvX
	XdMjwafDuJdfBB6ImAzID7OCxSLfb+HqNOPz0CPamnNmcjbaj8zELdu7Ip/uO+05FuFpFEmJ3G4
	xlPxHQQlV81c5iNCrJLnQPxgXDOcf04jXca9r4eAuVRJ6eSf2bFKndSQkfEa/MiStrWqDLFTIyT
	YJiCILV0d+YaNxzujnXybu/7IoIhwkxloPYiDdNS3KTI/HOBIgK9nMo5qMd3Dip54tzVGEqsA32
	OaJlUM9jTj5z3m/yrj9xrF0jkZG5N61NqZgaXyhon19uVB/bDXUFekgLLcAFrauk/WQwbUDOy7v
	ZbaMeltvDFYOnNioFhYJc/mbRuo06CFacgqughQpYN4EKO8JAzEkCwim2vQh7aLTouhwpHrJ1nL
	kmQI8ubH1g4ID5hWjzI15EOWoMVkQhxcOCKYzJAC7JT1oQgMmKZ9AHIU6fLeoqO5o/T23CIIQIc
	ho1ChSDGrFzD+GoFMxW1G0YLU+K1/Q6vUPX+DWGnEgbz5iQklpPeYXz+dpHFNiOj162vO8ooBr7
	V8YlVpPl6v0UtVBkb0xb07OadJedvghOk3p5DOWJslnOa2gJMNoxI8L8duMSP6lfe+3Zlc8F3cX
	JIMx1vUuhf8DpkHVy9g==
X-Received: by 2002:a05:690c:a844:10b0:8b7:84cb:c0d7 with SMTP id 00721157ae682-8b7d8a1e56bmr10434467b3.48.1797541205610;
        Thu, 17 Dec 2026 13:00:05 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:24ea:629f:b005:f95b])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8430aaasm44253857b3.9.2026.12.17.13.00.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 13:00:04 -0800 (PST)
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
Subject: [RFC PATCH v5 0/6] mm/damon: PMU-agnostic hardware-sampled producer
Date: Thu, 17 Dec 2026 12:59:56 -0800
Message-ID: <20261217210002.42911-1-ravis.opensrc@gmail.com>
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

This RFC lets DAMON consume hardware-sampled physical memory accesses
via DAMON's report queue and probe interface to drive physical-address
DAMOS schemes.  Following v4 [1] and SeongJae Park's suggestion to
prototype alongside milestone 2 [6], it rebases onto the global report
queue and reports/producers/ [3] on sj/damon/next.  Patches 3, 5, and 6
build on Akinobu Mita's perf probe proposal [2].  Patch 1 fixes a
lock-free publication race in damon_submit_report() and
damon_report_exist() so timestamps follow publication order, readers
start on completed slots, and slot fields are snapshotted inside the
seqcount retry loop.

Questions for reviewers: what blocks this from moving from RFC to
PATCH and merging to mm-new?
- Does reports/producers/<N>/ align with the direction for hardware
  perf samplers in DAMON (overflow producers now, Perf-AUX later)?
- Is any ABI naming or shape change needed before this freezes?

Changes from v4:
- Dropped the per-context ring and VA/write knobs.
- Moved sysfs under reports/producers/<N>/perf_event/.
- Added producer_id filtering, PEBS wakeup_events >= 1 guard,
  NO_INTERRUPT rejection, and KUnit tests.

Overview:
- 1/6: Fix lock-free report queue tail publication and seqcount reads.
- 2/6: HW_SAMPLE report type, producer_id/metadata, paddr overlap match,
  and paddr KUnit tests.
- 3/6: Lock-free per-CPU SPSC perf producer (all possible CPUs in
  single_instance mode), perf_prepare_sample(), PEBS/NO_INTERRUPT guard.
- 4-6/6: producer_id/filter_producer_id, perf_event/ attrs/stats, and
  hw_sample on/off arming with -EBUSY guards.
Companion work: two standalone patches and a report-queue series on
mm-new, and damo [5]:
- node_eligible_mem_bp probe filter [4]:
  https://lore.kernel.org/damon/20261217205833.42732-1-ravis.opensrc@gmail.com/
- damos_quota_goal tracepoint v2:
  https://lore.kernel.org/damon/20261217205838.42752-1-ravis.opensrc@gmail.com/
- report-queue hardening:
  https://lore.kernel.org/damon/20261217205845.42772-1-ravis.opensrc@gmail.com/
Test harness: https://github.com/ravis-opensrc/damon-perf-sources

Reference sysfs configuration (working mode):

  D=/sys/kernel/mm/damon/admin/reports/producers/0
  echo hw_sample > $D/report_type
  echo 1 > $D/perf_event/type
  echo 5 > $D/perf_event/config
  echo 1009 > $D/perf_event/sample_period
  echo 1 > $D/perf_event/sample_phys_addr
  echo on > $D/producer_state

QEMU 2-NUMA run, reference implementation/test harness [7]:

  Sample source              DAMON consumes        Action
  -------------------------  --------------------  ----------------------
  PERF_COUNT_SW_PAGE_        hw_sample reports,    Hot pages migrate to
  FAULTS_MIN (perf PA)       probe_hits_wsum       near node per
                             filter                node_eligible_mem_bp
                                                   target; cold retained
  Wrong filter_producer_id   Reports ignored       Zero migration

Bare-metal hardware PMU runs and live CPU hotplug remain pending.

Once the shape is frozen, we will share references for automatic
tiering built on this producer.

References:
[1] https://lore.kernel.org/linux-mm/20261005-damon-perf-rfc-v3-send-2026-10-03-v4-0-b03452e137f3@gmail.com/
[2] https://lore.kernel.org/damon/20260423004211.7037-1-akinobu.mita@gmail.com/
[3] https://lore.kernel.org/damon/20260525225208.1179-1-sj@kernel.org/
    https://lore.kernel.org/damon/20261115202849.99134-1-sj@kernel.org/
[4] https://lore.kernel.org/damon/20261204234637.93274-4-sj@kernel.org/
[5] https://github.com/damonitor/damo
[6] https://lore.kernel.org/linux-mm/20261209062805.92250-1-sj@kernel.org/
[7] https://github.com/ravis-opensrc/damon-perf-sources

Ravi Jonnalagadda (6):
  mm/damon/core: publish report queue slot before advancing tail
  mm/damon: add hardware-sampled memory access reports
  mm/damon: add perf physical address sample producer
  mm/damon/sysfs: add producer_id and report_made filter_producer_id
  mm/damon/sysfs: expose perf_event config and stats under producers
  mm/damon/sysfs: arm and disarm hw_sample perf producers

 .../ABI/testing/sysfs-kernel-mm-damon         |  55 ++-
 Documentation/mm/damon/design.rst             |   5 +
 include/linux/damon.h                         | 111 ++++-
 mm/damon/Kconfig                              |   9 +
 mm/damon/Makefile                             |   1 +
 mm/damon/core.c                               |  85 +++-
 mm/damon/paddr.c                              |  44 +-
 mm/damon/perf_source.c                        | 408 ++++++++++++++++++
 mm/damon/perf_source.h                        |  50 +++
 mm/damon/sysfs.c                              | 388 ++++++++++++++++-
 mm/damon/tests/paddr-kunit.h                  | 105 +++++
 11 files changed, 1214 insertions(+), 47 deletions(-)
 create mode 100644 mm/damon/perf_source.c
 create mode 100644 mm/damon/perf_source.h

base-commit: 2c6079d3219621d442fabdb7957d2d19d7c70846
-- 
2.56.1
