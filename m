Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541221;
	b=N6ntCdLQnR5YtsIPSfcjobl4dwpgP/7VrnRZOt3Tf7xDmJJryFeWODSzZ/2cVJj93LKA
	 xL6HvaBXBzT22MNh5EYRjuCYD0EqMJoND0TtSPQZjyN5PTZaMw0QzatsrO30hJcvMrtz/
	 SHvcnukaSaa1bcTIpD0ZCdbjuWK0mPj6i+qH2ZSau0bdUdVAWZoAU1sZHv8dTdhlrGuJA
	 ihw0lfs5avC77sliru1uR1PqWaUW1lY8pAFltCpvztzcFcbc92uICNq5ze6aNjs6Wlfjk
	 vtTvsFt5s3712TsyI0S8eaQS860BIkqnxeJBb0vhYVvwmHIZhVTZUl6GkvhITV7Z/RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Koyn94CwUd+C8HAdzAt3wuzmArLXH74El5+si+PdapE=;
	b=AzD5tXeftnuHvwJvW1S3J+JwrM0EXQWDBW7yt5Wp+PE9k4UWGMpqfHEK5tzrJG8tDRxa
	 UDB/yoEfv4RIKmjpi16Bp0QwsQB/LUknRGLvnavgmTlYqeaP85D45xR0AmDnKg/zx1U8T
	 3EnIFLYc1cEjjxc48Fqu549eTNpF4cqYmClFh6sxDTavXgQipzOgoML4XhjawOhLXqANS
	 2ouDXJHOReuzwXAFC31GIm1WzpyKGaf0OxsR9OPElZt5TKY56+ZbvxpHPtURwEw1h0Qk1
	 wevwh/WtxuFHA7mG8ypF7+jBeCd/MeU+IiBEXp/vo0EiDsT5I1CuQMY8YPrY5seRbww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I8t+8bnp;
	arc=none smtp.remote-ip=74.125.224.137
Received: from mail-yx2-f9.google.com (mail-yx2-f9.google.com [74.125.224.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EEEB606A33A
	for <damon@lists.linux.dev>; Thu, 17 Dec 2026 21:00:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EEEB606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I8t+8bnp
Received: by mail-yx2-f9.google.com with SMTP id 00721157ae682-8b4d009162bso2909517b3.1
        for <damon@lists.linux.dev>; Thu, 17 Dec 2026 13:00:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541219; x=1798146019; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Koyn94CwUd+C8HAdzAt3wuzmArLXH74El5+si+PdapE=;
        b=I8t+8bnpBzD3IxQWa8/a4wwksyOaZhS1Udw6x9Yxu6hU6fDCcqDVCHxCoTRdHY9AVh
         0sZKbFV8BQ1x/3xLOnKwCyvHtflWu78a4876R9tzBZw5lxTKYQJwVDfvlxXC2sjW/piy
         PEiPlqGP1Z2rtbpl2zFuoR+6T3vTzjl1Ma9MVdFNoyYRLy2yWCngTcdiO3/N7Se6w2eY
         NweyPrOyeEc6woUU0OEca8fvsX7XcLqPTZIvz4U3Vvqs70iQc4AGwXryWZvd3WjxtE/V
         MFzzvCYYnil2HELmQ1DfkBwsP97kzUxdqLbsjMCZ9g0CjCdjlNO7IB8Td3Esex6tdmMR
         pCsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541219; x=1798146019;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Koyn94CwUd+C8HAdzAt3wuzmArLXH74El5+si+PdapE=;
        b=sepk+q67njUK0gf7FZkW0MtPZnLxOLM1XUP4pfEqqoz4YTtT15KiR7SaEUtWV2SoVP
         5Iw36zKkG33TE+U0S3OALBxi/PEoHCa6Ki65WTsUkrw0qGxQ+K1G78Mk8MXIJoF9z2XC
         7ETZC1niel+QK3RJzLtad2ZAv3/amxpkALMTOulzWpaYJE8caO4DdSuob7+p6Kczg/9x
         sFHWEjvmaEs25wdK0swym0Mq63Jr+a5tfIHuXjR+S6vT3o5h3125g1AaDLZAoKVE9R26
         vaHR/jF4CzLBWP/EynTAAXcF0Q1nAteTrprZDfFSec7It8+CBHcyLnVmlKl9kHcomyaG
         kKXQ==
X-Gm-Message-State: AB4q+uEH0F49zC0u4VUV3exDYnT/bCrtaK5YaOrEDZH8BbDgiwEqtdmg
	NnA0bdJMuzh36I8Pq3OYIfQQSzB5rfiyw8jG+iNc46eWYocdXBhdoGE=
X-Gm-Gg: AZFdTZdjQXVd3jnI+N0vhKzkt2q64vYn+AsTFjsXkD2Ii0srdFgj2LHmCKwfG9CauQV
	0QNJnxcFIBIKcqnlFQjs4D0LxR6DCB9Sjf52o9jck51Llr1wz4898GCREfmlXXzaL47P7FghEzK
	z1FPnjhj4pkvSMQCIZHzzSUfEPmWjXldg6bxQnXxIgi1Fp2/B5e89JzZX66yT/vv+995naoP+0H
	jUqcGgiOSzvW5SzuLJG0iBMkt1CtysF/EXqIGNJKBLTzzvTpxsmJPC/ynkKQ7uUs0/ptt8TOr5G
	DDalyqdHJd1BmPpH6oDw8/D3WNpIEcX1xycumSn4k7y4V+124AidZ5sEWNfqsKyw2pvBu8Gc9Jb
	7eznpjfw/+TUtZyTjc4faX+9v0dasXylxS742SmYP8SFyUGFyMO8rcJDXHWScGaoNY89Iq1Ghv+
	2jmobv7KfNFY6XGgWmNi8vLBEOk+kTs7HHFTE7lk54xQKgHYDgpJSmreg4hqySq2Xt14eOTksy9
	vI3OorMsqcccQK20YOSTOdjToLvK9TYGm1bplGb+VukHKTegE6p5+6aOS6pUGfOQWu/HpJQN6Xy
	m5hjHlZChtvltVmlRSQaj9I9NMhDpB2u0ji/+qTa1++bgtHiuR5KmyoowFjU5nhnH0wJoBZzYhm
	ZQj7O7kBWS+qCzsiAjg==
X-Received: by 2002:a05:690c:a855:10b0:8b4:ccfc:e38b with SMTP id 00721157ae682-8b7d89b26famr9725087b3.24.1797541219385;
        Thu, 17 Dec 2026 13:00:19 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:24ea:629f:b005:f95b])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8430aaasm44253857b3.9.2026.12.17.13.00.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 13:00:18 -0800 (PST)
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
Subject: [RFC PATCH v5 6/6] mm/damon/sysfs: arm and disarm hw_sample perf producers
Date: Thu, 17 Dec 2026 13:00:02 -0800
Message-ID: <20261217210002.42911-7-ravis.opensrc@gmail.com>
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

