Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798220509;
	b=sggTnIrkXhnKVcxqgFTyZKFfEu/LCIe7CtAkDOnuPXHo6vuiTsbCpCiEJtrvZ+00MBIf
	 FFn0aB+wyAk8z43NBtVkyURGeT38zCI/sOGe4Am2m0Yx2wz8eWol6vDiPreI6ED00JCZ/
	 Lg3NKbJZbrvbhE+mlZoFPPP9LKndpYONzjL2bEsgnk9eHvZAI75Ib42jWmca9QrHDD4mM
	 0/65N2noyRjnm3QDhhS0B49Bl5qxbsPKLr3zrpmdnKiN+iRIPNP3odlojnn0GBtltcwgg
	 PY2belXp666QZBOCckjiagnx8z1Lcjn14Nlq5+ACfzjD/BnOiA1Mtq5YayNtKXBNhJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220509;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=g2uIPJLjc0PwzYeSAO0xlnOCtAYNx7zpoFBQAIaGNJ0=;
	b=FeGL7B1zg7UMML7kq8DWz6SqS5wA1+ss9OrW6TAKLV1F3GZiokgIjnDKJDpCs97y2d0D
	 ij6S9oVaBk4D18XXQRn/krPfBKSxopEIRCxFAYFbzm2P0smJomKCqduMscdBpIaLPnUQ5
	 V9L+xzXgjSJxot6al7CLLDmzD2V4C2tTf751XY5zYG7e39UnyQZF5LpIDsnUE+FAyFX2O
	 V4suDMcw1q5S0ZhIO17NtfmRVUAMDDBy8JacUwmpewpRXCrhGdWZ9tPv7zT3WaoKWp/ca
	 8jc9kbnQWE2DFwVG62HcKth3VL1vz8JKEVkBrkZ1fEEx1n2IRCEXaf6mBwHwFyRIENg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dSsDXo91;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA0AD606A31A;
	Fri, 25 Dec 2026 17:41:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dSsDXo91
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 982FB1F000D9;
	Fri, 25 Dec 2026 17:41:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798220508;
	bh=g2uIPJLjc0PwzYeSAO0xlnOCtAYNx7zpoFBQAIaGNJ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dSsDXo91WJzDNsNnBLTViyCBfQSKMt0BFe0IVoz7eWKAlmVPIGH+85v2aYn9UP+Dq
	 mY/YsR3tbC7mddV0oDuBObotmeHVFnXkLM7WO0pdumNYNY3Ix9sfiLhyYjHqYejmBm
	 psnvhgUB5myxcjRXZUG8MuOlAVvyP/uNzSJkpxwjMVwNn1zwRTtGbBj1dI8QSnVNCv
	 cHbgQQcrXiyIPBdjkFKZ8hsFCOEFhGLhnYgPidoqBwRhlZYjZo1GRjYKBioFOa4xnb
	 jFpjH1jt+PQp/xJnbJMO/mwD8f5aFJ8M1pQxHQNokw4atmre1vEbXclzyqCb7pXkMU
	 Caj7Yf9iWwc2g==
From: SJ Park <sj@kernel.org>
To: kernel test robot <lkp@intel.com>
Cc: SJ Park <sj@kernel.org>,
	oe-kbuild-all@lists.linux.dev,
	damon@lists.linux.dev
Subject: Re: [sj:damon-hack 204/214] Warning: mm/damon/core.c:1303 expecting prototype for damon_ctx_addr_unit(). Prototype was for damon_ctx_min_region_sz() instead
Date: Fri, 25 Dec 2026 09:41:35 -0800
Message-ID: <20261225174135.131585-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261225090034.IUgEgCuP-lkp@intel.com>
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

Hello robot,

On Fri, 25 Dec 2026 09:04:48 +0100 kernel test robot <lkp@intel.com> wrote:

> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/sj/linux.git damon-hack
> head:   4308d78201bb47e0ee68895093e1e6400b4e7344
> commit: f49b3b563cebd66884eb485c7e8b26cdd46b9e00 [204/214] mm/damon/api: add addr_unit and min_region_sz set/read helpers
> config: sh-randconfig-2003-20261225 (https://download.01.org/0day-ci/archive/20261225/20261225090034.IUgEgCuP-lkp@intel.com/config)
> compiler: sh4-linux-gcc (GCC) 11.5.0
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225090034.IUgEgCuP-lkp@intel.com/reproduce)
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261225090034.IUgEgCuP-lkp@intel.com/
> 
> All warnings (new ones prefixed by >>):
> 
> >> Warning: mm/damon/core.c:1303 expecting prototype for damon_ctx_addr_unit(). Prototype was for damon_ctx_min_region_sz() instead

Thank you for finding and sharing this issue.  I fixed it on damon-hack tree.


Thanks,
SJ

[...]
