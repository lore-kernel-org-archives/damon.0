Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797900855;
	b=0NUkAZCJRitbBfbIaH2q7MgeXMTYKpWlKb83DhkffFNxb1iwoEVbeNMjxjlZUZiL9u5u
	 r5QtTtw/hizsXYBiAIty2FiYjLMqG/WmK6arPOFzBsKdku7uMoFMX3v6V9gkvr0aXXBpC
	 YJBSjr5TpPWbo40J6JQYGBuRxnhpVwOdw5fVcr5qecFFODTAPWEmuUSwbME9cicQXbU8c
	 alIxX94pOkflN8jgidGuwIhlY8YkFBagPnPYm4oSDyUspYpfajKFknUfrCl4iXwtIw2H5
	 z8hVCupkjoEM6FGhJVUaQ/DbXlMnfmtLsqzO/wAGcuh7fVUAGqtiXl647DLXtEjXz+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797900855;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ziznc3YCoMXWPfcROeChyqk/BYY5Q2phlEFvv6mJC0s=;
	b=N3s+C9JfZudRdDSZDZp0PW8r9SyHKYk45GWVsdL4b+KTXt0DZ16dOhNAX8B6aUKreRKO
	 rVCzEUFHf7BsHO4q8LLT4pIfF9NWAPwNc412DSdDJrOTm9PrHCPpMkgGyk7XUMNvUVnkU
	 axFoSXrJD6WwgKMsjK1X71g4171vaxayRxf3c030de6lMxsQoqTGEK2+0f8B2tMXbXorJ
	 bx1Xb9lQHcMkE1q9khPS316M9sGuD8VRWXxdyY6Ur0DznJMm8YG7CG9JKakUrx/anrFFe
	 yfxGJ7ht29AEzuedB2YeIOAyIdR8JqbrT1Gth4oRQYBpgQXgYCMUdEBSOUIoGiaQolg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CqCkskol;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30318606A31A
	for <damon@lists.linux.dev>; Tue, 22 Dec 2026 00:54:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CqCkskol
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC3B71F000D9;
	Tue, 22 Dec 2026 00:54:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797900854;
	bh=ziznc3YCoMXWPfcROeChyqk/BYY5Q2phlEFvv6mJC0s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CqCkskol4FmG33ZLDV343uRiFIdHibnydELs+nG1nhOmoQ06VY9Y3RLHnNSBx/Hv9
	 RZaVvx7H1J9fpQKpJ4w5CbY8W728mfBmOnwpIXt2OOVvEjFMM1l00tOy76i33GX6hY
	 95vTNbJm3CWZHApY1e28egz9sz8ZCOhCBF3MADKywWThgd3HadgoPHuobBxWGzGZe/
	 gxP2mlMx63kiey/bGiBnJLpyhUzQY7g4eXo22UVVwzJCwninx+uDhyI7V+Nmpfasrh
	 LhnVkJgXvl4oTuAtrnEdWMN+sAy+5s9mz2pmXhLPIbzV3TjJwVQS75gLLSGz9jtc74
	 kx8oijFi6b+1A==
From: SJ Park <sj@kernel.org>
To: Maksym Shcherba <maksym.shcherba@lnu.edu.ua>
Cc: SJ Park <sj@kernel.org>,
	damon@lists.linux.dev
Subject: Re: [PATCH damo] damo_report_trace: disallow using --input and --output together
Date: Mon, 21 Dec 2026 16:54:07 -0800
Message-ID: <20261222005407.160395-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221163007.25084-1-maksym.shcherba@lnu.edu.ua>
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

On Mon, 21 Dec 2026 18:30:07 +0200 Maksym Shcherba <maksym.shcherba@lnu.edu.ua> wrote:

> The '--output' option of 'damo report trace' is meant for saving
> realtime trace streams so they can be inspected later with '--input'.
> When both '--input' and '--output' are passed together, however,
> report_recorded_trace() silently ignores '--output' and exits without
> creating the requested output file.
> 
> Explicitly reject passing '--input' and '--output' together with an
> error message and a non-zero exit code.
> 
> An AI assistant helped discuss the design options, draft this commit
> message, and run the test suite; I wrote the code change, made the
> final design decision, reviewed the patch, and tested it manually.

Thank you for finding and fixing this issue!

> 
> Signed-off-by: Maksym Shcherba <maksym.shcherba@lnu.edu.ua>

Reviewed-by: SJ Park <sj@kernel.org>

Applied and pushed this patch to the next branch.


Thanks,
SJ

[...]