With perf_event configuration staged under reports/producers/<P>/,
sysfs needs to select hw_sample on report_type and arm or disarm the
perf producer safely without racing against config edits or directory
resizes.

Allow hw_sample in report_type_store() (serialized under
damon_sysfs_lock and rejecting changes with -EBUSY while enabled), wire
producer_state_store() on/off to damon_perf_producer_arm() and
damon_perf_producer_disarm(), disarm on producer release, and reject
nr_producers resizes with -EBUSY while any hw_sample producer is armed.
Update ABI documentation in sysfs-kernel-mm-damon.

Co-developed-by: Akinobu Mita <akinobu.mita@gmail.com>
Signed-off-by: Akinobu Mita <akinobu.mita@gmail.com>
Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 .../ABI/testing/sysfs-kernel-mm-damon         | 14 +++-
 mm/damon/sysfs.c                              | 76 +++++++++++++++----
 2 files changed, 70 insertions(+), 20 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-kernel-mm-damon b/Documentation/ABI/testing/sysfs-kernel-mm-damon
index 41a335537852..70b63acbbfec 100644
--- a/Documentation/ABI/testing/sysfs-kernel-mm-damon
+++ b/Documentation/ABI/testing/sysfs-kernel-mm-damon
@@ -725,7 +725,8 @@ Date:		Nov 2026
 Contact:	SJ Park <sj@kernel.org>
 Description:	Writing a number 'N' to this file creates the number of
 		directories for controlling each DAMON report producers
-		named '0' to 'N-1' under the 'producers/' directory.
+		named '0' to 'N-1' under the 'producers/' directory.  Returns
+		-EBUSY while any hardware sample producer is armed.
 
 What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/producer_id
 Date:		Dec 2026
@@ -738,13 +739,18 @@ What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/report_type
 Date:		Nov 2026
 Contact:	SJ Park <sj@kernel.org>
 Description:	Writing to and reading from this file sets and gets the type of
-		the reports the producer will generate and submit.
+		the reports the producer will generate and submit ('user_report'
+		or 'hw_sample').  Returns -EBUSY while the producer is on.
 
 What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/producer_state
 Date:		Nov 2026
 Contact:	SJ Park <sj@kernel.org>
-Description:	A file for requesting actions including enablement and
-		disablement of the producer.  Refer to
+Description:	A file for requesting actions including enablement ('on') and
+		disablement ('off') of the producer, plus 'submit' for
+		'user_report'.  For 'hw_sample', writing 'on' arms the staged
+		perf_event configuration (returning -EOPNOTSUPP when
+		CONFIG_DAMON_PERF_SOURCE is disabled) and 'off' disarms and
+		drains it.  Refer to
 		Documentation/admin-guide/mm/damon/usage.rst for more details.
 
 What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/perf_event/{type,config,config1,config2,sample_period,freq,sample_freq,sample_phys_addr,precise_ip,wakeup_events,exclude_kernel,exclude_hv,single_instance}
