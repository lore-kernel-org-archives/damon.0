Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272887;
	b=Q1MXHibziZdIfIBasVn8Qzdh0b78aZ/wqIYg64F2LCG1o60R1tRFJXJiJjco92W8nzDk
	 C7GhofnHv0UcROobeJDoao6IakWPRykY5Ewy1CDWRbNv38J+i3mFTw9u8nlrdNgzjN4WU
	 4aRv2vRnNDfP9gBA+4xT5F3i8dwwBe5wJ7Iw+bcw2LdZ9iYQyLU4xEqT7zzQEJddQMEkv
	 ufH7No2KxyMMFqf70hdH5ONrtZFMbYVBIx53oLidB6IVlDgaF3tfspSqSKgUleVGN8y4e
	 6jRtjhwwNbZ5SCV3fufnM+1XcMgePpuhfn2bubCrXpti6egrJR+U8cAH/+DNcrSmDCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=QlvhI+nCr/9H8SxZdlh4JDR+KYmhQrpE6haRSic6H5Q=;
	b=vFj9SwVxLVfXDKQS80YK2MG99Mx10tkYFrYi7+J3Hx+TOmvfHifZIxwmvVPsdCEF3pBF
	 9I8CUmS9QTXGMWGelCIwNGl2SaD5+nIpZL6io9KBEh3iq+YNjpkl0GTqtcSzbpv2Rs06K
	 O3K7pXHX2xD15Eh6GSakdBJTXX454mTdZxaFD9dcPXSJaTUd4hofHq9vMfVF8aROp0su/
	 qbgev5A/D25q3Zjx8WeZlG4/aT8LuzrXwmrZVjKrS2oZGZP7FtMKzqW5DpRSkSzskGwUR
	 FhQdwIT+/1J0I3kqw37tlJ19k+pYrZtUS096MehzD9EBA85Mju7VSUCLHdRbjzsga3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ExTUkX11;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FFD1606A31D
	for <damon@lists.linux.dev>; Mon, 14 Dec 2026 18:28:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FFD1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ExTUkX11
Received: by mail-pj2-f7.google.com with SMTP id d9443c01a7336-2f0c72f9a1fso25942325ad.1
        for <damon@lists.linux.dev>; Mon, 14 Dec 2026 10:28:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272886; x=1797877686; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QlvhI+nCr/9H8SxZdlh4JDR+KYmhQrpE6haRSic6H5Q=;
        b=ExTUkX11SJSAi2cAeVjYyGd97maen8jRiMwaVKB0TnaOnbvKXFpPWK6h2rhCP6sseH
         DREDJPfdE5X6zTo0QDcEEAQ3dCQ/3Kao334KoGi25/12R9cgoL95QWooP2ffxOKhifiG
         I/yJM2izra/lLejfVTd41Y7pbWPBoaxGwuk4mvakvJO9TDRfNYmrVeNr9GXlt7Fl3Brw
         GACctmzd7bJKvHYj5fb0VKofuaSj/5yJJRWammmAzvyFMPSatVOuasLLcVYQoBj+5t74
         0tOGSot4x3+a/W/vUUM0HygSwX8tHH8UW8x/PaiOggVZNARFq/XezZd2r9KoeLsuXpY4
         rB6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272886; x=1797877686;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QlvhI+nCr/9H8SxZdlh4JDR+KYmhQrpE6haRSic6H5Q=;
        b=sXwpT966vIgJqpRlje5O6CJD5wk8MYQUkaU3No4Lzwl2NZkPoluuypSS6Kcsgd3ysQ
         HLUnA6RQhsb1FsO3ePkLMWvHWLcqFdl80u78EsBEMP6BQf+zO3u1qIpanTNyMapP4s/Z
         ujMweK1eVZWre3ghgiz6L1loDzpr0kMKJNjT9Ew6pmQsuP9vCp67n0b5hWFQl58/AX4j
         zd+vjk0LytqakFFGH+LHtSn5WiZQZWuLzAppOdF2AG7gUqeseyHoMv5MaFUaham02MAE
         Z5XmfZ7U2abV9YoOAlla5HO4SG2kay0mqquGdu6LzjKXX81TctVxD+PR1roJHKjfLvYS
         aG9g==
