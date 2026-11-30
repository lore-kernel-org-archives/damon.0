Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052172;
	b=rPU5s/GM6OL1rF/1UEmXUKas8IIvzYMazleLlG1hluUSOS73omj9jXsMN1Jk7egz0YBl
	 H5lfYR6oc2vphNpfQeCQPSoPgtX2y+Tni2XH34c7l3B4dDeJJoRBXrPDmgSRC7K1wwFQM
	 embM8B+E7HKiuiTLrk7Fp5AfgqHcXwRkGozgUFmzHT2tPHkqf41QpTxoXsUAOYJHl3xXI
	 3ACbwcIQZHEn1uivORMdHSvjxazWEq0HWvGQuo140TDaeMc2nVRnyVTFBX8s+pdkVV34b
	 16kS2K/rJkaIkZYscDbSUCsFu24sPtC0MFchStnrzUImCpBUzGmAyS0SEO9fdPg8alA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052172;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZgYpm0Tlh1lqOb+pSilzu3Wi25JrRXiOO86hdqxQHr8=;
	b=ROuJRCjWUDwf8QQ8S6boR8lX6pISrFbRNQroXBlubikayiiyUnRJv3gwn2IlTf0ANLBO
	 hfcsJKYl+IdjX25S6FL3TnnEF+uluJq/4pqF/15e8jxMXdLgpQju5GQGGrIw7e5rI/fvi
	 LX9c4i/P3tfFvNyuttW671NHzCbTRhgAH4P8FodsNLSQAmtcBEoLOABUkUatLC+J978np
	 GsZnUoq231G4Dt9b6f5Xp5D8XpUAJf+xjl1ahUmpM7qQEw2v8sgQUSCpaXcWCVtttiQBd
	 xS6Gh2mGOOcQ9mqCtcwkJm4NKRmRCC+38NI8Pe9uzTBCXev5qitoIR0T9GenENN4V9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VnyOgGTD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28CAC606A31C;
	Mon, 30 Nov 2026 15:22:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VnyOgGTD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E61C51F0089F;
	Mon, 30 Nov 2026 15:22:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796052171;
	bh=ZgYpm0Tlh1lqOb+pSilzu3Wi25JrRXiOO86hdqxQHr8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VnyOgGTDfaovBOo+SdCWTsSsulPbhzXKYfXxeHICiwoT+f+mnCnc2u8mikdfjsSRO
	 8/1RPr3IY1H6MP2suJCmGqf6p1WNXkxvuufWHTpyemqb3MIITmw6lNLx+DenjZgIso
	 yAqM+//Vhd7b3UkeJz7yfEvvc00qXWI14eOG8JA9SOQV78Vx2E8l2U/nw9lUXeLkz4
	 pgn7S9J+BT+PP3AhWFeUuzTIxEcqom21ceTvPw/rbvMSpVngXeXA+kDJd9aRu8xA71
	 7xFX/cDX7NxsDNQ3eF8wxgBC7LZfUBCJY42yvzQFZpPUIPCLiWEQMYyiUIeyfCv9gW
	 NtbgJsGRXViDg==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	damon@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-mm@kvack.org
Subject: [RFC PATCH 3/3] Docs/mm/damon/design: update node_eligible_mem_bp for changed behavior
Date: Mon, 30 Nov 2026 07:22:41 -0800
Message-ID: <20261130152242.90137-4-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130152242.90137-1-sj@kernel.org>
References: <20261130152242.90137-1-sj@kernel.org>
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
