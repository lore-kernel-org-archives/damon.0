Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796867795;
	b=VJvr9mqxhpZBN8Y6diiOSwSI8MiwXwMlu+jN8m1dnTUu97ks/7RN45v2qYzO3TVeMgBW
	 Vl7z8QDHJlHvBxlZDDzD+8WgWl7uMYU8/jSVcs7kHNaBqNEXPXABENwmV5fFzxov0AQHV
	 Ss9iPJnCaXb5PYwy5Q2yYSo/qg4rkak60If5N1JAr5w3fSluJx2lOXw7PB/rzKSOcftmi
	 X7tEuff18+hPHAbW0DEBxZAERWBRuc+s3l8c++yk/76jaM+QZ9C8OGZPLItM0b+hIxBhW
	 7oaiDGu2K89rz9yaRICWqmEeps9xSONEGzV8g0y89yucw/aM90mPp7LUkvHiQNFyMpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867795;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=ehQQwh6e1iRNTyAcZlKU1y8TKziJ4ljylHL8Y1pma1M=;
	b=OTf75Lss53vm9cF6SHPLk6N6hWQ9AMfpOtZnkTDeU6JmLxDed4YZkem5yCpO65iPQN5G
	 qR75+yA3qliMGcBYHUpKIGaoQMFa/dyUhQoZuvqTFvNfOfdy9DOXgAoeBf26eu69gA27L
	 JA6je5t7nvNnVB3hcrC2IV6i25osvtBjaaMyGDQEIMlHH0A0FoCTgasR/3NjO10cp2hXT
	 pE5kfdVPXUBs46PKR0X1pjRhrwB4SuDBXCVkbppdDCApqQ6CBO+XSdCBADbUVY3gE0fNk
	 blL7uWp/ZXpxm6P3jmbbqEfUAflqeADM51yKWtN/KQBuuusC18+bhoj6xKofu+6edDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="H/r7fqA7";
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EF08606A323
	for <damon@lists.linux.dev>; Thu, 10 Dec 2026 01:56:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EF08606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=H/r7fqA7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=eh
	QQwh6e1iRNTyAcZlKU1y8TKziJ4ljylHL8Y1pma1M=; b=H/r7fqA7o+3dw7CA2L
	V55O1FnkaufGxF9NhUgOkHRF6kz+ZUm3TFSVijIqmUqesBcCTqK9E0tk7UgSICDy
	BmMc36NmnV4NAxjXc4qFGUCSEzi52Xedn14+DRXxzOaot6v032TrCccile2n15aa
	8AWQhEVsmq+1Nl2cAZ0EvYvj4=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3fyK0BhprxhWCNw--.59629S2;
	Thu, 10 Dec 2026 09:56:06 +0800 (CST)
From: liujinlong176@163.com
To: sj@kernel.org
Cc: akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	liujinlong <liujinlong@kylinos.cn>
Subject: [PATCH 0/2] damon/core: fix 32-bit overflow in monitoring calculations
Date: Thu, 10 Dec 2026 09:56:02 +0800
Message-Id: <20261210015604.1486685-1-liujinlong176@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wD3fyK0BhprxhWCNw--.59629S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Gw4fGr1ktr1rKw43Gr48WFg_yoWfCFc_ua
	4ktF98K3WkZFyaqFZF9r17Ary8ZayUZFyfua48Wr9rZ3s0ywnxur4kArWSvF1xXFs8AF43
	J3WYvFySvwnYgjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU8Hq2tUUUUU==
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC6BYQI2saBrbvIQAA3C

From: liujinlong <liujinlong@kylinos.cn>

Several monitoring calculations in mm/damon/core.c multiply values
in unsigned long, which is 32 bits on 32-bit architectures.  The
products overflow under normal operating conditions with default
parameters, producing incorrect results for region age tracking,
interval auto-tuning, and region merge weighted averages.

Patch 1 fixes damon_age_for_new_attrs() and damon_get_intervals_score().
Patch 2 fixes damon_merge_two_regions().

These are independent fixes but address the same class of 32-bit
overflow.  The fixes follow the same div64_u64 pattern used in earlier
DAMON 32-bit overflow fixes.

liujinlong (2):
  damon/core: fix 32-bit overflow in age and intervals score
  damon/core: fix 32-bit overflow in region merge

 mm/damon/core.c | 23 +++++++++++++----------
 1 file changed, 13 insertions(+), 10 deletions(-)

-- 
2.25.1

