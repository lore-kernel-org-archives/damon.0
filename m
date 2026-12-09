Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809277;
	b=DX8fKFgsNOFwBrTAXLYdJOtX2NV91NlBT2gURf/ovJTO9e7O++KrP2/3YenwhiOoRGRC
	 X1lzV8C9RYxmIBwvzSF1oc+zXmrHRkNSO6BVV6Z29QEu9GofQ7gX73tOf4seFT+exCzN+
	 45W72d+Vcoq+0qw+/3ey78xvnJYm2qAD3Sxa6hAbcldmEQQwozDXsorJi4nn3CoUPaEwO
	 GwnmCXENQGqulW1Ebt81WsgeXnW/ceoWU44qF/KrrotqJ2kw4HKoUic5ptLy6YzwRAaRz
	 qkvB+RlZCNM6ecMJ6TJntb0SrRMoiOY61i7Y2kGJUNDLhPlOZluzZja1RX1qyqu4tRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809277;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=5f4unJmf3BJoMd9k07bYWZcRfYawj0f+OVGECuhS3dc=;
	b=tz+j4ma8pBzYDuWbklSZbZgPyTb8O3kTDFyhPMmUfiq0TQrHyyd9Ugn+29XK+RXiLg40
	 3Ow+Z9OZQw5CUgf0gLYWoC81LH1oebHsT1rynPBeRRIcCY1/X0HOLGu34Wj2xOL1rX+KK
	 s/ZXPbAG4HpRcLf/d3JHRlUQmLbCzHvDyrG13LflGVB7e6FOzLtBrBeH0qDZ5G2H9sJkt
	 Qzz/noAae1XSN6Gs10eU5/CSEPZFJTpeHdTiI19vGBf3odLP3PiSdeKY+kgMj8uWEN5f6
	 YPfP5k8M+LF8TV/3PniFaDyBnxOsMANu45xeDJBR/mf6bcbKW2K04vJ0kdD6qlpClCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AAyfPR2n;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF298606A31D
	for <damon@lists.linux.dev>; Wed,  9 Dec 2026 09:41:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF298606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AAyfPR2n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=5f
	4unJmf3BJoMd9k07bYWZcRfYawj0f+OVGECuhS3dc=; b=AAyfPR2nFaaklYBCn+
	KXEB53JdX9sc4kJYmm/uo0d+aH41NEJiuc9CgxB97C9RiYH9VmSzbRFLfZzIqJnp
	7ZmJJT2toe6kSsOCw8spyz05MxmqYpdWxrhIbYrhjt3Ns5J3KlmPdL10HPVcIlHB
	PYIETdttpb1NWGXHbjWJeuLDE=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wDnb1IfIhlrCwZ7OQ--.210S2;
	Wed, 09 Dec 2026 17:40:48 +0800 (CST)
From: liujinlong176@163.com
To: sj@kernel.org
Cc: akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	liujinlong <liujinlong176@163.com>
Subject: Re: [PATCH] damon/lru_sort: fix div-by-zero from invalid active_mem_bp
Date: Wed,  9 Dec 2026 17:40:46 +0800
Message-Id: <20261209094046.878014-1-liujinlong176@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261209091543.846766-1-liujinlong176@163.com>
References: <20261209091543.846766-1-liujinlong176@163.com>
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
X-CM-TRANSID:_____wDnb1IfIhlrCwZ7OQ--.210S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjTREFAlUUUUU
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC5wCxxGsZIiDmuQAA39

From: liujinlong <liujinlong176@163.com>

Please drop this patch.

The div-by-zero panic described in the commit message cannot
actually occur.  Commit 610c4438fb66 ("mm/damon/core: error
damos_commit_quota_goal() for zero target_value") added a
zero-target_value check in the core layer, which catches the
wrapped value before it reaches damos_quota_score().

The exact same check in lru_sort.c was also intentionally reverted
by SJ Park in dd07497616f2 ("Revert "mm/damon/lru_sort: error out
for >10000 active_mem_bp"") after the core check was added.

I apologize for the noise.

