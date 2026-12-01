Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136793;
	b=5LQJtHgSNh+kavTWERmGMlFjYM3M2LxZ6QpnrTUokOkKkahLiKIzhphdnnsKGj9Ej1F8
	 Qfb8724FjjlqiX9kg8YD6L+vjxPfqT17TJwfClIzu2c9C4PFh5PnakOFiu1NJAoXSqyKR
	 0PLmbOkYT8Il85IEe4su5BDA04/2DD2l6LymoKeTwZ19dBpRXW+lB+xhy6a18Ls34Q+yO
	 ogm4MSBWFoQkaZD6w1l/7L5GRi1r7oPmV1mR/8Pz13MbOuGE779/xtDUyor+6ked4hOTl
	 ZutiQmtI+0TWEAY547XXLJl2+7niTDvjVmUwBfN1ZnQLmoFhnsI5V1yXE/aknpmAiAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136793;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZgYpm0Tlh1lqOb+pSilzu3Wi25JrRXiOO86hdqxQHr8=;
	b=pMn0+oxBH2aZfuuoJL1x0HC7kN+3ptSAYj8wIP3QXeeH5EguTvbaQr+SJ5mO8Bx2gjnx
	 +QkO87/WTRagjsdg2Z03QKIIpHuhdb12LMI0rIR1ppZih8alE1S4AlEQQtB4O9kf89CYG
	 d4ljP7oCURv8L1Ow+ZRYF5wEooXhM8nhaifEDeLYUSSDml3BeSmmDBMa5mwXpOUIZ9xER
	 STBjc2TBBEjPbCz1O/sUvJawKVejTUyoRVMi4BHe3cSrIuaSAcw3ZwjB3XHnRna2EaCOJ
	 pYz2/mC5U7n/MRXUqdk8Dz/U2zJvdX/m0ExEdoHhYWdKttP5z4wC4CnW4aMYFN6dU4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gWE/dgJ6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F3BF606A320;
	Tue,  1 Dec 2026 14:53:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gWE/dgJ6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CC351F000C1;
	Tue,  1 Dec 2026 14:53:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796136792;
	bh=ZgYpm0Tlh1lqOb+pSilzu3Wi25JrRXiOO86hdqxQHr8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gWE/dgJ6gwRGptA4+bzY9EHEisHBQB4aEv38TExeFbIW+whnNbPTFOClS9UC20lxD
	 QLzI+lVZsD/xDAqsMnvS1fv4YJEYioG3EhfcvZRG95+fSPK+ugS0rqVL5dJbvDsona
	 ktw1MnK6cCzhL3na0sKc2q8IaR59TZXjZzyn+5dLu9Dyr3kVMdJ8TqT3e/BR1JWex7
	 POcWNfexb1clXnEwwwxLdbHiNvPfoSPQVwe8UONSIomY7Dla1NQzDp0HNS7OzZLWol
	 OVQwWW8+xPq/C5DhwL2J602IqrDwB7Mk97QX0NWG+liGC5ONMTkmswrTi4BIBy8q+d
	 ZbWJhBajCWdLw==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	damon@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-mm@kvack.org
Subject: [RFC PATCH v2 3/3] Docs/mm/damon/design: update node_eligible_mem_bp for changed behavior
Date: Tue,  1 Dec 2026 06:53:01 -0800
Message-ID: <20261201145302.91868-4-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201145302.91868-1-sj@kernel.org>
References: <20261201145302.91868-1-sj@kernel.org>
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

DAMOS quota goal type node_eligible_mem_bp quota was accounting for
regions that were eligible by only the DAMOS access pattern.  The
behavior is now changed to also account for DAMOS core filters.  Update
the document to cover the new behavior.

Signed-off-by: SJ Park <sj@kernel.org>
---
 Documentation/mm/damon/design.rst | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/mm/damon/design.rst b/Documentation/mm/damon/design.rst
index 70baeef7ec91..5d383fb7ba4c 100644
--- a/Documentation/mm/damon/design.rst
+++ b/Documentation/mm/damon/design.rst
@@ -774,8 +774,8 @@ auto-tuning mechanism tries to make ``current_value`` of ``complement``-ed
   (1/10,000).
 - ``inactive_mem_bp``: Inactive to active + inactive (LRU) memory size ratio in
   bp (1/10,000).
-- ``node_eligible_mem_bp``: Scheme target access pattern-eligible memory ratio
-  of a node in bp (1/10,000).
+- ``node_eligible_mem_bp``: Scheme action eligible memory ratio of a node in bp
+  (1/10,000).
 - ``hugepage_mem_bp``: Total huge page to total used memory ratio in bp
   (1/10,000).
 
-- 
2.47.3
