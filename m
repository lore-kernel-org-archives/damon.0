Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827539;
	b=cd5JD1PPvSsDjlFsQI2XsW+fI+Ky3rN3RxsZeXiAjJrYYUPavRvk1Ye04LheTbzKU6Ow
	 zSL4I7Izc1zSl+k+pRlzPscSICGKtsU4AK49yqU9bpfUq4aWUzYvSDla2yFIjARKFoUT3
	 eqh06c15WdL/ts20tNtrCpTMPIdop0KtfEWXmJ3X3ogHc0ac+1Ukr2Uk3bBGGRza/KO0Q
	 2jbbzVfAXK9WjzChpP6D22qw7CHSjmCU4q4qHzPRMzXyE0SCwf/Ku2m5hoICzJ8U26zPg
	 QNbRpkSrlGoImyUN+7FVFYzcYy9lw2c4raE+6idARJgXZd48bx/DnQW7emNQO4f25HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827539;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=f6hbz3aXI+bNDmuMjj0oYxMyZ/PEpa/CHQ2BUDbIBEM=;
	b=o1Ewgv+eU/W+ijB8ipoQLKodju76azZVS2O9tzwiMX6ll3o69E1CLibD9B8UCOYRWZ4A
	 7xihPFjdEnOJ1eWQv375ZG6RtDXBI8aoKuSwFsbw1qCfMDy4TMfq0DJYwsv2zQnurx2Ea
	 3AZiSmIhxuNaYZEqxk1C0PgCYzX8EJjhZBZG9h/sTgmMzZsRe8Z03c1SEpg4aGaa013Ix
	 qpy9cvYsOqZg1HDh1Xy4Ry2/gEsE92RwVURYkQy08DPpINQ+WZUCd3ELEjaw/D13cp42A
	 vZXEKN4FBzcAtjvNhHlNThk1/DdOrRrosA+imz3/hiRJuV4QruTyXkheIpfn6BlWt9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d0qYZupM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92064606A32D
	for <damon@lists.linux.dev>; Wed,  9 Dec 2026 14:45:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d0qYZupM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00BAB1F0092B;
	Wed,  9 Dec 2026 14:45:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827539;
	bh=f6hbz3aXI+bNDmuMjj0oYxMyZ/PEpa/CHQ2BUDbIBEM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d0qYZupMvAlSHqRk4b+FSLDDlp41HB9EJl7O8/H4+/f1pyaynV7oUsKqmO0J4w4Sn
	 f9bEOoquLo6AqvDu1NLbMTeexx/EVK1Zb4Bp8fxAc7mIz41LbFSqZIf/1w9Cz3mAAL
	 CMRw852MYo9MoINuFb4OSGMZIo1B9ZkMAn2l51l2V13c62fHc5fr3gJqD4DppOaYAI
	 fLkk8GdEXpoXbObwNHqJ371DGUTWUHVlQvEQShpK7pRsBefSr/leSTQa3PZD/t5MV8
	 lZIXtUIuqB0CHRYAf4CuBBkHgvd/Z/LkbgkXiX7pWVWLSkeyofS7kxngRRYtdRz1on
	 4Sm6NDamFAUCg==
Message-ID: <sashiko-outbox-258957@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mm-hotfixes-unstable 0/2] mm/damon: fix infinite folio
 walk loops from PHYS_PFN() info loss
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>
Cc: damon@lists.linux.dev
In-Reply-To: <20261209142639.87202-1-sj@kernel.org>
References: <20261209142639.87202-1-sj@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 14:45:38 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("mm/damon/paddr: return pfns covered address from dam..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209142639.8720=
2-1-sj@kernel.org
