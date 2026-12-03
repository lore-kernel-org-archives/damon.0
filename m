Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313150;
	b=bG2bZljQ2+WkQXikPyosbGrGn292R8MK9vOVCLUwd5ha0zm0NOZHoulTbtFaCONXMRlD
	 yCWgdXhzt3p0nF2w6AEetYoFid/M2KvIvWxQGdghstjBf5tq7VpjPBrnGmumfPDOXWiFK
	 QJWeJx0GNEAI28kDWpjb7w5BzqsrsVDXz+6IB4TQmi0Ku1WZfrFUhuJLwWXnBEuIGWwxJ
	 eS4D41OMMKjNpCuV+wYwSEQv/90IujnQAKy/P09zJZooW7ZXv25Q2SwIAhP/3VYAKfX9v
	 fF7JSBWqgE32nvmU2lLlmAKZ89IF33cAnjp71OhP/RDjHb502fxcFP6Q1IGQ8GgCypQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313150;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=hAxA1UZTA89avT+yBVsfolVlQ47D3ywtQrsbv5EwChg=;
	b=L3cSPSlgazCQnJrPCJWxDhGlZ6dTFfdZQ88+flwy5QUvwq2xkW+JJgCghJwf0MhGEfxu
	 bBHmQrYp1/zv867pqa1uJQi8o0cqbjm5yI1CgrZz8zHWtOQHTEGg4T+i2+l7H5Seta/dM
	 JvTg/eyRrC5TfAExevpne9C3VFIjw1ouiGdZtpT/UM61zfCPLw6q9iZLHZSKbK6vZw6IC
	 4z2zMTV6f6N7LzWfzP7pMDGZ2oL85B9/j93Jt7Nd1eWZWQvpWRxRw+6QpzSiOP/2UbtVs
	 H2vfEV9boBq3xaEPNfQt+Ag+Is4wpNaTTARIpHbUjVLbfdhm1lbK2XJWXSDsdjry8Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="W48ygfr/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE4B7606A322
	for <damon@lists.linux.dev>; Thu,  3 Dec 2026 15:52:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W48ygfr/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7FCB1F000C1;
	Thu,  3 Dec 2026 15:52:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796313149;
	bh=hAxA1UZTA89avT+yBVsfolVlQ47D3ywtQrsbv5EwChg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W48ygfr/HQ4MYAasxOwYsOxWNR+zLgj2nklS+hcbT062XZhnjkB5V6pzjeNnZHAt5
	 jBzVZmly9mcSqGhy2TeQqD87kWt9+HDS3gWhdTEOVw2r87cS26CayOma8xrhyvRpjN
	 0pvudutEJxuN/tR7xizvpEXufBV1SB4YZJ2MQlEnNOOfLNS6nuFM6c/OoHTwXmGvjN
	 nAHuBo4PQSPISDNJAzdV+34QEE++CYwnezGSwBdYGsbGkwordee1YsOUKV5laTYWyY
	 YZWu7wRqsHXguKUCH2RYEQ3l+q0NPIpP7RmXMTuOxwJLbFlSoFQMCxHYoiXXETQneM
	 3hwtahBb02/kg==
Message-ID: <sashiko-outbox-248154@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] mm/damon: cleanup memcg_path_leak selftest and fix
 DAMON_RECLAIM age_ms
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>
Cc: damon@lists.linux.dev
In-Reply-To: <20261203153215.733163-1-sj@kernel.org>
References: <20261203153215.733163-1-sj@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 15:52:28 +0000
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203153215.7331=
63-1-sj@kernel.org
