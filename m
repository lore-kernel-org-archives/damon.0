Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796428006;
	b=rS8fEjBWBn/cyGmAzgCK7BuOibJa0x/ppVQjNYaInctOHnS7Du0cSt1OL/PZ0HkpOq+e
	 aVM4Jqw4CYvrCc2Jqnd4h2bfxKi70hG7SPyiJl0uHI2M1Lidy03UrOHcss8ZnmvIdIbnf
	 xddz9XNTI2i0GHpFOtxlasrIgM1HnAf+jtwqU+9snm/4E3I8IhyCIsgHNjE3nbPyb17kP
	 3B1I3LkvqsoWT5vfyC+vDbQmnQQzNedCUn/bJW9PfA0ujiKipS4yNYWzhzE4RHQhfTpJg
	 aI0w0SRe4++4uY5KR1mIIycQl0CFu/oeAnfDEk2SJ0LINodN7WPOzPf7ghnXBYf08AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796428006;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xiuM/0XLqX3rqkwRQ57VTqlXiLL2cUHO7rCfQXCdwBU=;
	b=qkNdIZVjBJRf12Uy4GXVdh3Q6PYH1Py5e3+eHNxAx0jVsOMYldwjGsgjhomPicZEluks
	 buS05QWkwIY5oizk0BAY93GAHtM02bXy2gv4NgnFQ0aIoo8sWtUY0rn7dtNxJAlNlBele
	 w03aX7Dbm2R+P/4o/AlPy1ZLeVZLr77/lHCRty5XENfMad8v0es5vFb6Dh0m+yZ0IIMlL
	 s1VkxpR/Spdvj7HhpjF6Hqxczy+AY99RtEYAfVE9uZdbLnGur2t5EfVqIcmZrbB5B5fcz
	 cWfzMMraZhA+gbSYLbv85eOPOmCgreBX899rFbbJ4KaWFdfK50RJ2nOOPb014ZzwSCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BTyHtqqZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41952606A332
	for <damon@lists.linux.dev>; Fri,  4 Dec 2026 23:46:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BTyHtqqZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B36421F00A07;
	Fri,  4 Dec 2026 23:46:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796428005;
	bh=xiuM/0XLqX3rqkwRQ57VTqlXiLL2cUHO7rCfQXCdwBU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BTyHtqqZptNxyi/rjH53TzNYEVNVi4ti5TRn7qTMIyzOLZj9HTeSGWWW7BxRm8cIi
	 jS04dE8Z3rHnbCAMnx3/SzEYRHWvo3Xlu3oe2wPBNkrI4bnD4VnwAQh7R51zSMB967
	 Y1bpEuXLp+SC32fYByDtjy1Z7Rg60kHn4boRVYKlvql4Rr37BR62W2HCQzigvVTSl9
	 aXVxcDNswMyBl7gfHJ3sDkXg8kRpn7NHKSLiGYXIXSTZJoPQDotlnYxsLgUoLvS49i
	 iOd749hB3fIJaVMSrGZOSGjM0L5oT4TE/oGf10YW6u6IWYReW6wmuh6OtnCyAEcAEo
	 6JzIBgrGgqa2g==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH v3 3/3] mm/damon/api: clarify node_eligible_mem_bp is access pattern-eligible
Date: Fri,  4 Dec 2026 15:46:35 -0800
Message-ID: <20261204234637.93274-4-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261204234637.93274-1-sj@kernel.org>
References: <20261204234637.93274-1-sj@kernel.org>
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The node_eligible_mem_bp is for memory that is eligible by the
damos_access_pattern.  It doesn’t count DAMOS core filters.  Its name
and the kernel-doc comment are not quite clear about that.  Update the
kernel-doc to make it clearer.

Signed-off-by: SJ Park <sj@kernel.org>
---
 include/linux/damon.h | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/include/linux/damon.h b/include/linux/damon.h
index 99f57add0106..99ae4a05ee05 100644
--- a/include/linux/damon.h
+++ b/include/linux/damon.h
@@ -149,8 +149,9 @@ enum damos_action {
  * @DAMOS_QUOTA_NODE_MEMCG_FREE_BP:	MemFree ratio of a node for a cgroup.
  * @DAMOS_QUOTA_ACTIVE_MEM_BP:		Active to total LRU memory ratio.
  * @DAMOS_QUOTA_INACTIVE_MEM_BP:	Inactive to total LRU memory ratio.
- * @DAMOS_QUOTA_NODE_ELIGIBLE_MEM_BP:	Scheme-eligible memory ratio of a
- *					node in basis points (0-10000).
+ * @DAMOS_QUOTA_NODE_ELIGIBLE_MEM_BP:	Scheme access pattern-eligible memory
+ *					ratio of a node in basis points
+ *					(0-10000).
  * @DAMOS_QUOTA_HUGEPAGE_MEM_BP:	Huge page to total used memory ratio.
  */
 enum damos_quota_goal_metric {
-- 
2.47.3
