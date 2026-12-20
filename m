Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795475;
	b=AmAqJPDHVA7fB5GjaVxrbOo0PHg95/AswLyJSpfJIOdNlVdiPgXx8N6Z87zyqbIug6+m
	 tBA6xieS7BBOzwWfLXKUPB+Sq5znzyp2pvI5E8EGOyB3fdvi/rDshfFEM641KPgCafqq3
	 W0C4W+f4bsU61iVHWl6st771KqnRO0a2m0YtCCbjU1nKIW605+hTC1SswIHewef9QfkXu
	 kxQ2WKDkDhNmjN1gMqGvU13LcrQdyqAANAhAt9zUoiLcVoh5uWGJNp2XxruXqFZyPCzQ1
	 5UkelJhjH2l3dc7i4OnzBztJhWKhb2Pce6fGTFhjiJf5KZqNzshe1upfdHKughMs7vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795475;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dBLL/Ik2fhvaoLrLtr6v8uRT+oabt9twaaHf68gT2c4=;
	b=Qkfhd4mncz3Ms5Oqg4/4Alld9xsy63pwLaagpCmSc1eIvEejtmbhHbQU+2n5nunCq1HK
	 rcHIQD9O5nRJyKA7LYpDpSaxPwSuGPSnBlEuFm/brXW76A+dog4YglKs2bvC3/ozGR/yz
	 wYvgqoP6U4XFfaxpynIKyu8gKjlB6Cw0AMv+WbPfBG/KP61af953DxEa/OC2QkPvNb90x
	 WWYaBxDOC12bfixj5eH3fXEYYQFpg+SaHInOImsFYzu8k6J/95jVSSs5Idmwf2VDvy4i0
	 /iPIK9y3Ws8To2y7vDZtTuoeKhEUNt2WF43/trD/rll+niv4i9HBXBbykUWx706Zgqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VF0bxvVx;
	arc=none smtp.remote-ip=74.125.224.138
