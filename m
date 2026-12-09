Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796798463;
	b=O65/Y8+xuDYxP2pQwoQ1Uu1cWtPSeE4E2MN4PvWR5Vlz4rcMvVq3dCc4Yk5Gw42AX5qI
	 xis3nnHvg5IR+pf2MOXjK0vObFcNj5MSpaXdLjvShjf06tyOyY7udQbktaYetulghBQdS
	 DWVU9dSDxEbXZxLRCGiEOHCGPyW/YcvleTmKGwlS0o6iJKqv4fdcXJuk/bBW2MdvVAB3B
	 /ImG6NI5M+ow6ER5Anoao1FrJCnB/ur0jmgPVXQNwTDxpyMc6X6bnn+Z34ELzO71rG0k/
	 CqBzRJ5c+D7t6N69lkKmq53MiEp+ZULDZ8erxeswd79PEqfL6tygEeNmeqiZNmM+fIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=CvwLru2ONil82Fp93LxytTe4KSe/+Tr890au0BeN19w=;
	b=4mjKFSvwac7dA2z36cZpEnlEmTc7uJiOItaKMWaf5NSjP01mPiqmNFkpUk7G/ahOTDKX
	 1xApkicf7ymB91ke2drVbwolW64a0VlbuRCMn7ICE6ACMNYNnLewCNQaQ3m39GyzgMsRV
	 pJVTTRpIAIeL5kHYdjf33h5ryabRmViZnctJhSami9phmSib8nKpNmvJaGjE2c2w2g3rW
	 opkGKF0aTOSDQv3VLWnHZk/up8Y0aFPDx5p5D3YWgri7WT5nl5Dh6OoBkaC6dIQ50eLxS
	 uPBhQ67XHpX1b+IR57GcpnsrZEllH/52S25W/FPcuropE6J8kjC3jleYGpCKlg3HnZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vf6uTEUG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.133
