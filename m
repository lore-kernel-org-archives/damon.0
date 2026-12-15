Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346708;
	b=Mhl5fqjeS3l09aAM1hd/Y5g0T6WOzZL2Uw2OnC/kASsRgMjh2fgc0EgHqGBLTTqgFLgL
	 OamsGUd4OuEoDb91kHfU/xoWHV6IZDz9lSHgeYSwfX8fKtCWdkpwczrQuB2wWCw5NGGr5
	 4yCZtCWDJ34IqjCsDcyebwQ2H5yqfeXE5UDz6nfmal0ZfkOE3BAkIn7IPU7xlfEcmN4Zu
	 WZcVE5n1IqGqwea1HuTnHEF5jiuycXMlRwzf3+mOCEIxYsGWQGdex2HNpfFw9nOb0QTbl
	 WPbH3Fc4Y4B3AkmVpauZZL0USzf0GGgFIwiaIN6k7hJFwKsNE1mpm+7B+1U6WJBCK2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346708;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=aIpFqqYkoYs6BIX5i98WHCvdv/N1kiVeP0BIb8lVMZc=;
	b=HDpY2TIQSESegi1STthnGxMsQIPvBQzRgn8vE4nRFU5Uek6dXIE4toeWswKh0bMIfuTb
	 oUdabsE9NrEJbvTP19JRl88hv3zw0yOijOOyQv7Vc6b2nsfp4VTXlLHtvzcY5y6LQGhOO
	 3EH3mxFd350Fe8a4QHewwQHhxo7VvtMwWUKeTvnb+NAOKhWi5+S2BV65Hmn+gSQ1sHPXu
	 agI4UrunJU4OUXX22Co+rb7rng/KI/yVphKQsJWFTCFQa29PP9JKoVT9mh2zGRTbV3GVf
	 wY2rtNy6zU63qIL1Ylqno3zAFm6qFqFrgrWsk+ymLzMvwcLLyRV9aA7l2ii0nSQZMDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oPj1n4xn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F655606A32C;
	Tue, 15 Dec 2026 14:58:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oPj1n4xn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DCD11F01566;
	Tue, 15 Dec 2026 14:58:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797346708;
	bh=aIpFqqYkoYs6BIX5i98WHCvdv/N1kiVeP0BIb8lVMZc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oPj1n4xnV/8rXzTiL3/dxdMMlT0TKBIfbkHKGOtq277aqjxQBXmoV6Tta3xLuU/pc
	 fld6sZueDLSOKqxBk+SwkrT/qh0U+Be81RI8YMVjyvAzkdQz1SHLJMeFTII0K+PBBw
	 eSP/9N0EBO9DyI90YztGXBuz/JSkk+QcSfTI++IOxjl4r9Z1mjPMuRbqFEst8naByV
	 SHI/+Vo+vGPIs36MJ9xjGEKoc7PnELMxMTDGdUhhdKoBAww8qSd7ZRt21ptmTD8NmK
	 0t2Fb6DXnbFH2E9v25nAYghuRhGk+tzW5YUsnwO2ayWPRNUTDuBKV5PFjik7ZGl1xK
	 y+NneQ7GPCyOg==
From: SJ Park <sj@kernel.org>
To: Enze Li <lienze@kylinos.cn>
Cc: SJ Park <sj@kernel.org>,
	shuah@kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH] selftests/damon: skip drgn-dependent tests when drgn is missing
Date: Tue, 15 Dec 2026 06:58:20 -0800
Message-ID: <20261215145821.84722-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215090246.686895-1-lienze@kylinos.cn>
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

On Tue, 15 Dec 2026 17:02:46 +0800 Enze Li <lienze@kylinos.cn> wrote:

> Both sysfs.py and sysfs_no_op_commit_break.py call drgn to dump DAMON
> status.  When drgn is not installed, they exit with 1, making the
> selftest suite report a failure for a missing dependency.
> 
> An unready test environment does not mean DAMON is broken, so these
> tests should skip rather than fail.

I agree it is better to skip.

> 
> Move the 'which drgn' check open-coded in both dump_damon_status_dict()
> helpers into drgn_available() in _damon_sysfs.py, and call it from both
> tests before the dump.

Why move the code?  It seems an unnecessary big change to me.  Can't we just
skip instead of failing for any drgn execution failures?


Thanks,
SJ

[...]
