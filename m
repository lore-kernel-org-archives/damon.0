Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541129;
	b=2TMYpcHmUpU9JAkgZ+UlEeYJnekYO3JAniCvDW5Keb5dDDSl3QRhxq6f6gRxziG5FmOg
	 WokgqOekKwglRDVvHjNZFzaW0lGpGnhiLy2XlFnQhVBzgBCh9sdTfNeVOuDm5lH3lEHvS
	 y0qYw3V+7Wm7+v4FG5l2SHPpXVi9P54p9YjhvmFCjeWQlrQu9gDxDmUKRs1OsGy0K2dUi
	 K78MVMIkG2cdW289zf1vQxgW3Z6drbm7mwSBwTtKzEUjILTs38YPY34qCLFx4UYLibSJo
	 /cQpoaVVx94EXII8QX6xsHnz/XKYYw5SMausHYGFst+f1EegjekhiOAf2frN0TSjSrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6DkfxdlswOWUs16FICJhr5vVCIEwgTc+WHJgR9gGUbo=;
	b=Lhg2SOb4U0eiNKz8Q11qHbiAQtjjKyg/gNB/JzhkLSeWe23w7ZgEkPCMQJ0wvdKs1ux7
	 ujd0aBELWhK8vL/HTwi2A/ibbWCIUemWJa8PFaey3S3aDQjy9Biloi0j5/lQje+vIOG4R
	 PptTWfoB4c19o7FdhA+pzRplSsfYg7aNabpG/E/ew6T1/cDb0b6yutOwUEq7QZQxTdfY8
	 qyBSg+cj84pVmbQe+HCBFII9MPgVtuMR//pdh8xCT/eWaEtIXieIX0qEINftzYGoxpBYT
	 YDn4Ir33gn0Ic+Wp4kdggORTtLDkxfxBcdCsyjGZQIn/9gBdXl52CzD/po5kCcIs2lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qsswbIhJ;
	arc=none smtp.remote-ip=74.125.224.136
Received: from mail-yx2-f8.google.com (mail-yx2-f8.google.com [74.125.224.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AC7E606A329
	for <damon@lists.linux.dev>; Thu, 17 Dec 2026 20:58:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AC7E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qsswbIhJ
Received: by mail-yx2-f8.google.com with SMTP id 956f58d0204a3-67dadb25d08so424857d50.0
        for <damon@lists.linux.dev>; Thu, 17 Dec 2026 12:58:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541128; x=1798145928; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6DkfxdlswOWUs16FICJhr5vVCIEwgTc+WHJgR9gGUbo=;
        b=qsswbIhJUBBW4h7E+5U1owultmwy7FT7CkhMW067j/j4reaCyesAntDqrhytNzXNAk
         fEpYFlSvYkB9M74h1x/tyexbWp37P9/2i8FRDcdEfzaDtW+ReXnzV8n68hJhRhSdsXXV
         hEhCRHd19xMdfrtafMRgLTfnyY60OcjPsiHHq9xaGLOQj1yu8UjpQCOeMaE8K4I6UpZO
         LaHRGJpg37ThiG7eCmf0TVfWV+6OowJ8VzZuprESSfX/wVXIyntC4LXBmLNXeW+IyXD2
         EcCW8kiRuhDLdfwnn74AjPI7KK6GW5NeFSmlGSukWdwuK9enJedfatd5ExvWNYoiXVfa
         9rBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541128; x=1798145928;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6DkfxdlswOWUs16FICJhr5vVCIEwgTc+WHJgR9gGUbo=;
        b=jLwz6YrAXG99dxR8U6KFIKivHUzY/mDs123DUMPiUUSuFhAdYP07YldPF7QYGUDJOY
         fz1XpK+lPmuQ9ptdm+GHtFZX51z2aFIA8IJQ8sWNi2qOM+0j4m162mxKBEzQ2uUdZ2/p
         YfM4mz51G1wOHsFKan6BC843dOwnCTJvnmAFZtUuP53qgNSiBguZ5BBqET4flBfhXv8T
         ww9wSjE1sBJLYRVeSyKpraA6s6TaTzcJh67psfw6kPnWJoDInhDXNOaICyGf02B3zJuV
         7jRtM7Gv/lblLR7uSMPwKHqNUNKVSGAI0nrxzPAB0/LD7mCA1A7DclBuTCcva+BsDzd7
         dnJg==
X-Gm-Message-State: AB4q+uFsJeccB03M8a17m5rBDhaW2xh1uklWe+l1SJUwILBXwkjVS+87
	9n9u4XLMrzxcHoBA3DD5DSfvq0wkS1Kid3NR33z09GAIptVR4DXiHxI=
X-Gm-Gg: AZFdTZdkhASlC+4ch9tCNnffVwp0S1Oh2FVy1MXfUF/fWGjdZEKRaM02gVOvDvRqWTS
	fCvZucdHorBg6ew6CkdioRfPGP8xH0v3yOdPfBEbBkIsRFHOFX6CiTtGB8Kgp5iXW+RMTojyDGC
	FqRIt+GVYHBEgCx+FBNvxAlgQaRf3aKhUPgDieEP7Fwhw7eAegMqDqpDVGhmpv6aGB8Rql8Z0iE
	GIIyztvJGXtGm7xAdMnN6pPp6cZwhs0e663SVueUscD6qJj4XLM8PXnrBXCVOL7smjoTxh0opBf
	TonApO3f/cfQ65OH3ASaaioJ88m4mTkLFiFhPTuqOEHh0IGJaqgMJ1ZFluvAfHFiJeE3ojvlXXf
	dKeslh75g42XY00oN+ah9VGQ+CebHH8M1scCWXLU2W09qllLUxBA8lTxPMK1syBnyhbjxoJfE74
	1Au84fFfB/gxrlPA/hP/eRmefTgJBgDDdA2gUwjCqD9fdNUzjXizjkTJPYPmAbAiQGGM9flPGi8
	m/jDmpnmgjsSbffjyjwKGRD1I9CGWjBAcTHucTGftT7y9KTO6/rUD75TU33J1fecNycLDo43fYC
	n3Oo6+lJWoDCe1tfS8m8b5aanu/btlqjkw+2cDek9pyDHS69rxCYTqmhQzNGN/m3feLMJknIlhq
	LUdatG2BEnkRparnYlg==
X-Received: by 2002:a05:690e:1c09:b0:680:a2b9:521 with SMTP id 956f58d0204a3-680bd5ba6c9mr1102220d50.60.1797541128345;
        Thu, 17 Dec 2026 12:58:48 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:24ea:629f:b005:f95b])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680a76a7dcesm2435802d50.23.2026.12.17.12.58.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 12:58:47 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [PATCH 1/4] mm/damon: expose busy report submission count