Received: from mail-oo2-f5.google.com (mail-oo2-f5.google.com [74.125.231.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9124B606A32D
	for <damon@lists.linux.dev>; Wed,  9 Dec 2026 06:41:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9124B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vf6uTEUG
Received: by mail-oo2-f5.google.com with SMTP id 46e09a7af769-8643cc4b31cso216148a34.0
        for <damon@lists.linux.dev>; Tue, 08 Dec 2026 22:41:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796798462; cv=none;
        d=google.com; s=arc-20260327;
        b=RgUQnkOEFkDbO5V1Z15CGbpMaLhOBKBZcYUL41NE+GjTARkw/eb+nB1SQxsHaMP/Vi
         q6TKm+J2GeAkXbjeurdL2aP55qCcG6d6LMyrbdZ2NSVJWCDo4WGW90vOJq9+pujjDjwi
         9grgc7KLNAe/DUFsTuigz/DYVMLP9BCcx4Qm9f8WKyGfFfsC5hVLElBtx9zoLBXTJJUq
         enEK6IwZV/ZuCQaCQqejHbNvuP+RYF2Fb1YZldkKch31ACpFGFF4Do8nogcEb/zIaW0B
         Ki4raoh/1UhedpColnIGFneix222fn1BBmUg5ZeCvjSmfuDh2XWZ3dczCwOERgknlfY9
         Wrzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=CvwLru2ONil82Fp93LxytTe4KSe/+Tr890au0BeN19w=;
        fh=+w69pijY9fkoM9zYmYUOhN2pVGcsOYbgF69Ij2CYA0I=;
        b=ZIOIS9rmEqnVzzex9btXfSGVhKpN4wm87xT/C1H0pu1GXk5d3F/Ylvc/SRTeVVOu2s
         UqwrKY0dVtD5n3ygZQpXNGpFI7tJekFyKGvIq2ZV22j34GIU3lDJtxzGFM0tmHg2Rucq
         1Xnc//eMSb65+ZXvOy9LUJZ3tAGH5yZSpS9ypIvecEzNjWwWFU9YUT6wR+oCQ6WX4TpY
         xBaRtCNE/F3h/88EkSIgfG05kqIYzeQHxh5cFpqhM2cHf/rbgsev5Q2GFx6fLSOXE4mO
         uo5bZ3KbR4FZDTjhmkl9fHqqVNRCogHwmZoocfjUiNB4BLNsSD/ORAwj5WF/794TK2Q4
         TCzw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796798462; x=1797403262; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CvwLru2ONil82Fp93LxytTe4KSe/+Tr890au0BeN19w=;
        b=Vf6uTEUGgC0MY4K+6VkS6fJJnND7GjMPHlttUdmDXoGSiZH+/1/9baMHNqheOnaL67
         xxS1l437A/DRuPp4n+t0sQaL4PRwPrQBF+dXcxl/Aspm6OY7Unbiy57K2p4FTj8uNrpU
         Bc6wBdt/0RJGuXwjEbqLEh3cGns7JaJOeegfetK1ujzYRXWDBlDL6o3Jqt+kCZqwFtQ0
         C4nALEC5wEBPnbeQLmLbSV1TCu082byAfkrZWJTem6LHErzC3BeNQDZByvzbGNiTpECn
         KBhEo6Yx1nRKoNvGXWYl9YBnPk0Lg7h2RaQVrOcEy/Xgvj0URPTsKCLDJRlXrFDPlgmx
         ASng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796798462; x=1797403262;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CvwLru2ONil82Fp93LxytTe4KSe/+Tr890au0BeN19w=;
        b=noxGmJrx5QCmdLMAFxYA+UQ0RUelj7CVUS1rqWe0zZK1K9TfT2bYmtjmNDKIhZ2AuI
         6vg/LYE2FRoEr4UbUtn3OwYjXrBhqU7kkfysWfIZZXMklz7BptIsgHGf3GW/1Ek8ZUHJ
         QyGrtcf5MKA0p6TIhPcpfDsGzM7XhOsl+v6Q/0dQlZZysCGo1Qv7qrk6SDAtAS0BLWDl
         8ExoBOoUyHJ74bQPf8dsq/jSvEYIv04KVVW9YudlcsPENhx4k4cAoFEjG9bpuLn5Sv85
         QRzDG2DHEA92sIZpPssMAhx3v6yvivta9mG4S/H5Iqkh2HAxxZjrt1OsW8H0I9a04WHA
         UiAQ==
X-Forwarded-Encrypted: i=1; AL+hErGNSsiF1oBG0JVEcsHHblINg9PmR8Up9jaxcNt5dcCR1LiJMGy4ryLAdjOv+keds7dQeqHeXA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8xxUDAYdio2ihvAMBVQpp87ZB34lW3+OLmOpZGmWHpCplHGavw
	7CQjVDgj1qBpaSwr8dsLlLX5Uxp5kMGMAf7lhYn3zKFHjOquDCPsve6ReYjQmfxcZjqzr06Ho3I
	nz6SA0QCVXbwuyXYft6gDO4gHlTzTpHo=
X-Gm-Gg: AZFdTZc+TPDCPBjajcAnGZ5WDfmC8AoUFiiomTXklYZahFyyfKRPwtfuZQdYR+dg7na
	VIi2bKhQmZDAeE5rm+BfGYBvx+sFFXDnSfsVW3hmDJVpQKKYLysa3rm5H9h8b/uemhVe6WKeqzw
	gwkhscf5xkbSs2dt6UHuzZt+4q/MOv4bFpKDUHuIelL6hL/LRbsiD4DYNZBMjFL4LPykslFUMDN
	VZJKk4nvg19VHqdDINf4WVfOUFRyewPyMQnDI+yn4I7K251BCrTP+itYkqIRut0DuPXllcIdx0O
	xCyL0UKu7Q0JWgRxQvpOkI76qwQqnIMc9L6CCqE2MAGD13n5c1wUgtREBq7/6S/+BtEH7u8GPOs
	f48s+W/XX4V7wf00XXsm+40OMDSkqoSqjnmzIgJOXvZSML5+871J5p0dHcAa2E5ESqDWWiimTE5
	SX1vOYVizpOYcoZ9V/exDjMKCR/bw=
X-Received: by 2002:a05:6808:bd4:b0:57e:dbc0:270b with SMTP id
 5614622812f47-57f93ea6d65mr1356709b6e.59.1796798462326; Tue, 08 Dec 2026
 22:41:02 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 22:41:01 -0800
In-Reply-To: <20261209060155.291104-1-liujinlong176@163.com>
References: <20261209060155.291104-1-liujinlong176@163.com>
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 8 Dec 2026 22:41:01 -0800
X-Gm-Features: Aa3M54pgXOkBC234m4OVf4OnLkmLb45WblYmvOHg_lSdJ99vSZTvr1na3vYLyQI
Message-ID: <CANOyQmGMiK251+LDD0CWf7mOt86QkMa0WW9vj4h0gjOhrrdXMg@mail.gmail.com>
Subject: [PATCH] damon: fix typo and whitespace
To: liujinlong176@163.com
Cc: sj@kernel.org, damon@lists.linux.dev, linux-mm@kvack.org, 
	liujinlong@kylinos.cn, akpm@linux-foundation.org
Content-Type: text/plain; charset="UTF-8"

LGTM, thanks.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

On Wed,  9 Dec 2026 14:01:55 +0800, liujinlong176@163.com wrote:
> From: liujinlong <liujinlong@kylinos.cn>
>
> Fix "Enable of disable" typo in DAMON_STAT module parameter description
> and remove a double space in damon_probe_hits_mvsum().
>
> Signed-off-by: liujinlong <liujinlong@kylinos.cn>
> ---
> mm/damon/core.c | 2 +-
> mm/damon/stat.c | 2 +-
> 2 files changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/mm/damon/core.c b/mm/damon/core.c
> index a1ac9cd65c33..a6a356716914 100644
> --- a/mm/damon/core.c
> +++ b/mm/damon/core.c
> @@ -354,7 +354,7 @@ unsigned char damon_probe_hits_mvsum(int probe_idx, struct damon_region *r,
> unsigned long window_len, left_window, left_window_bp;
>
> sample_interval = ctx->attrs.sample_interval ? : 1;
> - aggr_interval = ctx->attrs.aggr_interval ? : 1;
> + aggr_interval = ctx->attrs.aggr_interval ? : 1;
> window_len = aggr_interval / sample_interval;
> if (time_after_eq(ctx->passed_sample_intervals,
> ctx->next_aggregation_sis))
> diff --git a/mm/damon/stat.c b/mm/damon/stat.c
> index d90a43becadd..f6e6c4857ff8 100644
> --- a/mm/damon/stat.c
> +++ b/mm/damon/stat.c
> @@ -30,7 +30,7 @@ static const struct kernel_param_ops enabled_param_ops = {
> static bool enabled __read_mostly = IS_ENABLED(
> CONFIG_DAMON_STAT_ENABLED_DEFAULT);
> module_param_cb(enabled, &enabled_param_ops, NULL, 0600);
> -MODULE_PARM_DESC(enabled, "Enable of disable DAMON_STAT");
> +MODULE_PARM_DESC(enabled, "Enable or disable DAMON_STAT");
>
> static u64 estimated_memory_bandwidth __read_mostly;
> module_param(estimated_memory_bandwidth, ullong, 0400);
> --
> 2.25.1
