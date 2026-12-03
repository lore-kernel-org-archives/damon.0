Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311609;
	b=1POEpwoBYT18RJxIiQi9vBYVnVV5LLnMn+Gl5y65P8L2/oiEK9oGLIWGkmv2nsC+p/xa
	 vRvsZLuCHzocDF9tCK9zPtHvFnyzvfHEJ+Hfn/Qs+pWnWk0PUrBy/wXN+dvSD0J/7p2Eq
	 NE+v8KMqQNlaPQ+JBlJw0UP8kfL9BUDiDWP8K5TR8DsW2KJ/m2IaqyUyy+Li3ClJhFf4R
	 V2hwtHkXAWPwNCuX8VBuNXQkNkMwcrJ+qgBZETNekAD0aIEcV58ot7ZJAZSSJ1l7vp6V8
	 2lEzPTaGEjAq+LRSqyy6zIRmSQSW3T4pUmY1X/7ntEgbvjvGyWX5EFllhkzqz3lfHkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311609;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=w2H/ymzdEAsvZTlp86Ln7IqfsznX81URRhJz0LZQSdM=;
	b=d5msY9X/FDcDo2vcPb9M1LPNQRzBw/L3KFzYyEGePNiddzGjneT9wpqDN5WskDftqvI1
	 SpExqOpSLxM9xv/uBsFryv21lRTQA0VzoPiqQ5u68jiWtR/jynyDHQ1cM1oCcg6wET98q
	 X3KHuDJj3FY6nd0InIf7U5K3rW4PJ03ryRh31YEZhQherSsIJBkI3YS3EtFH3zdh3EHXU
	 os8WmKyH6EGtyGOfbMcSTNzOrvo6y5j7T4OJwNKn2ChCSf9GT5PWhID6OjU1yt6VHUsOe
	 J7d5iy1HPwdX39DQV5JejS5ft8yg/wDEAdVZv5DSvCUtz7Lt+LnfybLjKYAwMmyZtyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IfNPGr3s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F1EA606A322
	for <damon@lists.linux.dev>; Thu,  3 Dec 2026 15:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IfNPGr3s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1E871F0089A;
	Thu,  3 Dec 2026 15:26:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796311609;
	bh=w2H/ymzdEAsvZTlp86Ln7IqfsznX81URRhJz0LZQSdM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IfNPGr3szTZdmQT0Bnam8TN7IMLyfMqpbDC4L0ebRAcBMC93VF4nqa7NUh/JVE+om
	 q6VeHmI/QQotGGwQw9xLCAuQIitZoa+PdjeU/4WfMIk/QcSGeR4jrartWwtpIUSug0
	 yStCY168+mj6namFeZlftV8k+NVsiRqIGyObgwKyJo8QDFd4RvCqWG85HTf2HppRuJ
	 ebP62rUDk5oZM1mE8NNkLYvgc29yeDVviyLT6KBGOSM4+3lKLjkMFpDs4U/Z/LPMkQ
	 FjJM8w6WMaQ4vGRy/yoBkHy/4K1+FUxuHgzBAiFj1YWJXLkfNXahJXmfWcZV70z4FI
	 Fvo8ZU+2EgMjg==
Message-ID: <sashiko-outbox-248106@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/3] mm/damon: treat DAMOS core filters as a primary
 target selection method
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>
Cc: damon@lists.linux.dev
In-Reply-To: <20261203150821.730276-1-sj@kernel.org>
References: <20261203150821.730276-1-sj@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 15:26:48 +0000
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list

Sashiko has finished reviewing this 3-patch series:

- Patch 3: no issues found.
- Patch 1 ("mm/damon/tests/core-kunit: drop apply_scheme()-inter..."): 1
  potential issue (1 Low)
- Patch 2 ("mm/damon/core: apply damos core filter in __damos_va..."): 3
  potential issues (1 Medium, 2 Low)

Detailed reviews have been sent as separate replies to patches 1 and 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203150821.7302=
76-1-sj@kernel.org
