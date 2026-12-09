Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827803;
	b=JGiIRBkOBFjC6cX+/l9jJ9kFLbnZAibvo5QuRqJZT5F9QkNrP42+GNdkJVr/pcv/KkB+
	 tiidE2JlukYDglgSwVjQ23DRBegtY2xe413+4D8kQjyCos6ZoWS5hcLb05FPsZ+5AGSmK
	 dJz+rpW47Gt1yP1kK2J10nj0lEsix/gYETFXlXPKrgxYUYS/zR83JLoC17T4ODYvkUgaE
	 820YDlPv8k4RH2T7wtCQ/zGNSD8AvdrVn76b+HWPlljg4bXnLtuxMKej8dMRBx90BI6Kt
	 2UCNpxujq0t0UNvjqx2OBIdxjQgf958a32rlwJyeLy4toZcRNyt+q69ahKaO9ET/t1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=68yGyJPyhenEaVHM9nn7ZWEuR2B9p+9vsH3WbvI9UAo=;
	b=EgVigi/I4bhv4tz6sSI1KXG70WW6O8A3SStpTHKldIw+bazyvhM6D+4W5MwJSQtnt/1t
	 umjVNYEr4Le8Wa+b3Zk6UZMR6PXsEc54JodxpXmsSdTq6m8Cfu0/ql5rjU23wrWKrfMqC
	 R+kYK6cdR0YgfD9M/46oWac/FN0u103QuorkPmG1bCqEvYtKr/OYje+2UzXD6jFZF/AI+
	 YrCIlblGauOSdD09TnPZEYMq7Ps5YYkH4hMyLzGhtx04xSDLsyBHosUl+LHRGOqFZbLKp
	 QM/coJDqS0oDLgxbpCVjEJlSozflrwRtSW+WcH3G9mnXd121TLJGd2ZYdl3oMrZdU4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GI5sm33/";
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9A37606A32D
	for <damon@lists.linux.dev>; Wed,  9 Dec 2026 14:50:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9A37606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GI5sm33/
Received: by mail-pj2-f6.google.com with SMTP id d9443c01a7336-2f0a42f6d3aso3349255ad.0
        for <damon@lists.linux.dev>; Wed, 09 Dec 2026 06:50:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827802; x=1797432602; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=68yGyJPyhenEaVHM9nn7ZWEuR2B9p+9vsH3WbvI9UAo=;
        b=GI5sm33/e5WXG8ZV/0fQedhDaoRw3GEK5Mj5+VGEWtYMUzM21sxH/Io9oi+WIodOfc
         T7YlsOih0AI/p/Deyry+/ofrv6MzZmKjDrEqZqgVL4wmSa7cj/c1UcGZCoKgXWstGGEa
         XVBlIv3RjQDq2s65wGHXBLi6msdFG4B75jfMkTwY6xPpqC0OmeokE7KLF3SQDrQedlrG
         jUq8/gwgqIVPATXIXIIyrPIugEpZ63TezxikXk3Y+r0c3QdCJqkULaTWZLUPe/WfZt+W
         Ld051xvKxnbnFBQK9FYu7BzOpttlbEl0YDdseVx8Y2FvOJNsnM2X/mDiZg5pa/iq1R7q
         jJGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827802; x=1797432602;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=68yGyJPyhenEaVHM9nn7ZWEuR2B9p+9vsH3WbvI9UAo=;
        b=IA1M1E+Yv2NTkxELd4f1xVyH/3dD2wkVoeukERG8E0izt3QOPVQltLNSpjgp5iRo0C
         3WAaWBpbHskR1pJhw6yJ39LEeaC0OaOmdZ0/9hOFabQ0w7yhi/3zO8ZWAge8qXV38PZ3
         llhaBYRkkuoE45PSDR9Pjl1U9orFHIfV1lT232vOg8xsMGHtQSB2jlBAF/w3uQuEvlOL
         PS9WXMcQRJP1VE3108jR1fY6nt+esHQ3+HgmnAYLgSAyAC15hETLlsKwN3Xt6/+jsvzI
         4Uo8amEOIEZUpSqu9yyhITll52L5aPGnSzDSVx1mazSggnrJ/dalYSZ5qRa0+O9dWUv4
         piTg==
