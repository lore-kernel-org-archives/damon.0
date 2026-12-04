Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796371408;
	b=qb1gACxUGfPhpHmwGCxvrJUWDSylamk3eF2VPnAe6FByiAOjbHJh7xLNAaMbdKr0M/ml
	 f/s9eTQcoZ2F1ROjACzY82Z0jjjaIqpZ3mvtXNWZshVcu4IBxFr4iazy9CCqcZOGK9xGc
	 8xb3fuL3XBodFaHLyH2pgqxl1AlenG9d7wKM2P44Yd8GY4XOPDOUpaj0VVJrtApBy+VbM
	 75V9MXtvxGorjr+4sqgG8BeEt8XmlcZSDDQQes3a9IRuTDrqGizDQsPb4Bg2LMVguXUHY
	 kwVA1kFrXp6rSmM8RkY6gXGjbGEvAGgwNdzsCi+fp3L+kzVKc8D0KLUccK4bsKULRQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796371408;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=pw0Sew4v2OG3uEVUwJKSQGRhS4IG8Erj+VmWFkIt1gU=;
	b=YXryL/gVreH4kwSNanabm36OKvXSPsbKsHjUWk731ZO9wwBQa5vsMX3xtPq5/q4gzDuo
	 UgM5rDBb4aTM+uPVHc2tYdFlSrP6hq/sDdWILzre5BZsFxvpVRnAw65SLimHRk7TvZF/i
	 +YhT1WWn4VC1MoaxQX1mNemLnwLab9XanoL6qcgDqzYtYXC7nN7xqdNq+f7PYV1cYg6yb
	 /ek/sojMSSbufx9e198OPus/+PAgb6qBcGlej0bftIxPFxvkfzN7Q73QwKDoSj983hCnw
	 yl5ZQqr2pZ66G8lc7sbFYufsqr7zbg6ngBnr5ttUjBxAs7tox881/W2wkuiEx/bzxyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=C3+wirPs;
	arc=none smtp.remote-ip=54.204.34.130
Received: from smtpbguseast2.qq.com (smtpbguseast2.qq.com [54.204.34.130])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17647606A32C
	for <damon@lists.linux.dev>; Fri,  4 Dec 2026 08:03:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17647606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=C3+wirPs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1796371372;
	bh=pw0Sew4v2OG3uEVUwJKSQGRhS4IG8Erj+VmWFkIt1gU=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=C3+wirPsvLZm3l5e/Qh1D7d/baN8Y0vG3MtVRQA8mVKzqRqqJ9P/59NjHPqNI655X
	 4b9XcNp1cZOX7KTR/IV5Ve/fjsyxlRdFOFcxdBf9AxJnm04HasEzxSwOS1yUmeLBUk
	 g18wLc0iJzwG8q6+3OBPGGOpPZ9XOnzjxswZI2e4=
X-QQ-mid: zesmtpsz4t1796371369t41ff3c79
X-QQ-Originating-IP: M5Lr7wCU64fR+ejzM4F0UH0kXrvNNTTMLYEP0Dbriko=
Received: from PECI3347 ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 04 Dec 2026 16:02:42 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 471477609753487393
EX-QQ-RecipientCnt: 5
From: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	zhaozhengzhuo <zhaozhengzhuo@uniontech.com>
Subject: [PATCH] selftests/damon/sysfs.sh: fix typos in test messages
Date: Fri,  4 Dec 2026 16:02:39 +0800
Message-ID: <CADE88ABCCD135D3+20261204080240.374858-1-zhaozhengzhuo@uniontech.com>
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
Feedback-ID: zesmtpsz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz5b-2
X-QQ-XMAILINFO: NokwFPBVxtkFee5bKhvUPhEcKSMzBwWl6ik3JkOuwY7imbFmZvtQh1AZ
	+BST+9wFxnMftS1tMzpLtJhmdMR/V46SXhN9HCuZr7ohsQ6YZiLUOjBZ7vFWLQzQaxy7NGn
	eZLtOc8lEWPOrVOXpYkbYL04Ni47l6V2qvF5JrVPmwfBIY4x1LI3KEiupng7D81w06NkpA7
	49VSOMld7L3Wp82eVggWjsqnLcJqf/ilN2U7tkysJ9ZGIiwYGMj0jhxqU61EcaBrnhkdrll
	xhdOHlo08hzAxdkgtlafI8y8gxV6dqC5MzgqVR+OuesJtY1u2cf5Gw1q9X5Dmy49Y2AK4rb
	vAZ0YEfymxRJYDnYkyJsgZoxK3DhB1yUF5UXiH+Z0OJjLkdZCguImx/TsYcL5MSnCbF1UVg
	xxIKZ0gHMefWC9XLS/s8A6apjKH3O3wdLPxF50NvcjwRmIypVfzz1Xtc8bbDujximheBf5h
	tYTlW37AXR8jZnK8iopDLpEhioAv6qkGWPoeXO6zjJwKGn2PBOzN930Ib2IslLbgHyADNYq
	zyYN3jeGfyEBlGj1ej5cnqOZGWKn0h6BPReM3sPf2mj+ujSQmwxoxV0mgv66svLEJP6l1hc
	xqcj7oT9SJ36xZ9biLAbHtaxH658sAUfvQv2AfnTyB1OigzPn85O8cc9SAencBcIf33xmRJ
	1PWV8AEDeWZLWt+fKiaXZF0Bj9ez+JIBoQ/rBZYUDfT/FptyiW2R1hmgc7igHdqXXGI8FxF
	bhKBcMqwZgEizpTuQHgWM4Mo/DQdlWH9BXTE3xN2QBrFwMeY5WMJ3UiU7gzAwgfYFrobdIh
	AJmJPvb5PpRAsqQMTjjlGO7yN9F+Abht1bLvnaBX/oNn3uIC+K2caEpHQ33JtdDDxzRY3wD
	oxw5ENmlG6J0IR+QczpIAbdo1EsFZldk0KnNirOmz2LJjNZt6HwRLiQL7AaHlylMQui7o8Q
	owqu9XHzFXWkF2nEFA5dN24NggIL1pPchirXcHZG3b6nbfK+JadBgyExvbvhDzIWVE+N/Pi
	bBsU7hX2Ija6f6/ztUBO9xZMeOqkqbQBbYjwpqFW8KtFa44NVr
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-RECHKSPAM: 0

Fix typos in the DAMON sysfs selftest failure messages:

  "invlid"   -> "invalid"
  "uinvalid" -> "invalid"

These strings are only printed when a test fails, but they are
user-visible, and the same function already uses "invalid input"
for the producer_state test.

No functional change.

Fixes: e6e80ed3a810 ("selftests/damon/sysfs.sh: add basic tests for admin/reports")
Signed-off-by: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>
---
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