Received: from mail-yx2-f10.google.com (mail-yx2-f10.google.com [74.125.224.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3E59606A31A
	for <damon@lists.linux.dev>; Sun, 20 Dec 2026 19:37:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3E59606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VF0bxvVx
Received: by mail-yx2-f10.google.com with SMTP id 956f58d0204a3-680a94ee145so109035d50.1
        for <damon@lists.linux.dev>; Sun, 20 Dec 2026 11:37:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795474; x=1798400274; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dBLL/Ik2fhvaoLrLtr6v8uRT+oabt9twaaHf68gT2c4=;
        b=VF0bxvVxoC2RgU2qDP4iGQJ72UXq2BfLrmXETbxbiWOFKTjIbgbJv1b5nM4+rtHzoe
         mOmQnVM2jVPRZ9tFwyYgo+0vDyuo5ZbtZQgtYXem+EwhZOv5FCeTjw/2P2erSAKOYOBv
         c9alAYt7Bgcw2EfRMpkSBrhNypSVn5qRownNnr/VvY5NwQdEQANeXyrmui4n3rEc4jvt
         MyLkophZOyy+NQHLRRme+dIuHXObQImhrkWYWO3N12Jv4MvrNVkMZbv+yiVtxhCnOiOG
         nixKf/KBmdDowVpBBM3fJWmXLCNRSA78RutbPf+3v2IpT4dphJ8DTsKau+vktccB8Tv9
         5qJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795474; x=1798400274;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dBLL/Ik2fhvaoLrLtr6v8uRT+oabt9twaaHf68gT2c4=;
        b=Of2bK7D4q5OVzpn5Cog09w6tsJZ689Y9JPx2EwlhEXUxKa9BgFkTpdNmMqR3p4elr3
         MW/XbbkOSVhpIw6PNPcE/zaHD/8aoe5qWKAM887+RTrz1F13gNFu589nnRZwqRY7LjZN
         9ArmehdRdXrPSwbe2V/8/rHqAYuno8Lf4b29uN3555udxzzCXfGz7tS2xlGJ8yWHSk2c
         1DkQPiyPwkS58lkhxzP9lK0jtHh6ZLklCX8E07hkcMRxXfQW5Pt76swANR+ng1JSWaYs
         Z+u48ZmAnZoOxUX5aNXnDXnJWGTidQCAKuLfTZJp6oFtKpyJvgbxeYy2f5ZbvvM6F7Kn
         AdAg==
X-Gm-Message-State: AB4q+uGOOR3oqZjmpZmAFUVZ9QHEoSEScKdWLq4yb4KSsu8Kv6Uf71WB
	/lqbmynmtNByOwNsWx6p7imgWzwaqBujaxFnX/N4OJNEnfKzMfH2bI8=
X-Gm-Gg: AZFdTZdxQSMX91dieuDlna8EjTjE0ibmlFpByugk2i1p0rR248oji8Xs8y3y7JV3ImE
	r77BdINZNDRiudn7Ps1kCko6pPcrFW++i3iQVn+zqeRt3FVR932xnWgzTMVXz/MRDecvD4EYe8O
	rxAXp/z0t/dw146v+q8P50Qm/hxIPVSZu3M18W/VgVSDspMCdAu6MiY5cLOF6hgNnGr+3GRtpYT
	HWuM8TE/QuJq3I7Eyak6uN0Sj2iGvE7b05FI0pq20DTtaM+aGJHOxoBw/N3VoeMYhzfQYB3zXID
	GRaU6pqrwCEIAKItgdIgwTQFQsdR5W4TdTrwCXWL25ujcaYmycbVid+u0GbBYhZ5KKynHOslHes
	s8Zkzdp8ERAGTF32kpHKGTQAiZ4iEckD0zl9EPZWlBwZGpmt/H6h9R7mNibY+biuyFAIHcaKUIr
	VXElM6wZxNzDTOl+ToNLEpMSQ+WSjwKmhdBtZZiK28BK6A6kDfSDa5WwwJ78aFiHucdfGkmv0Mg
	3mh2VWCVnBmlkKRevUsO8Ec/kYUIZ7FksTdNur1lLsL8AOdI/PnSZtO9jTACDzyMbWxGbt9dgih
	uO+YHJeo1Zq/YOqHcs2X+JhgRUfyXQ1Dx8s9Z99zk40yJfAstvr8gL6JJsr2bmIlrCHc5Ycvybq
	emW7P76dG182enu62
X-Received: by 2002:a05:690e:14c9:b0:681:e141:b0ec with SMTP id 956f58d0204a3-681e141bad9mr1000666d50.117.1797795473316;
        Sun, 20 Dec 2026 11:37:53 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:7817:66f8:a09f:a372])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94bdc0bsm1933359d50.13.2026.12.20.11.37.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 11:37:52 -0800 (PST)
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
Subject: [RFC PATCH v6 6/9] mm/damon/sysfs: add report_made filter_producer_id
Date: Sun, 20 Dec 2026 11:37:30 -0800
Message-ID: <20261220193733.65292-7-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220193733.65292-1-ravis.opensrc@gmail.com>
References: <20261217210002.42911-1-ravis.opensrc@gmail.com>
 <20261220193733.65292-1-ravis.opensrc@gmail.com>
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

Probes filtering only on report_type cannot tell
which producer emitted a report in the shared queue.

Add filter_producer_id to report_made probes:
- setting it to zero matches reports from all
  producers of the selected report type
- setting it to a specific producer_id matches
  only that producer
- two matching, allow filters in one probe match
  reports from either producer; separate probes
  match their producers independently

Committing or turning on with a report_made
filter with no filter_report_type set fails with
-EINVAL instead of silently never matching.

