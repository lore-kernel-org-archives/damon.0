Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003841;
	b=KoHRYlJ3x0Ny+BbDCpanni/Vs1Vh+lzFB+NKiHD3e3mUbDK3RnRLu5DbgGRDlWQerSHv
	 UszThe3RPzm9+PQFd5+HOyTP8f51IXpm8iOVjxqgdc1b27HmkmS/IctTqi2J7xBSOZyRV
	 lhXjND02A8gIgi1P5Rj5PK01zIdFzTFTKXO7fqlZByrEn4HW8DIFEJtOod/b7dzgBZXsC
	 s5DxYy2qs7Gc89pHLQG065EdbARQX+aPtXi+DWi4msM3CXZppdxq04ZAerWxvhdA2pcQx
	 GH27524Y3Ea0mI0EXCL8s9EYYaGLj5za9bGqLq+aTaWsaKzIq9hhRhtbOMsHSLA9G2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003841;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lB47WfL4tisONQiYFSg2edI6kc1VXCZuuvdmNfx49xk=;
	b=tzhlEWv+WwYzlyMdo1vN4knAKSIwKDR0GyWMRsMfDGXamNFEbawOQuaH68NWKSuOroNs
	 YGf6XKpwWe2E1JvRIPvQM8EWNJ7BU6lMdr/avbOnddWRIqQTmMFF9Ar6/6wNqRaVDw0mL
	 3jc7g8S677BWcDShtsJdkh2HaSvbWruNPINRuc0/5mXOh3k4tF+BqmDXABafcYcxKP3Mq
	 YZpX7tx3zBJRT0+CLUU6cfiPzv80Rx4II1QrM0PeZSmYJsYoDKUl9TchnFSRx3gQ3Z0pp
	 1BAfNfC6vS7pZDSELFSoeVs7CgS7XtUVK550x169rPdEgUGnTF603hhZaI6kftdW6+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="I8+7n/VW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE6A1606A31A
	for <damon@lists.linux.dev>; Fri, 11 Dec 2026 15:44:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I8+7n/VW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A2221F01562;
	Fri, 11 Dec 2026 15:44:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003841;
	bh=lB47WfL4tisONQiYFSg2edI6kc1VXCZuuvdmNfx49xk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I8+7n/VWgVDrJCnUn218qWvgDN3k1CtHZpoexuaikIFtRf8xXgR3npqSxIigknhqk
	 I4GlQJz+zDeRkFtFviAwMrz8WexZBCgrlpf1ighmprPXP3qxTWRPyKnDd5cFw18z/t
	 hmcqqd74sCmkWNa7BnQr1nvPWq+BP74zVvfBhfyWfyvbDN/Fml8C/aVZFu17yRrWlp
	 skGT48tN3Tda8aIEwfLd+FtILs07a0NQ6u9QmxM1El2Dm0DMe2LlJNZwqCcZb1OBOg
	 QQKQHDA2H21ZgGA8Bd3h6YFjYScyqYuwE9/auFO0TQvs7ZNDHiB7wvtCTbF3pLZ6sU
	 SQa7qU8eIVTIw==
From: SJ Park <sj@kernel.org>
To: liujinlong176@163.com
Cc: SJ Park <sj@kernel.org>,
	Enze Li <enze.li@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH v2 0/2] damon/core: fix 32-bit overflow in monitoring calculations
Date: Fri, 11 Dec 2026 07:43:53 -0800
Message-ID: <20261211154354.25660-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211032853.2078847-1-liujinlong176@163.com>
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

On Fri, 11 Dec 2026 11:28:53 +0800 liujinlong176@163.com wrote:

> Hi Enze,
> 
> Thanks.  I rebased the series on the latest mm-new and reposted it as v3,
> with the fixes split into one patch per overflow:
> 
> https://lore.kernel.org/all/20261211030914.2026084-1-liujinlong176@163.com/
> 
> The region merge fix now follows the damon_for_each_probe() loop.

From the next time, please do not post a new version before ensuring the
discussions on the previous version is completed.  Reply to all comments and
give people time to add more comments if they have.


Thanks,
SJ

[...]