X-Forwarded-Encrypted: i=1; AL+hErE/L5/Ar/HoMdtijLo/Pdkcs1SNndzgpfdNxqjvpjyElVruWH/HAKjyFwVPKibG0WBSLHWAfg==@lists.linux.dev
X-Gm-Message-State: AB4q+uER1721wh8A05PZPrudGVncqO26IVy+ZAa1Zk8AxtYlkk89O80G
	By/+IY5kKLWilC0RZbtUT8N+rqU/b4iACeX5y0DDso52DWFtXBpFtXW+Tr1tiPf1
X-Gm-Gg: AZFdTZch9ng8Y6r6/wboZAUyoxLopCdDIASEOmdqo3aG1n1B/GWe6rjo7MzssCXJsxA
	rLb9N2WgM+S0dHlHEVB616t51CXm8cu3chHbt5cEC11cCjdRN/i9a3h0E9riTW9fZnU/V7frcFJ
	T0YAK1EyXMnZagzGH05wQ2thoWoN01QDojdkaV0546E1fIoOE7asFDg3tnk76Uscs9ZQJgDb0sJ
	n/qzl2D4dUxfqFITZZlG2TnZQDHiQePCyif5gVzvmrQRVXsFv92e8MGsFqwApko1Lv6paaD4hni
	hHHR47UcKbfpWA7t4KUydGSH7CMWKclM3/mo17BMIEm6EOrWAkSD9t+lgcAGMVZddpf3C1gCL5c
	F6PLqOfdbj3m4ABZN8mO4Vgm56EMOgY1mgVMADWHdXncm5L5FSok5Uz0owoHknHGqLvIN97prOH
	dFsXV7ayX780M7/PF0u9SIPnhLrljd8xtZfUPDfcg5SHNQYErotCpgvorY6oXe+8HCjk9E3MbXs
	5yLjN09FCNZf3RhlgEJrsO3cqDSNo7I8/gj3v/nETRySknLpi4Yx3hFiO0dgPwYYNM7G8TQpHf8
	b9GJMstY2zTivc726StiCeSOY6I+MpwqG5obf0X3F7WsleKG1mi3hMngY5/1wcY+kWqDRPDW85k
	AS0ONa+JntgxkiEiU1Aif1ITRotgCzaaFFIwWIDENb5mamTTGhh6knOvfPm+sZZh4zeMNx1Szld
	03eNP98oA=
X-Received: by 2002:a17:90b:3808:b0:3b5:6bbc:43c3 with SMTP id 98e67ed59e1d1-3b86f33bba7mr3512209a91.45.1796827801910;
        Wed, 09 Dec 2026 06:50:01 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b873219314sm1597796a91.4.2026.12.09.06.49.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:50:01 -0800 (PST)
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] mm/damon/core: fix typo and grammar in
 damos_apply_target() comment
From: Aveline Noir <jm5905938@gmail.com>
Date: Thu, 10 Dec 2026 01:47:02 +1100
Message-Id: <179682762257.6.12269138391181393074.b4-reply@b4>
To: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 linux-mm@kvack.org, sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev, 
 SJ Park <sj@kernel.org>
In-Reply-To: <20261209-damon-typos-v1-1-af6579947c78@gmail.com>
References: <20261209-damon-typos-v1-1-af6579947c78@gmail.com>
X-Mailer: b4 0.16.0

Hi Guilherme,

On Wed, 09 Dec 2026 14:37:44 +0000 Guilherme Pinto Barros wrote:

> The comment in damos_apply_target() that follows the
> damon_do_apply_schemes() call misspells the function name as
> "damon_do_apply_scheems()". Fix the spelling.
>
> The same comment also reads "and not violating", which does not match
> the preceding "doesn't lose". Reword it to "and doesn't violate".

LGTM, thanks.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
