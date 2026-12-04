Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796371938;
	b=SsmkGqEFxIbY5/OeE8q/3zD/DbRVuOWQYfn5/+7461KkzEnryi6f0j6JWjLA+K+PgTFz
	 J3baP1u4YLp0B402pWW2YNp597vraEmdqTVGuDVbVwgvvB0+TlB1K4q3bEX1cXTr6Fveq
	 633/AK2Z5ph/0PLHe2WKAtqjtobhgvMhg+RJnPH2Bk2YCgq784KQF4LjS9dNeIKn/ud6t
	 NvO+C1d0rdhGav5BWnwMwa9N/j27kQBH+WkYtCjaHlrN38UMQFwltKRXd4lz0QTA0dnDx
	 NsdD+ujvgZZ0jsBzazL9yhfmbbK6gb2n0IAAggppcWxhVG8izq0mUAWrdznB+ZlaujA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796371938;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=SVcSdoGOYpUPRj3ITopW1MAJQewdYgk+1/ScViFUh2A=;
	b=rSmKUB60DiwEoElTSNUOqKgUVuCN0Gu7JaYL2XC2GTRSJ5EVaj5v8BDhuEMHNH0EEMiH
	 GsAkREX9aYyrSiECoP8NBpdgZJKtl/+87Bvfdz89l5JHZHZvNcM6J+spf8gzGNd+SPWjq
	 57RmwcBDUI++m6lNyXgwyv3T3snz+pQSGmVy9rlf9fCH17Qfpv1t9JvnB065H+S9oT/hy
	 F0kcLbJWZmraPJjR2MntgqZ451matu+aGrBD4CsjG62UN9qgldVqOd5TT5EYfhQjbKlpr
	 2ustP8UxyprKlyH8V8yrfZLL/r94DH8U8yfgfVaRESigZQX7WFAYv+E1lK3JVL/os5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=lBsB0Aln;
	arc=none smtp.remote-ip=54.254.200.128
Received: from smtpbgsg2.qq.com (smtpbgsg2.qq.com [54.254.200.128])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DBD9606A322
	for <damon@lists.linux.dev>; Fri,  4 Dec 2026 08:12:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DBD9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=lBsB0Aln
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1796371897;
	bh=SVcSdoGOYpUPRj3ITopW1MAJQewdYgk+1/ScViFUh2A=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=lBsB0Aln34G8jGvJPj2somfq+eUfhcUHlR7XDOEFDUlhTnVoh0CV9WVosS9r7gZRV
	 lUWISMY6shA9aMDLef24qHcc1wn24jwxwEjGrqrayKZ1KMHPp+6N2W+mhfWenSDXT8
	 gTi3rG8JD0hQ5FNrynq8fJz9WyuZNVLa/+bG1QoM=
