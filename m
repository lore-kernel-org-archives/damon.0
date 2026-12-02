Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224527;
	b=XH66ydY+9/gEc6fP7DhvL77b/0p/22nv03+77kwRzJiyZ8MH7ptlupOSfWd6aXdtnmLu
	 zxSuxAVk0zWzHdl8FlweDxn+jvRJCCvW99PkGqxiN4QLkz16XrLXFDKlfE/2teje/3GB/
	 /kICM04yZaOzdGNK8MJqXgeqhXA1SKy6gzUq8frPiwTxlp5gkMcvzeWtYNpbQNeJkZK7y
	 EEJ9NdnKgIqkQdsl/5AzOQKOFVl/EpWt1VkM05a7tGdq5aTmTjkV6vYSsPuu70bpgoV14
	 1+qZQu5S+mHuYaUSyMT0PFYlaUolZFWtmhGV8cZ/yCTtUpCmHR3g//qSnT93LJPqaLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224527;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZgYpm0Tlh1lqOb+pSilzu3Wi25JrRXiOO86hdqxQHr8=;
	b=3zQVzDZB3MtK7fD+ilmn3xWbo5U85dL6iZdATmufoH5WrvfdU9rxup28k3R4GfgD/mQq
	 zSy1Xb4EcMtqTONtAc+hDRi/cixiVev0WFd5N1MWLXZyU82WK2DbZJWpQNqRTmF+5gOQ2
	 kVuSjBKSaJTtO58PC7RVKLGsV1bO3gPf1slUAUnNXSr9UQ3/hS9LjjRKa8TUv0F7byVD5
	 apAkqizzBy51+mpSJgR+0z07UsfdKOcICTYxa+dHLUiSDwd+n01g0ienGPe5bR1FO/sfk
	 a7Y62VfObnrNsTtiVN+PLV9kzgCuuqDGEDy/GcC/9jm3vM8Ppz6uo7BH27UAaAbZIbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QKoAAaqM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA19D606A32C;
	Wed,  2 Dec 2026 15:15:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QKoAAaqM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B5B21F0089A;
	Wed,  2 Dec 2026 15:15:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796224527;
	bh=ZgYpm0Tlh1lqOb+pSilzu3Wi25JrRXiOO86hdqxQHr8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QKoAAaqMjPVqp3hjR21u7ghOk0FfI094AAn5hC1hXXJd/XimB0bkuAv+vBnWDOcbg
	 EoWMcvVbTFzHIBZevKsopnLaYhoyAmrqH1Zj0LqBRxl58F6+Vkts3iUTIG8KM2wU+F
	 91nGsvLMoLvC3pGqrjO2x17KSVNBQ5ES+pWFK/SMf6ja8W12fGdCF2OpiMwffFcp0P
	 /dZONUG/eMcGWnpR6s1wXZ+pT9bEpm/gXiJRXEy4475tjYQ6MSNfclrQ5s+6BOBp3n
	 V5ywkw7gYem25VLO6aSEZnbAickIpRaYTjP2Awsc6QADrebLuLcnJIr3vuIfsxAcOT
	 rveDmhjrNbD7A==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	damon@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH 3/3] Docs/mm/damon/design: update node_eligible_mem_bp for changed behavior
Date: Wed,  2 Dec 2026 07:15:17 -0800
Message-ID: <20261202151518.618069-4-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202151518.618069-1-sj@kernel.org>
References: <20261202151518.618069-1-sj@kernel.org>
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
