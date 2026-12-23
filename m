Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797988488;
	b=JOhBr86uBNPnVsarcjXanC7ZeonWTUJCjPEM7TYLaSXMCDSU1Ruwh1+f6FR7vPTJbdzl
	 V77+HZMtpAD04dGHa/kFmMk3Nmh+IjL3hyHDU3AqP3dyMY48fZOW6Py5qed9gwb+h3mdq
	 huX5AmiOsCS2ZGv9fQ2ik6l9P4oRYTCF3XY0kVmSLT9uPUOfAMjugVCvKBcVtTADTxT8X
	 YHDyynwuuGxjHLoBts4lQMsjfGEb+PvVHRgGNMAb5liz/BLljumhj8QEzyrMAb86trBwF
	 iMYUNPKbaZkCi0Iuq++M6G3+7HBuV1vuxBWaBcixFCV5tkOSSNCFozA+x78PVbXjKcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797988488;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=p4wl4Pb+Z1UeTlTupSccZV+tSbr3RkbeALlgmtcyeEw=;
	b=XrVLffkomgFi1f9jK8e6AQRKMHtuoLe+0sq1emZ1qXrCUx5ClKG9KH0GDep7GakFMPJl
	 YZeZZV0bznA4v4Z5deLq7lGoBlb7paZDJsHYQZ+hVt0gkQpICpj8/47cevE2Ufw8OhX7y
	 MluxWbE/TlVUkm8eUG8fxXMPaZ5EnVKC5GCRGKdKtFMzQaicJXmuvPZHckU2yJoG3KY4I
	 E0NfAG0srGChXV94csfV3nVparFefflyQ3DFx7SGE+oA8+cdbAEIxHDCR9GfA9WEcd4Vg
	 8S9gM30KhAgO8wAVFNYYB1c22O8mmaTb45/mDI/yLaG4F54z4ZoERGWhJ91weuda7tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KvUv5pQ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3291D606A31A;
	Wed, 23 Dec 2026 01:14:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KvUv5pQ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F5151F000D9;
	Wed, 23 Dec 2026 01:14:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797988487;
	bh=p4wl4Pb+Z1UeTlTupSccZV+tSbr3RkbeALlgmtcyeEw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KvUv5pQ5UFdF50xmna5frQlaXHwmk47nny1XYXWCTJ05Go+dafvkHB8eGcwMwS1md
	 jbQJFke+3cYPlotsopV6+azv+L1k7z3U/IIHkS4f/pyaIn9glxqoA6YUEOu0yEn1wn
	 /GrOysJ4dOZe4ItnDXt6Mkemj/8ZjGIQc8YWbkVQaon4wWMtZTRssqQW57a0DRXk5u
	 assDd65M+ApyeJF4Avy8MIm91YZX9Gj38F7RTCDvqC/RI1lNVFM3FF+QMnGBwtqMah
	 eO/D44INGELQ/1dSKaa58gbkxTZsDEUu3S0ojsvWKAAEnJ2ndVLpX+wzBwUWffNOVI
	 kll34wVAfqoNw==
From: SJ Park <sj@kernel.org>
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	rostedt@goodmis.org,
	linux-trace-kernel@vger.kernel.org,
	kunwu.chan@gmail.com
Subject: Re: [PATCH v3] mm/damon/core: add damos_quota_goal tracepoint
Date: Tue, 22 Dec 2026 17:14:39 -0800
Message-ID: <20261223011440.25745-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223004327.99638-1-ravis.opensrc@gmail.com>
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

On Tue, 22 Dec 2026 16:43:27 -0800 Ravi Jonnalagadda <ravis.opensrc@gmail.com> wrote:

[...]
> Thanks, SJ. I'll leave the existing examples unchanged and
> shorten the field descriptions as suggested.

Sounds good, thank you for accepting my suggestions.  Looking forward to the
next version!


Thanks,
SJ

[...]