X-QQ-mid: esmtpgz13t1796371895t89f1bdb9
X-QQ-Originating-IP: T7t1L+B7k0wr8QGiri0Ve1HnAV5Pgv01NkODmf3Ws1k=
Received: from PECI3347 ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 04 Dec 2026 16:11:29 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 5914617813455589294
EX-QQ-RecipientCnt: 5
From: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	zhaozhengzhuo <zhaozhengzhuo@uniontech.com>
Subject: [PATCH v2] selftests/damon/sysfs.sh: fix typos in test messages
Date: Fri,  4 Dec 2026 16:11:28 +0800
Message-ID: <86DF2C16EB9B70E8+20261204081128.377190-1-zhaozhengzhuo@uniontech.com>
X-Mailer: git-send-email 2.50.1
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
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz5b-2
X-QQ-XMAILINFO: N2D36U4xSb83v3OTMqPF5FHq+fOz+XQP1CQQOkcuPVGkzwlU5fvLQ0hE
	v0zq+LwowUpE/7D7veKtw5qAjlPyGtqrQCAzYL65ESCwQKUW80x9GzGkTMyg4L+E6TXlhme
	K9UuYpkEU9ZnxvzaaO4x4elqj1dBi9C48BSvln0YPs4gvTTTERB1klwfSYUgprfevmah4O9
	/Q17fDF1bhRsaXqUgEyyxNBPm2ZSBp0FJ2wv+yffE4Q5dalNdcPyzfU9J7y/rtgttet4Alu
	7zuxGbLcOpNm3/04EBfpieRMb0qIWveislqaDjSg0Flsd4LC6H2mhhEmOG3/8vLjj+p598z
	YagRod1YER/N0KlEhIUII4DvC7fTfw/r/pRVWWD7cOqtoR52DqAj7pxp8u0N2uczwLf6sOl
	pQwiPtw1pyrF/BGRBajVigo39nytOCLvWltLH/sqzj3aIJRDRFGFkzxBRk1TjUKV4Mr4dfC
	hMFWK59+J3RPdpRPsZVrgoX0MXUDwV2JhxmTZHLGszuEw+2twmfwg0+uSVEWpv2W595BDce
	ODU7sHfpdYVfeT/B/b6zcvxtdfhVFndMd2A7EedotfLut3RUFB8nK0mDrOGoWKk9kjEnhRM
	c8sksKKzopRrKHA/w/dqywkFmQIJvAyHdEe9ZEyje972knHwcsGBZctSBlqqX/ZuiBrAzxM
	65DeNE3tLCl+0hFI4Ag9sK7RseO17mj5RsfHMCpDgxc04oHRSwqF5LNb9OVFrS+PtM2AHfO
	OIXQM1p5eChR1DxKtlWPUq5cfEp0wsClhM/76x6LIqlGPOd5cLMvCXJueFJeGRtXLreKJ93
	U0IxgOldBJf0Z85VzutmjwpodF8R0PgcCNcsqdZ4VRK8WgMM1xohCEr3ADpaNLUlN9S9Rnn
	iEmJCHjR+iTiy8iBF1yR2TqYMygv9+gfiKK1wLXfo9cK4cORSVhEeLmu8FW/ioj/psUjI1E
	GcVDJ76Z+hp9fxsSgb56+jRj/IdZz7o3y4uUx5yvbTtr7rCCS1t9BH66ClVKrD04mh/OUIB
	tmYPsdvfrV6xTnzKLzZntDWGMpvmJNzpQiEcojnqRZzSTsAH9YOknF/lNbPE8OSgJAY0W4E
	WioByoeZ58vnZCqsh2CTTuhnsphIcMAZ2TKeG27dp5S
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-RECHKSPAM: 0

Fix typos in the DAMON sysfs selftest failure messages:

  "invlid"   -> "invalid"
  "uinvalid" -> "invalid"

These strings are only printed when a test fails, but they are
user-visible, and the same function already uses "invalid input"
for the producer_state test.

No functional change.

Fixes: e6e80ed3a810 ("selftests/damon/sysfs.sh: add basic tests for admin/reports/")
Signed-off-by: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>
---
v2:
- Quote the full subject of the fixed commit in the Fixes tag, including
  the trailing slash of "admin/reports/".

 tools/testing/selftests/damon/sysfs.sh | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/damon/sysfs.sh b/tools/testing/selftests/damon/sysfs.sh
index 577953ee4e63..c8e88b6bef54 100755
--- a/tools/testing/selftests/damon/sysfs.sh
+++ b/tools/testing/selftests/damon/sysfs.sh
@@ -516,7 +516,7 @@ test_producer()
 	ensure_file "$producer_dir/report_type" "exist" "600"
 	ensure_write_succ "$producer_dir/report_type" "user_report" \
 		"valid input"
-	ensure_write_fail "$producer_dir/report_type" "foo" "invlid input"
+	ensure_write_fail "$producer_dir/report_type" "foo" "invalid input"
 
 	ensure_file "$producer_dir/producer_state" "exist" "600"
 	ensure_write_succ "$producer_dir/producer_state" "on" "valid input"
@@ -526,13 +526,13 @@ test_producer()
 
 	ensure_file "$producer_dir/addr_start" "exist" "600"
 	ensure_write_succ "$producer_dir/addr_start" 123 "valid input"
-	ensure_write_fail "$producer_dir/addr_start" foo "uinvalid input"
-	ensure_write_fail "$producer_dir/addr_start" "1.23" "uinvalid input"
+	ensure_write_fail "$producer_dir/addr_start" foo "invalid input"
+	ensure_write_fail "$producer_dir/addr_start" "1.23" "invalid input"
 
 	ensure_file "$producer_dir/addr_end" "exist" "600"
 	ensure_write_succ "$producer_dir/addr_end" 123 "valid input"
-	ensure_write_fail "$producer_dir/addr_end" foo "uinvalid input"
-	ensure_write_fail "$producer_dir/addr_end" "1.23" "uinvalid input"
+	ensure_write_fail "$producer_dir/addr_end" foo "invalid input"
+	ensure_write_fail "$producer_dir/addr_end" "1.23" "invalid input"
 }
 
 test_producers()
-- 
2.50.1

