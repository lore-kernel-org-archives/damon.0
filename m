Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795979667;
	b=GZotC3IjyHmitQy1RJnJmQyTkINEOSQLlPpgw9OS/3Dg5M0LgbounO6Rf9hPSvXFD9Q+
	 XLiHbT4hmCoYTQgK9ETz6UulssxynDrFPmrTji6+CJ9yV4Z3Kv2eho1a+IbCq7dJjxsNw
	 gXY7UBxmrUT7duC7cU6wWolizvwRk5Z8ZcgWJgmnDOKukr8S9nhe961PJlhnUWRFLAj7Y
	 SGoTgxcj/GcdrLP9T5wJldatIxXxsvkBggIN0Dv02CbWtMh4LTRrWuV/d+b23SSkR71Jl
	 aI6Twg/cKqmNU9NK1aeA9TkYQiJCv1c4RqPT+u7oEiTD5bjRtKkLE+rH7ZMIc/LnXNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795979667;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=o7wpSeL6G0QpGcEme2lV9PTUvLXdPq2HjfhafRLkksA=;
	b=0g0VWNTLDeK/H9kO7ikjq9zEiAioSxncaza/zES2KxjQIxIOfn4m11FSCwKwcTGZtt9W
	 JHIkO1YWLaYqRf/zlNDNSOffiPiR6BnBBC9QvtFHG3M0j0MbqBkUr5XWnFea8fBnmZR8E
	 rz+EDO4dKhOpDKRnLXlbcDieoTDsI5zalxGsKE17eDH+psALFo23DZVoCn3b0SWj8qEf2
	 OUTEXOsPGLtkMVm0Q81ZQCh0/We42kQBwuToKWwT81K2Qfg2Rk/9XN7F9dZ4qL5FVuEk+
	 3BSPvM4gizxk7kyHmI+aJk7Wew5kCI7M0s4w+I/czMVI5Tsgg0eZ3FYmDFXh5+VAtbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zg1cdSPu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A34DE606A31C;
	Sun, 29 Nov 2026 19:14:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zg1cdSPu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB48D1F00897;
	Sun, 29 Nov 2026 19:14:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795979667;
	bh=o7wpSeL6G0QpGcEme2lV9PTUvLXdPq2HjfhafRLkksA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Zg1cdSPuUyyofw8ldla8JFMbgIcNT+j345cXpSvB8plCk8uA911euwiEMaAI7hDmM
	 5mRby81wVkyuAm+t6RbQDNAJrz3OQsc33+GZPVKBCyqBSM4OfQ0i3ajLhYy0wz8rO/
	 xYW1oopjk/jsu9i56xG6DBnl57REb9wmMcTwHYT3pxdx95++Gy6VWIIxffQEBxTUfQ
	 46qPtuAG6voeSkpsN0IvY+12OA1q7CpkEpeJCGx8OCvS1pP4QMz8t7L2x/OkqwPbvz
	 TQT1RmedPQ0Bv2TwRJWPGsJ/a0cBF0hdCUYCSSdM0WsHXKYTqh9SrpJe9K/hRLLXwY
	 E2dhZM8B33pcw==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	damon@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH 6/7] selftests/damon: remove unused imports of sys and time modules
Date: Sun, 29 Nov 2026 11:14:14 -0800
Message-ID: <20261129191416.92575-7-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129191416.92575-1-sj@kernel.org>
References: <20261129191416.92575-1-sj@kernel.org>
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

sysfs_no_op_commit_break.py imports 'sys' module but never uses it.
sysfs_update_schemes_tried_regions_hang imports 'time' module but never
uses it.  Remove the unnecessary imports.

The issue is found using flake8.

Signed-off-by: SJ Park <sj@kernel.org>
---
 tools/testing/selftests/damon/sysfs_no_op_commit_break.py        | 1 -
 .../selftests/damon/sysfs_update_schemes_tried_regions_hang.py   | 1 -
 2 files changed, 2 deletions(-)

diff --git a/tools/testing/selftests/damon/sysfs_no_op_commit_break.py b/tools/testing/selftests/damon/sysfs_no_op_commit_break.py
index 81774ddc55ac..5664f75186ba 100755
--- a/tools/testing/selftests/damon/sysfs_no_op_commit_break.py
+++ b/tools/testing/selftests/damon/sysfs_no_op_commit_break.py
@@ -4,7 +4,6 @@
 import json
 import os
 import subprocess
-import sys
 
 import _damon_sysfs
 
diff --git a/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_hang.py b/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_hang.py
index 625761c243b5..326a14f04053 100755
--- a/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_hang.py
+++ b/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_hang.py
@@ -4,7 +4,6 @@
 import os
 import subprocess
 import sys
-import time
 
 sys.path.append(os.path.dirname(os.path.abspath(__file__)))
 import _damon_sysfs
-- 
2.47.3
