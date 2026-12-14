Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272739;
	b=fINmGcYChb4BdRUwl3xJycZYoUK9tmW7AY25cJ1kKDrht4w6KSlBotK16oHhrL8sewxn
	 LOGq2trBr4TqQCHRm44zttRtrmuqNouC7OrZNeMqAQDuH/Rjk/YfslZUai9ZKvTOFKIpy
	 xgg3xkN2t6UmQmkxA7bwcDto3659vNVasb1wK/IuKk4wIkvn6GIqHc186h8h7cl0zVyeP
	 qPMYbByvTbI5qZZNfr8fKbagzmGDtXl5PTW5faMVU8tvlMUHx8zp+Er5MJ+7IcShLf8xF
	 dWDWsjx9ALe3QD4kD/nF6BpLwZZ6YxWsFIufKqVpAv8j52bTCuN0IzDNqTqrI2ktXTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=Ts44MILiDXc6VjfuYyU64zXDNNcF1qTn3Fr94xAkjMk=;
	b=hfyN+Vlo22lQzeg8Tkxo3ye0yM+ddG1ykn3i4Efq5r4Vz777693Grm8JFzEb5D8aku1+
	 q0By7vNBAdojhpoEF+/5ugbdjaVpv/ZdpEmy9DeIc66756u03t9W9TDTI3nZxT1pY5AMQ
	 SGX9UFcTH9jfeb4whxCxAv/PaJZfilqwBDWQENo/e/H568CB+cZErEfDcRgpbleBJ20so
	 z6pmYMbFKUgiCNUEmbY+bMFtb1KZdfAso9PudA77Nyk2ViMpidLnBKaShAJYJEVXuDgjT
	 Z/EP2zhpwktmOj0pA1I185E4sXBsV6fyP2712SyLSBNg2IJ0ltaCuCSb91kmCRyEnRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGZpPFvV;
	arc=none smtp.remote-ip=74.125.227.129