diff --git a/mm/damon/sysfs.c b/mm/damon/sysfs.c
index 1c6f5981c086..b1293424a5f6 100644
--- a/mm/damon/sysfs.c
+++ b/mm/damon/sysfs.c
@@ -3452,18 +3452,23 @@ static ssize_t report_type_store(struct kobject *kobj,
 	ssize_t ret = -EINVAL;
 	int i;
 
+	if (!mutex_trylock(&damon_sysfs_lock))
+		return -EBUSY;
+	if (producer->enabled) {
+		mutex_unlock(&damon_sysfs_lock);
+		return -EBUSY;
+	}
 	for (i = 0; i < ARRAY_SIZE(damon_sysfs_report_type_names); i++) {
 		const struct damon_sysfs_report_type_name *type_name;
 
 		type_name = &damon_sysfs_report_type_names[i];
 		if (sysfs_streq(buf, type_name->name)) {
-			if (type_name->type != DAMON_REPORT_TYPE_USER_REPORT)
-				break;
 			producer->report_type = type_name->type;
 			ret = count;
 			break;
 		}
 	}
+	mutex_unlock(&damon_sysfs_lock);
 	return ret;
 }
 
@@ -3482,27 +3487,46 @@ static ssize_t producer_state_store(struct kobject *kobj,
 	struct damon_sysfs_producer *producer = container_of(kobj,
 			struct damon_sysfs_producer, kobj);
 	struct damon_report report = {};
-	int err;
+	int err = 0;
+
+	if (!mutex_trylock(&damon_sysfs_lock))
+		return -EBUSY;
 
 	if (sysfs_streq(buf, "on")) {
-		producer->enabled = true;
+		if (producer->report_type == DAMON_REPORT_TYPE_HW_SAMPLE) {
+			struct damon_perf_producer_cfg *cfg =
+				&producer->perf_event->cfg;
+
+			if (producer->enabled || producer->perf)
+				err = -EBUSY;
+			else
+				err = damon_perf_producer_arm(&producer->perf,
+							      cfg,
+							      producer->producer_id);
+			if (!err)
+				producer->enabled = true;
+		} else {
+			producer->enabled = true;
+		}
 	} else if (sysfs_streq(buf, "off")) {
+		damon_perf_producer_disarm(&producer->perf);
 		producer->enabled = false;
 	} else if (sysfs_streq(buf, "submit")) {
-		if (!producer->enabled)
-			return -EINVAL;
-		if (producer->report_type != DAMON_REPORT_TYPE_USER_REPORT)
-			return -EINVAL;
-		report.type = DAMON_REPORT_TYPE_USER_REPORT;
-		report.producer_id = producer->producer_id;
-		report.addr_range = producer->addr_range;
-		err = damon_submit_report(&report);
-		if (err)
-			return err;
+		if (!producer->enabled ||
+		    producer->report_type != DAMON_REPORT_TYPE_USER_REPORT) {
+			err = -EINVAL;
+		} else {
+			report.type = DAMON_REPORT_TYPE_USER_REPORT;
+			report.producer_id = producer->producer_id;
+			report.addr_range = producer->addr_range;
+			err = damon_submit_report(&report);
+		}
 	} else {
-		return -EINVAL;
+		err = -EINVAL;
 	}
-	return count;
+
+	mutex_unlock(&damon_sysfs_lock);
+	return err ? err : count;
 }
 
 static ssize_t addr_start_show(struct kobject *kobj,
@@ -3547,6 +3571,8 @@ static void damon_sysfs_producer_release(struct kobject *kobj)
 {
 	struct damon_sysfs_producer *producer = container_of(kobj,
 			struct damon_sysfs_producer, kobj);
+
+	damon_perf_producer_disarm(&producer->perf);
 	kfree(producer);
 }
 
@@ -3606,12 +3632,30 @@ static void damon_sysfs_producers_rm_dirs(
 	producers->producers_arr = NULL;
 }
 
+static bool damon_sysfs_producers_busy(struct damon_sysfs_producer **producers,
+				       int nr_producers)
+{
+	int i;
+
+	for (i = 0; i < nr_producers; i++) {
+		if (producers[i]->perf ||
+		    (producers[i]->report_type == DAMON_REPORT_TYPE_HW_SAMPLE &&
+		     producers[i]->enabled))
+			return true;
+	}
+	return false;
+}
+
 static int damon_sysfs_producers_add_dirs(
 		struct damon_sysfs_producers *producers, int nr_producers)
 {
 	struct damon_sysfs_producer **producers_arr, *producer;
 	int err, i;
 
+	if (damon_sysfs_producers_busy(producers->producers_arr,
+				       producers->nr))
+		return -EBUSY;
+
 	damon_sysfs_producers_rm_dirs(producers);
 	if (!nr_producers)
 		return 0;
-- 
2.54.0 (Apple Git-157)