Guard filter_report_type and filter_producer_id
access with mutex_trylock; contended access returns
-EBUSY.  Parse filter_producer_id writes before
taking the lock.

Document filter_producer_id and -EBUSY behaviour.

Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 .../ABI/testing/sysfs-kernel-mm-damon         | 28 ++++++++-
 mm/damon/sysfs.c                              | 59 ++++++++++++++++++-
 2 files changed, 83 insertions(+), 4 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-kernel-mm-damon b/Documentation/ABI/testing/sysfs-kernel-mm-damon
index 70c9e0a3b3c2..95283009813a 100644
--- a/Documentation/ABI/testing/sysfs-kernel-mm-damon
+++ b/Documentation/ABI/testing/sysfs-kernel-mm-damon
@@ -238,7 +238,33 @@ Date:		Nov 2026
 Contact:	SJ Park <sj@kernel.org>
 Description:	If 'report_made' is written to the 'type' file, writing to and
 		reading from this file sets and gets the 'report_type' of the
-		reports that this filter is working for.
+		reports that this filter is working for.  Reads and writes
+		can return -EBUSY on damon_sysfs_lock contention; they do
+		not wait for the lock.  There is no default:
+		reading before writing, or committing a
+		'report_made' filter without setting this file,
+		fails with -EINVAL.  Staged filter values take
+		effect when the context is committed by turning
+		the kdamond on or writing commit to state.
+
+What:		/sys/kernel/mm/damon/admin/kdamonds/<K>/contexts/<C>/monitoring_attrs/probes/<P>/filters/<F>/filter_producer_id
+Date:		Dec 2026
+Contact:	SJ Park <sj@kernel.org>
+Description:	If 'report_made' is written to the 'type' file, writing a
+		non-zero integer selects only reports tagged with that
+		monotonic producer_id.  0 matches any producer of the
+		selected report type and is the default.  Staged
+		values take effect at context commit.
+		Reads and writes can return -EBUSY on
+		damon_sysfs_lock contention; they do not wait
+		for the lock.  The staged filter_report_type /
+		filter_producer_id pair is not evaluated until
+		commit, so an actor that writes both files and
+		then commits applies the pair together.  A
+		commit or turn-on by another actor between the
+		two writes applies the intermediate pair, so
+		coordinate multi-file updates with anyone who
+		can commit the context.
 
 What:		/sys/kernel/mm/damon/admin/kdamonds/<K>/contexts/<C>/targets/nr_targets
 Date:		Mar 2022
diff --git a/mm/damon/sysfs.c b/mm/damon/sysfs.c
index 4715fc75a46f..fba7c1fbfc2b 100644
--- a/mm/damon/sysfs.c
+++ b/mm/damon/sysfs.c
@@ -978,6 +978,7 @@ struct damon_sysfs_filter {
 	unsigned long range_min;
 	unsigned long range_max;
 	enum damon_report_type report_type;
+	u64 report_producer_id;
 };
 
 static struct damon_sysfs_filter *damon_sysfs_filter_alloc(void)