X-Forwarded-Encrypted: i=1; AL+hErHakepwKuxXwCyF+7A2CJJCPMwdrFoH8XcvLKWFYdl8eR9MfCUj8pTM4jvIDV7q5KSZQVoVVg==@lists.linux.dev
X-Gm-Message-State: APuU4Z9a9pgQoNlnZZqzetqn7D57Dy+wXUS8fY4UjoLjVC9GG8ix19I+
	41nca90aSv2MWWJtXhFebjFYs3Yizl9wZY/kEG/zEVB4W6Z3g2p4wUdnPKmTEfpUGPM5VZwNsfY
	=
X-Gm-Gg: AZFdTZfb/UwqRVYKDeRGzhanRPeTavaGEqHHlS2IPrcUtCNoX2WCZqB9YCbff4Vvtr8
	akufWeQ68BhuJA2hxZLSazR7Jurxj82aFnmhy/uS9Y2Jf5zLMVliJF+vt8CtWuwOWWMayJqXTj+
	TJ9GN0vFsTJvFV0vUVXQaxNm5N7b2lHt5kQl8GnE4w6Cfll5wNhRs1inDavJPUcdh6DXqrfk1Di
	Via3n5Dr/+6KsplpVWJZgb2UkRQW0l/oKXxAcBGLRMjv2dRcn3YueheMOltZIYLzAxoioKQACRi
	hFeXkNTi+sRPuV2BOacWNbDNVUcq/KKHyEEXb+oXiTz7PU2HacWHoQQTwBv2JWUIvMSZqCjjW8j
	ziaNFucdnZZlzTRoSdDAIBymwvYWxsJda48mJJhCMhyhtsp35GnnE+evR5L/LaTTNJTXK1Xv5sT
	SwiQ6C7d5woMYtRYklUM+05I/shO7khBt8QX6LGpv/oP3uAVYaLedb46SlEjWOB5RiTcWCGotJe
	rXSQIZAhKqPsZnL3VCDg+PfzRwAm1qiVWS6TVDzyvFBNJIasDlcRTKXTSbNASHjYBe1YWNBOD9r
	RS4HBntoYYfr8Hf3DXkdKXbAQuBKobC+9Mhdw96OzDBtGu0gzxhQ5IgOYLls0ioaCULPjmW6Mnm
	X+TKpD0GMv38qc5ylIvCWGtVLFdWJ8l/O0pWNjDSW8cyFba6NjhwuajqjqgIsGg==
X-Received: by 2002:a05:6a20:e210:b0:3fa:6e4a:a31b with SMTP id adf61e73a8af0-422f456e630mr7548119637.51.1797272886431;
        Mon, 14 Dec 2026 10:28:06 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.27.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:28:06 -0800 (PST)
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
Subject: Re: [PATCH 2/2] mm/damon/reclaim: use age_ms filter for min_age
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:10 +1100
Message-Id: <179727157016.113.17343371785811521288.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Arijit Desai <arijit.desai@crusoe.ai>, damon@lists.linux.dev, 
 Enze Li <lienze@kylinos.cn>, linux-kselftest@vger.kernel.org, 
 linux-mm@kvack.org, mm-commits@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, Shuah Khan <shuah@kernel.org>
In-Reply-To: <20261203153215.733163-3-sj@kernel.org>
References: <20261203153215.733163-1-sj@kernel.org>
 <20261203153215.733163-3-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ and Arijit,

On Thu, 03 Dec 2026 07:32:14 -0800 SJ Park wrote:

> The filter compares the region age converted with the current
> aggregation interval, so it stays correct while the intervals change.

Makes sense to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
