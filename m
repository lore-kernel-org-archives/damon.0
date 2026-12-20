Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797804027;
	b=udXU1nDcRXsPFCT6hVVs5aFSiVlrGPtL/vZyqPK0dpSMvhKI0OqXteif6HQzCujH/X1T
	 +r/7fASNkfIEKTlVStrniX3OiFlEGtJRemaEQQti6T0kYE5+eSfIS0rNfeeaWmeTAy/7G
	 VG2BREYLJ7OCMIvnhZVaKD55+/I5SlgPnqmqd8bMx9ElWrCqNMn943VBbnBiuEGh4llfJ
	 Y7pMoV5eCuoQ1ObkRODcGiMiZnPCCdj4Er7izck0UXHVDkvvUTkXoaep73rgQl/wJxFyW
	 pHEAX0hh3z0U2PzNfn4YCEH09kD0wgQFWaJ5YuYuXFeb8fhBM5vESfiF4Z3WXrzk6ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797804027;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hAdpocqREBWzQxK08shBoMgDAmnV5eeunwtsNSJBH1A=;
	b=Y1speDr9vPUIqm3WFIOpoAiQXt+C733UBZdNnhokUTs2mGEwgV5FRxsB4avtjRTcY5LI
	 hIf413lf4+c+Wd2U99fVaco9gqk5mt3EA7z+R03zP2UPldD1sSZ+/4qRBk45lbebYut0z
	 K3m1gQiJiSfyLjkDGXJzKvxH3gKVgjB+L0efttTslYdhfO/Lycbe7H6wudSY5OXVeXMxS
	 Qy/d1cuS103DLrxNnD0jLDW6QqeyAACKIIose63bAoZ8591F+aCtHwMTXn/1rjzzSKIPn
	 NMBnMKE2uHXcdXhu3RYFFNfJFLOQVm+lbswC379aUkaPHHaCske5NC5TktnTsUBZhAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cxpxDunI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E10A1606A31A;
	Sun, 20 Dec 2026 22:00:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cxpxDunI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4303F1F000DA;
	Sun, 20 Dec 2026 22:00:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797804026;
	bh=hAdpocqREBWzQxK08shBoMgDAmnV5eeunwtsNSJBH1A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cxpxDunIOzjybWi7d5ofXlQW2Uqt0Ath3gdPkTwJUz4CnhjtLQzVwrwoVBvPIspfj
	 U7enVTL/NPhGO7arRTlzh/RhiPP/nRNGmyBrX47fC3k/fDXSigRRxQeX/z8JMXIgty
	 BnRNO+CVMJSPLX0CcPTK22DrPJJVrPXLRnvZBXUB9h9o18x1JRKFsNwyh9s2tO40Eh
	 3hqbVRGgtYQO2pvrmR0c8YROGL1j0eZxjEtwGnExeaJcMvrW6/M61VovG/bYmr0mHV
	 KLa+u0HFjbFejB21xIbxtnMSyC1C1sYeWxw3eeQ+bjWBG8wAYz3j4gBJ+MFCkqol1L
	 KPqPUmbAuEwpA==
From: SJ Park <sj@kernel.org>
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v3 1/2] mm/damon: factor report queue helpers behind an explicit queue argument
Date: Sun, 20 Dec 2026 14:00:18 -0800
Message-ID: <20261220220019.111504-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220193713.65239-2-ravis.opensrc@gmail.com>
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

On Sun, 20 Dec 2026 11:37:12 -0800 Ravi Jonnalagadda <ravis.opensrc@gmail.com> wrote:

> Report submission and lookup operate directly on the global
> damon_report_queue instance.  Unit tests need to exercise queue
> ordering and wraparound without disturbing active producers.
> 
> Extract damon_submit_report_to() and damon_report_exist_in()
> helpers that accept a struct damon_report_queue pointer.  Keep
> the public functions as wrappers around the global queue without
> changing submission or lookup behavior.

Looks good to me.

> 
> Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>

Reviewed-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]
