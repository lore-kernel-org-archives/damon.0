Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581426;
	b=X4Hcs+glzMh0kJQXrJmD6y4kVHcEpv5zz8ic0coh6Ak0PMSUk5koO7k9ibAwinjuuMTi
	 BlpL9PqqL94kN1k0JVPqFNfTbvCzxf0cMaL0pX1Vza4FidcKYVC8tMobxvKRO3AsuOXBc
	 HVHpkmXcXyVpdnJrT0Hy9jGEI+51lERdUqGEXPDpglxbxabToye16wXDOs0iW5ukhZgPA
	 f9Vofow1pYidEGprftAbD+vho72/9nTE8/6z6nW8oDMfJjOQ82JEqfgmh4iFcAVm8Be7w
	 GNztWkLbOi5XZhQbSO6YPQJ6A2p0TzCBiHTv/0q/JsvVqnIgjQF0CcWoTVQp/RpDA0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581426;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wBMHT0qhiotppKVdUCTe36ElH2/KZCpICnrlNoSN9l0=;
	b=TWBm7vJDcQktG8LgQh8edRntSimqQIhhuccQPdm9QPyTEXB7xSgzLNs0hW0S+BeazoNq
	 qRC8+iWyyQIrEivk21Nj/lI6cO9lyrEvExs13OKlhtN4+5LU2sadaeyjJMMchtopOhKBb
	 EjtzfMBNRIQNDI8dfadYRvc3Jb6WYi1FXCUD9cCxwG1H4KRhnmCUzyCCBEgD1wfygjljs
	 hlQpAclYX7eKVlofA2ErRgBHveP11ImEpPPzoaLyWegM26QGOMGfKdjyV5rDope2E/hqI
	 Xxgv0pfvat1MulbpfQ8pkrZuG4erlQRlfmb0LBllNoo7GNs7jzIiLEHkRuVhDFk5+8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hGwG+iFP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B040A606A31F;
	Sun,  6 Dec 2026 18:23:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hGwG+iFP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF0BB1F0093B;
	Sun,  6 Dec 2026 18:23:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796581426;
	bh=wBMHT0qhiotppKVdUCTe36ElH2/KZCpICnrlNoSN9l0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hGwG+iFP6VCAy0n+vdb1G3NqY2Ip2NAk+zJhp9grOWRbCvvouHBDXoyE3V7u+MbLV
	 XrFHfAqaeRTV40tCUCq5gNBgvgSsxr/C1q8mnc9/cu/CNkTtedVXoAN7IxwWAYeIP3
	 yAxiQHLThWJjSy5KGgLbrCpb3EoJqZ0exlUDORV6+FV7hqCyx9hfQ1MtIb//i3eJTh
	 Djv+Hpg8zwZXzQuV8ZLnUFDe0sPSImN0QFazMLqVEwiJxtU7NXoT0AGWbaYluWnn1b
	 fw/Cdv+xqiINpfW/IoSYxZEpkQEkxMVGnISJnuIPmU6DMRuFhEZpyyLOlZqCoan8AW
	 0tIawm1brovug==
From: SJ Park <sj@kernel.org>
To: Aveline Noir <jm5905938@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	damon@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>
Subject: Re: [PATCH 2/4] mm/damon/ops-common: implement DAMON_FILTER_TYPE_ACTIVE operation
Date: Sun,  6 Dec 2026 10:23:38 -0800
Message-ID: <20261206182339.86318-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179649087812.104716.470941636811035781.b4-reply@b4>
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

On Sun, 06 Dec 2026 04:14:38 +1100 Aveline Noir <jm5905938@gmail.com> wrote:

> Hi SJ,
> 
> On Thu, 12 Nov 2026 21:17:08 -0800 SJ Park wrote:
> 
> > Implement DAMON_FILTER_TYPE_ACTIVE operation.  Use folio_test_active()
> > to show if the folio of the given memory is on an active LRU list.
> 
> Looks like this doesn't work with MGLRU, though. lru_gen_add_folio()
> clears PG_active when it puts a folio on a generation list, so
> folio_test_active() ends up false for pretty much every folio on the
> LRU.
> 
> In a QEMU guest on mm-new with MGLRU on, the active probe never hit
> while meminfo showed about 130 MiB of Active(anon). With lru_gen/enabled
> set to 0, the probe saw roughly that amount. The existing DAMOS active
> filter has the same issue.

Thank you for finding and sharing the issue, Aveline.

> 
> Since some distros like Arch enable MGLRU by default, it might be worth
> handling. Would checking lru_gen_is_active() for the folio's generation
> make sense to you? Or maybe just a note in the doc, if that's simpler.

Yes, supporting MGLRU better makes sense to me.  If you'd like to, please feel
free to send a patch for that.


Thanks,
SJ

[...]