@@ -1198,16 +1199,22 @@ static ssize_t filter_report_type_show(struct kobject *kobj,
 {
 	struct damon_sysfs_filter *filter = container_of(kobj,
 			struct damon_sysfs_filter, kobj);
+	ssize_t len = -EINVAL;
 	int i;
 
+	if (!mutex_trylock(&damon_sysfs_lock))
+		return -EBUSY;
 	for (i = 0; i < ARRAY_SIZE(damon_sysfs_report_type_names); i++) {
 		const struct damon_sysfs_report_type_name *type_name;
 
 		type_name = &damon_sysfs_report_type_names[i];
-		if (type_name->type == filter->report_type)
-			return sysfs_emit(buf, "%s\n", type_name->name);
+		if (type_name->type == filter->report_type) {
+			len = sysfs_emit(buf, "%s\n", type_name->name);
+			break;
+		}
 	}
-	return -EINVAL;
+	mutex_unlock(&damon_sysfs_lock);
+	return len;
 }
 
 static ssize_t filter_report_type_store(struct kobject *kobj,
@@ -1218,6 +1225,8 @@ static ssize_t filter_report_type_store(struct kobject *kobj,
 	ssize_t ret = -EINVAL;
 	int i;
 
+	if (!mutex_trylock(&damon_sysfs_lock))
+		return -EBUSY;
 	for (i = 0; i < ARRAY_SIZE(damon_sysfs_report_type_names); i++) {
 		const struct damon_sysfs_report_type_name *type_name;
 
@@ -1228,9 +1237,43 @@ static ssize_t filter_report_type_store(struct kobject *kobj,
 			break;
 		}
 	}
+	mutex_unlock(&damon_sysfs_lock);
 	return ret;
 }
 
+static ssize_t filter_producer_id_show(struct kobject *kobj,
+				struct kobj_attribute *attr, char *buf)
+{
+	struct damon_sysfs_filter *filter = container_of(kobj,
+			struct damon_sysfs_filter, kobj);
+	ssize_t len;
+
+	if (!mutex_trylock(&damon_sysfs_lock))
+		return -EBUSY;
+	len = sysfs_emit(buf, "%llu\n",
+			(unsigned long long)filter->report_producer_id);
+	mutex_unlock(&damon_sysfs_lock);
+	return len;
+}
+
+static ssize_t filter_producer_id_store(struct kobject *kobj,
+					struct kobj_attribute *attr,
+					const char *buf, size_t count)
+{
+	struct damon_sysfs_filter *filter = container_of(kobj,
+			struct damon_sysfs_filter, kobj);
+	u64 val;
+	int err = kstrtou64(buf, 0, &val);
+
+	if (err)
+		return err;
+	if (!mutex_trylock(&damon_sysfs_lock))
+		return -EBUSY;
+	filter->report_producer_id = val;
+	mutex_unlock(&damon_sysfs_lock);
+	return count;
+}
+
 static void damon_sysfs_filter_release(struct kobject *kobj)
 {
 	struct damon_sysfs_filter *filter = container_of(kobj,
@@ -1261,6 +1304,9 @@ static struct kobj_attribute damon_sysfs_filter_max_attr =
 static struct kobj_attribute damon_sysfs_filter_filter_report_type_attr =
 		__ATTR_RW_MODE(filter_report_type, 0600);
 
+static struct kobj_attribute damon_sysfs_filter_filter_producer_id_attr =
+		__ATTR_RW_MODE(filter_producer_id, 0600);
+
 static struct attribute *damon_sysfs_filter_attrs[] = {
 	&damon_sysfs_filter_type_attr.attr,
 	&damon_sysfs_filter_matching_attr.attr,
@@ -1269,6 +1315,7 @@ static struct attribute *damon_sysfs_filter_attrs[] = {
 	&damon_sysfs_filter_min_attr.attr,
 	&damon_sysfs_filter_max_attr.attr,
 	&damon_sysfs_filter_filter_report_type_attr.attr,
+	&damon_sysfs_filter_filter_producer_id_attr.attr,
 	NULL,
 };
 ATTRIBUTE_GROUPS(damon_sysfs_filter);
@@ -2405,7 +2452,13 @@ static int damon_sysfs_set_filters(struct damon_probe *probe,
 			filter->range_min = sys_filter->range_min;
 			filter->range_max = sys_filter->range_max;
 		} else if (filter->type == DAMON_FILTER_TYPE_REPORT_MADE) {
+			if (sys_filter->report_type == DAMON_REPORT_TYPE_NONE) {
+				damon_destroy_filter(filter);
+				return -EINVAL;
+			}
 			filter->report_type = sys_filter->report_type;
+			filter->report_producer_id =
+				sys_filter->report_producer_id;
 		}
 		damon_add_filter(probe, filter);
 	}