Date: Thu, 17 Dec 2026 12:58:42 -0800
Message-ID: <20261217205845.42772-2-ravis.opensrc@gmail.com>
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

Report producers receive -EBUSY if the global report queue is locked,
but users cannot inspect how often this occurs.  Successful submissions
can also overwrite older reports; that is a different condition.

Count busy submissions and expose the global count through the
owner-read-only (0400) reports/nr_dropped sysfs file, matching adjacent
DAMON admin stat files.  Document the file in the DAMON sysfs ABI and
usage guide and verify its existence and mode in the sysfs selftest.

Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 Documentation/ABI/testing/sysfs-kernel-mm-damon | 10 ++++++++++
 Documentation/admin-guide/mm/damon/usage.rst    | 13 +++++++++++++
 include/linux/damon.h                           |  1 +
 mm/damon/core.c                                 | 16 +++++++++++++++-
 mm/damon/sysfs.c                                | 10 ++++++++++
 tools/testing/selftests/damon/sysfs.sh          |  1 +
 6 files changed, 50 insertions(+), 1 deletion(-)

diff --git a/Documentation/ABI/testing/sysfs-kernel-mm-damon b/Documentation/ABI/testing/sysfs-kernel-mm-damon
index 125b615e32ec..1996310df3a5 100644
--- a/Documentation/ABI/testing/sysfs-kernel-mm-damon
+++ b/Documentation/ABI/testing/sysfs-kernel-mm-damon
@@ -745,3 +745,13 @@ Description:	Writing an integer to and reading from this file sets and gets
 		the end address of the report to manually generate and submit,
 		depending on the type of the report producer.  Note that the
 		end address is exclusive.
+
+What:		/sys/kernel/mm/damon/admin/reports/nr_dropped
+Date:		Dec 2026
+Contact:	SJ Park <sj@kernel.org>
+Description:	Reading returns the number of report submissions rejected with
+		-EBUSY because the global report queue was locked.  The counter
+		is global, starts at zero at boot, and wraps at ULONG_MAX.
+		It excludes reports overwritten by later successful submissions
+		and invalid submissions rejected with -EINVAL.  It is
+		owner-read-only (mode 0400).
diff --git a/Documentation/admin-guide/mm/damon/usage.rst b/Documentation/admin-guide/mm/damon/usage.rst
index 9312db5973ae..ea4aa0c65fed 100644
--- a/Documentation/admin-guide/mm/damon/usage.rst
+++ b/Documentation/admin-guide/mm/damon/usage.rst
@@ -740,6 +740,19 @@ Please note that it's highly recommended to use user space tools like `damo
 <https://github.com/damonitor/damo>`_ rather than manually reading and writing
 the files as above.  Above is only for an example.
 
