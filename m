Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796259374;
	b=z8eZ15s6D5hWWexxkFXOBaxID/EyCCYSgqtSDbikdf/2VOYuI3//LG8s3h/lqczy2hDt
	 1sw182NfYGYOHpxq5Mh2A4IlsooFrHcymSYEw1FJtwZdgGIdMp7siqm+jG0EgdQq6AKZG
	 D7amkyC62z3aQy5lePe0YE9IEkiUsPn61VHdWzHlDac0T6TU5Z6/37UV2DL6t3fT6YMaN
	 AxssoYec2yjIecXyZKuJ+WoXxDWH9tqdi333uas6eg0f9wyVsA+2eo+gO7PSfuBgdub9u
	 QHFY3HDHafdyJwAtiN1uCcriU32N4wqEetPeDo8d32IfrfpwWb59xKHY9YjG9pdxlyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796259374;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/Hmbv5bjicKtHjSaccMVELC2wU09Oa9RTDdohJOpPkU=;
	b=RhmC8fGnPN3kltOG5fGM7ZdW/uN5ZeRr/+Z1GFFaFVYhzqLUwP+OJ8JW8mS4fcRuzfyE
	 827r/WkujRMjm0hGnLU407TC5ibRB6zHUKvHuTC8ekTvMQ/8MBvUL9wHAw2y2heWUkGOg
	 ntNWqQdZkYqitg1FlYzlscfqj0AakBCtEMuusstAIAyimzqKUbmhpA3EsQtS+lG4FJ2Nm
	 3GhoINStWK7D3/NMuVYEueyC1P7b3tMxEROXPBUvxSJfU0SkkOkcu8UVv0xPB79lo//yN
	 EtDggGZaHFRC+J3KexdHL5XIzhKpg49zVoao+HG8PdyfnuxooYxCTakOqfPEM69WLWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nJ+yM/k6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C016606A322;
	Thu,  3 Dec 2026 00:56:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nJ+yM/k6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7C911F000C1;
	Thu,  3 Dec 2026 00:56:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796259374;
	bh=/Hmbv5bjicKtHjSaccMVELC2wU09Oa9RTDdohJOpPkU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nJ+yM/k6MjMaSlhG0wvoNE13so3FzBKOygxqIYr5HMZiBxvD86MsG4ZZE1LcwgBec
	 K53hLtY7RZET+bxomiDAwbAKLz7viVB+DYPniTMYI1O5lARLTrn496c35ywTA1+6EK
	 eDAkbShdrs9h5oN5pcVrSdWdr9JSkK2sLGyDOYBDupjsqhXY7GXEIMZ8TopGPQSulS
	 hiCy3BXhCmWswxEgOEwcjIoo3OXB/FKyYe59CWVvvEhGuz8toGT6xBwMrnjo9OC/8A
	 15VlUc5q7/upZjWu3RVit4SYYULLZYRnNkD93x7KE70zdHTqjugrPVzLFRZ1OG/IuE
	 LrHB6KNoHaoZA==
From: SJ Park <sj@kernel.org>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Brendan Higgins <brendan.higgins@linux.dev>,
	David Gow <davidgow@davidgow.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	damon@lists.linux.dev,
	kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org
Subject: Re: [PATCH 0/3] mm/damon: treat DAMOS core filters as a primary target selection method
Date: Wed,  2 Dec 2026 16:56:06 -0800
Message-ID: <20261203005606.1139214-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202151518.618069-1-sj@kernel.org>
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

On Wed,  2 Dec 2026 07:15:14 -0800 SJ Park <sj@kernel.org> wrote:

[...]
> One consequence of this change is the behavioral change of
> eligible_mem_bp DAMOS quota goal type.  It was ignoring core filters.
> This change makes it aware of core filters.  It is difficult to imagine
> real users that depend on the old behavior.  And the new behavior is
> more intuitive in my opinion.

Ravi found there are users who depend on the old behavior.  I will [1] post a
new version that keeps the old behavior for the quota goal type.

Andrew, could you please drop this series from mm.git?

[1] https://lore.kernel.org/20261203005328.1139049-1-sj@kernel.org


Thanks,
SJ

[...]
