Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949794;
	b=gUuJkTUns4FD1as+yirToMRxnTmQi5NDY7QXk/PQ9bFGEQLn1DB16QwDqp0ErH4MNMkd
	 mEuVrrV58LQ54/GewHiz0NFFxFeaN1BgeimXj1WtbMh5DbnusAzFAes3dT7+2WdMtlN33
	 yee4FrsFan+bDTWxUllVKxo4VCJaMhgpBSg3mA8hfKDOl1nY5S+0/mItxKh3rbgMXTsaR
	 9KvkgkFtQ4KGNd71DsoxzTADQGc4c5ThXWJyp5PN+Wr/Foi9TIN9vqo5mXF1sJTlPMaa/
	 +p+OmC1W+j3seAPW1GCU7yFzRC2zn3mZhLP2GB8ML7pFb6/ZhypILg8wDOi7VxxcIZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949794;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=4m8IG1NjM1T36D2RCOzyac+PBG5JpPk9F83kgYsiZeA=;
	b=d9J2zuoXEmiLDucArvnC1dQ38GCCsBQocInc6tKusfZXyJ7E84MKL7CauYqOLcGw59MQ
	 tU8LdzVtL8ESdQkGB/42YfC5rrZlDQdlao7auTUQmwGH5SxA7HRo1BufFIvsaTqm0rLdj
	 VoMNUM4TWuV/xRabki0FO5MsnGel3FcVUnFswLO7cyiq4qLeEfEiYEFhd+7ZIWAvicSub
	 SV+ziNw8U/J4Dg55MpwBrNJ6WrhEFYtRsqCzyW1TuRvcCbVFNWoFMgM4giahza6VxOebg
	 rPOS0FtKvd21VQmi0A1n39BkLqaj+SXMv2m4W7HYCRZYwn1ayvjUPM6gJEST4l4CI0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ffom7VVz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5619E606A680
	for <damon@lists.linux.dev>; Tue, 22 Dec 2026 14:29:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ffom7VVz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C73C01F000D9;
	Tue, 22 Dec 2026 14:29:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797949793;
	bh=4m8IG1NjM1T36D2RCOzyac+PBG5JpPk9F83kgYsiZeA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ffom7VVz5jV1mX+81jLZEvrePMqjLSz+ZsRkalqJu3qYuZ+yctX76U+5VWmGlXhwT
	 haeJKY2OyEjyzdKA0f5E3x7A5m1JBExJGcP7IoIxJ2NQDwny/wXTDIu/r6ncqXN9XL
	 GNdllbKQTO06IJ91PIKCLHLBKg+N4yxy7jgDcAChVedLr+Rb81YmsVTTtQ4fevzT7k
	 10YRjgHC2rRlq8myG9ID12tnvUOg2fQeVVAm6HXGULkFlDuNMqYek7Bf0NfiRvyCZq
	 9dSoSFos6FFomHYkHlKSPIIx6Qv5SXR0koE8UvRW4BhZcs7fw/IolpZ0vqF3imrUGg
	 dq5IzxgHwfc6w==
From: SJ Park <sj@kernel.org>
To: Maksym Shcherba <maksym.shcherba@lnu.edu.ua>
Cc: SJ Park <sj@kernel.org>,
	damon@lists.linux.dev
Subject: Re: [PATCH damo 0/3] _damon: fix multi-context bugs in add_commit_vaddr_child_targets()
Date: Tue, 22 Dec 2026 06:29:41 -0800
Message-ID: <20261222142941.166738-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222085544.12172-1-maksym.shcherba@lnu.edu.ua>
References: 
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

On Tue, 22 Dec 2026 10:55:41 +0200 Maksym Shcherba <maksym.shcherba@lnu.edu.ua> wrote:

> This series fixes two multi-kdamond/multi-context bugs in
> _damon.add_commit_vaddr_child_targets() and adds a unit test.

FYI, DAMON does not support multiple contexts per kdamonds.  We don't have plan
to support that before a real user request is found, for now.  But because we
_might_ support it in future, we are trying to make DAMON user-space tool easy
to support that in the case.

> 
> Patch 1 removes the leftover 'ctx = kdamonds[0].contexts[0]' line that
> caused other contexts to be skipped.  Patch 2 changes rollback on
> commit failure to restore only contexts whose targets were modified,
> avoiding overwriting unmodified contexts (e.g., paddr or fvaddr) with
> None.  Patch 3 adds a unit test in tests/unit/test_damon.py covering
> both cases.

Looks good to me.  For the series,

Reviewed-by: SJ Park <sj@kernel.org>

Applied and pushed to next branch.

> 
> An AI assistant helped identify the bugs in
> add_commit_vaddr_child_targets(), draft the code changes, unit test,
> and commit messages, and run tests; I reviewed and verified all changes.

Thank you for sharing this.  It helps reviewing.


Thanks,
SJ

[...]