Received: from mail-pj2-f1.google.com (mail-pj2-f1.google.com [74.125.227.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7C2D606A334
	for <damon@lists.linux.dev>; Mon, 14 Dec 2026 18:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7C2D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGZpPFvV
Received: by mail-pj2-f1.google.com with SMTP id d9443c01a7336-2f1a3901066so15122035ad.1
        for <damon@lists.linux.dev>; Mon, 14 Dec 2026 10:25:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272738; x=1797877538; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ts44MILiDXc6VjfuYyU64zXDNNcF1qTn3Fr94xAkjMk=;
        b=JGZpPFvVHnvHbLySppFY8sVK46e5og/w9dAFMAokQ4aduIVIvPAKntZpGyDTHyx8su
         Ft2O3dd9TYR2CNevxhOClJAZgSOK20Vgkqf69pnOEBLKOcLpNW1FOfoT5Bo84lTbtp5T
         SORpegjaBPa5KJgFxVHjDqCu1AFmM/jEQKYnuV9iycbzukUZk6+UKaKBlQphPLGv/gBu
         ra2RJluhnoPTWTHZ01bQx+95FanhNFXF5kFNdqwBmRPDn7ljB7aEtfW+yMH6VIfxvg48
         wlbMZr0qHBpZmb9IRd03i1pn9ICylGgSW848/uQW9L+QfG3y4bANOXi3OFinT9EB3Wrm
         n25g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272738; x=1797877538;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ts44MILiDXc6VjfuYyU64zXDNNcF1qTn3Fr94xAkjMk=;
        b=oC6EF92z5waWJTwj37FA/Eq2R6q+BmzsGw7jLxtn78q2p0o2aPBiUW/VajT6eNDPv/
         2V9qz1tzEW9U7istHMkY7EjafggQrq0F3yjA9xi98QuvjGPuIIDhCDHDcczYeeVQT6OT
         XPP0raiVL+feCMXijkOxnAMqbYFqIaYVVYQGybOSX+B30rMpMFvsGJ+s0rRbx6t/QUa9
         uG9n/+rHTxC5cHDKT4a1clvzEghSyj/wqbOAicwC+q54KHHdiLGsJrN7EXBpk9bB2t6i
         cnarFMzUtKaniaOtpMZnZ2af+uLmV+wdPKqJaYRaSccdCONyMAS4TDI+7sA7rFrWRNp4
         JJ1w==
X-Forwarded-Encrypted: i=1; AL+hErFhkwkASk59qTZZ/eiWxtsrHYz2fo7I4NLmWkdYSOBc0Mq9z2fOKFV4G0w7wUXkGwbW7+rIgw==@lists.linux.dev
X-Gm-Message-State: APuU4Z8UFfxRVpcNrwB3GRm018TCjf1B8xWY9DljW01MVxj2UsrhO50j
	1eexcLq5mnIOMtUGmJRT7+JujfeYrtzxabw0Cekgp4QD/5kqkXtiKTbH
X-Gm-Gg: AZFdTZdoFwHOyL+F5yaCx1L9VXPiCvJIsll37ANRJk9V5WRDYa8rBINffsFOVJKsi6J
	pYS9uL/9ZO9tAoCni899BUsRYin0UIqclgEax4y4ItUibLuSINCBvjZ3apneKEXdrW/1FkRIjsP
	wmc313YO6mdjwSA33c3xLAfmSnhNET9o/Lh2Ba0xTxpXpBA+xcbrNzTRTIiHC4eUTAZKphRtpkV
	qjapS/RO0+MMdU6afxpWMDeltUUioEFIC2gBt4wcVhvTLRjXD+pGdwDLve2lNm607LJjvarY2lD
	ui45yplACn1LbWUOp+RSYkXdgrUJlbDAQy+tP9Gh+Cp78JIuhaNZT0nTFhCl2B6Ppf+RN4fWO8k
	9EeQ5lkxlfFe6b301fCV6rjm2D8Jihhu2FoWfTLsu5QYPSz7MMi4j828XW2bArxP1tTrcBi/mkJ
	8Nn6LDrTCpjOTx8EFM3V9QI64A99LvWkNexIBbc9l0YM+ije7BJas3fhglODqwMN23zijhRWTTR
	Pe89X63GjI+BH4Fuxjq82CRv5+mMrPkYDz9f4qgGyDjCD811C6w92Ex4EA9R5HaqTDKwOeV5h1x
	0YXmShJrvcNUqM2x6uMqGeoKmVot/vVxWei++RMjlHSTcmFsSCSyY+V3IWsHsyeXLBDoY9pRVSk
	gkS099/1XA8NvKSEbCG0yWllF1RMkyfeN6lgmDJXRWOvCmztN+jjMLFrvL2ejgo++I1S0ig8mZ5
	piJV7d2Qg=
X-Received: by 2002:a05:6a20:7f83:b0:3fb:3d85:ef60 with SMTP id adf61e73a8af0-4234201a43bmr6215058637.60.1797272738228;
        Mon, 14 Dec 2026 10:25:38 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.25.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:25:37 -0800 (PST)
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
Subject: Re: [PATCH v4 1/5] mm/damon/core: fix 32-bit overflow in age
 conversion
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:06 +1100
Message-Id: <179727156699.69.16769554553317040833.b4-reply@b4>
To: liujinlong176@163.com
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Enze Li <enze.li@linux.dev>, linux-mm@kvack.org, 
 liujinlong <liujinlong@kylinos.cn>, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, SeongJae Park <sj@kernel.org>
In-Reply-To: <20261214081643.3788770-2-liujinlong176@163.com>
References: <20261214081643.3788770-1-liujinlong176@163.com>
 <20261214081643.3788770-2-liujinlong176@163.com>
X-Mailer: b4 0.16.0

Hi liujinlong,

On Mon, 14 Dec 2026 16:16:39 +0800 liujinlong176@163.com wrote:

> Multiply in u64 and use div64_u64() for the division, which avoids the
> 32-bit __udivdi3 helper.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