+.. _damon_usage_sysfs_reports:
+
+reports/
+--------
+
+Under the ``admin/`` directory, ``reports/`` directory exists.  In this
+directory, ``nr_dropped`` file and ``producers/`` directory exist.
+
+Reading ``nr_dropped`` returns the number of report submissions rejected with
+``-EBUSY`` because the global report queue was locked.  It is owner-read-only
+and excludes both reports overwritten by later successful submissions and
+invalid submissions rejected with ``-EINVAL``.
+
 .. _damon_usage_sysfs_reports_producers:
 
 reports/producers/
diff --git a/include/linux/damon.h b/include/linux/damon.h
index 99ae4a05ee05..c44562f356ce 100644
--- a/include/linux/damon.h
+++ b/include/linux/damon.h
@@ -1203,6 +1203,7 @@ int damon_call(struct damon_ctx *ctx, struct damon_call_control *control);
 int damos_walk(struct damon_ctx *ctx, struct damos_walk_control *control);
 
 int damon_submit_report(struct damon_report *report);
+unsigned long damon_report_drops_count(void);
 bool damon_report_exist(enum damon_report_type report_type,
 		struct damon_addr_range *addr_range,
 		unsigned long jiffies_old);
diff --git a/mm/damon/core.c b/mm/damon/core.c
index 9995df4d9a61..a80fd1425d94 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -2348,6 +2348,7 @@ int damos_walk(struct damon_ctx *ctx, struct damos_walk_control *control)
  * struct damon_report_queue - &struct damon_report queue.
  *
  * @lock:	Represent if this queue is being used by someone.
+ * @drops:	Number of submissions rejected because the queue was busy.
  * @tail:	Tail of the queue.
  * @size:	Size of the queue.
  * @nr_reports:	Number of reports stored in the queue.
@@ -2355,6 +2356,7 @@ int damos_walk(struct damon_ctx *ctx, struct damos_walk_control *control)
  */
 struct damon_report_queue {
 	atomic_t lock;
+	atomic_long_t drops;
 	unsigned int tail;
 	unsigned int size;
 	unsigned int nr_reports;
@@ -2379,8 +2381,10 @@ int damon_submit_report(struct damon_report *report)
 	queue = &damon_report_queue;
 	report->jiffies = jiffies;
 	lock_old_val = atomic_cmpxchg(&queue->lock, 0, 1);
-	if (lock_old_val)
+	if (lock_old_val) {
+		atomic_long_inc(&queue->drops);
 		return -EBUSY;
+	}
 
 	if (queue->tail == queue->size)
 		queue->tail = 0;
@@ -2393,6 +2397,16 @@ int damon_submit_report(struct damon_report *report)
 	return 0;
 }
 
+/**
+ * damon_report_drops_count() - Read the number of busy report submissions.
+ *
+ * Return: Number of submissions rejected with -EBUSY since boot.
+ */
+unsigned long damon_report_drops_count(void)
+{
+	return (unsigned long)atomic_long_read(&damon_report_queue.drops);
+}
+
 /**
  * damon_report_exist() - Find if a report of a given condition exists.
  *
diff --git a/mm/damon/sysfs.c b/mm/damon/sysfs.c
index 2273b9645d5b..81a8cebd3750 100644
--- a/mm/damon/sysfs.c
+++ b/mm/damon/sysfs.c
@@ -3398,7 +3398,17 @@ static void damon_sysfs_reports_release(struct kobject *kobj)
 	kfree(container_of(kobj, struct damon_sysfs_reports, kobj));
 }
 
+static ssize_t nr_dropped_show(struct kobject *kobj,
+			       struct kobj_attribute *attr, char *buf)
+{
+	return sysfs_emit(buf, "%lu\n", damon_report_drops_count());
+}
+
+static struct kobj_attribute damon_sysfs_reports_nr_dropped_attr =
+		__ATTR_RO_MODE(nr_dropped, 0400);
+
 static struct attribute *damon_sysfs_reports_attrs[] = {
+	&damon_sysfs_reports_nr_dropped_attr.attr,
 	NULL,
 };
 ATTRIBUTE_GROUPS(damon_sysfs_reports);
diff --git a/tools/testing/selftests/damon/sysfs.sh b/tools/testing/selftests/damon/sysfs.sh
index 577953ee4e63..8a090b73c4e1 100755
--- a/tools/testing/selftests/damon/sysfs.sh
+++ b/tools/testing/selftests/damon/sysfs.sh
@@ -558,6 +558,7 @@ test_reports()
 {
 	reports_dir=$1
 	ensure_dir "$reports_dir" "exist"
+	ensure_file "$reports_dir/nr_dropped" "exist" "400"
 	test_producers "$reports_dir/producers"
 }
 

base-commit: 14b95caa99603d7d1c5554485075c7363a5d50f8
-- 
2.56.1

