Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325929;
	b=o2osLdMLBVzwr8y8Jkwpcu1NXzJGK0+7Lp0hC8mlaCVMdn8IvTKAqZKesA9NVtedb8bg
	 4qHOCsWnsyUMnFMfzwckkCYs72Q/86+6/Ve64Q1xX2Kg2SB2C7bLuXcvejAW0VkxLE/SK
	 +cuDxe/NLLWXHZcX5lvL//6k1DJb2CGDyh9VRUOCLVm3c0XigUnTidWJFHGnXNA56bewY
	 MFMYPigKuHOFhnLVXRNri2YEiawPJIp8/Y8Bvo1PkNgQDIbVItWrTY2zVOwmOaZbJRNvd
	 miKMqFACXuuYPgK3B9CW13y7YRusTrnekUPoyYlWCoeAh0wvYj0vm4GHb4YoakGZKcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:Date:Message-Id:
	 To:Cc:In-Reply-To:References:X-Mailer;
	bh=I7WfmzraK5GF6KRQx6UEPFtQZbSZ7fH4KdIKRCgMTIA=;
	b=ZMUGm6aGG/+BoB+ygDbbL+F6jJrT1lcfZ/gXu2ta54QJFxFq4me2vVFYip5RFAe2dui8
	 AUAEKAZZ9vrL7YmBz37om/rk0l3BHIM22QQFeNqAObahUx85Sp4kz1Rv56muPF6aSU5vI
	 vH+XxGn+7hEQ5/JGyw+TVRe50hIRm/ubkJky21XnHeQh6Bmm2SoYnRKWcSlqPGX1B2NyO
	 T2ivgiCE86vjzfCmrL+iHs0T5ZYaqP6K0hZlxEr8nblfKzyIY0M0+j+W3pj39msJzUww/
	 uiAsa9TCFv/dNDgZnBo7xVC373Hvw14qCPbTDKVJ/LCblzbPVsSdvSWEdGR+JNxTUEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DL2Bjvdg;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE968606A331
	for <damon@lists.linux.dev>; Tue, 15 Dec 2026 09:12:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE968606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DL2Bjvdg
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b5aabaaf5cso164769a91.1
        for <damon@lists.linux.dev>; Tue, 15 Dec 2026 01:12:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797325928; x=1797930728; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=I7WfmzraK5GF6KRQx6UEPFtQZbSZ7fH4KdIKRCgMTIA=;
        b=DL2Bjvdgw4lzkqlSOQYi7maEB/KRXaXDRBavBxOMOmw9qBrJ7RGY6tSzvHTRy5wIdH
         OpAmIMBLRtIP+/4sQsXELfQ5UYQbcHQURcIwdsOTASUliCLJBybDpUVL2WaAVFv37Ugl
         zd9Ezc+KHHz+aO5h2XfEkIYsheEkNaIInRpkxmG8w7HqAG0uJJah5Fiy/bS7ACivAUEv
         Sq1Jv2CwCTSz1iRfrbzO24oTjhUaHXBZsbBM+YuNiA9nDkj86DJywa8jSWM/dmN4pD5U
         1RoBmhszbMAR7EG04SEoLGUw7yaUnYHnJdelAtQYEcCSL7CSvvNaLGB0fAVoItlsWVAe
         xMiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325928; x=1797930728;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I7WfmzraK5GF6KRQx6UEPFtQZbSZ7fH4KdIKRCgMTIA=;
        b=GEd8WuAzTYdWtLKRYvA0KKn16KOzgN9PlVao+X6ZP4S1HknU4gIBhdxqVemHPrEO5Z
         kfDeccEaPUlcuF+QFbsb7ZhFPv16UuYcc5m+KUxVoVdYsu/FUaKFN8Pz2xW5MjF0sN9/
         MirAv+xBhlFHR1bzSd9NB+/091on5Z4L+Wowm9TG0R9wW8O2mMUc/XURIpgRv5unlWlF
         EqKNmxvR2qHO8dELzLBR91wE/TzPdcVJL44mRnIN7AEt3thOtyfKqdYwbRmT6jTK0RiN
         DaNUDqpFJOf+NLjVznONZH/Dkq13y3KV5CArpimQ2QCeY80C/e1Jh6e3m9aAcd9sTotV
         efPA==
X-Gm-Message-State: AB4q+uGTleRMrDv+3YFWCxyKznzX9Q2HnIgY4DinWdaGmewjliW1pzV0
	Elz3zQwW9tlqbdbouHv18apKsIyIqTDECJVDkz9eU/KIqSlTFfqRVzsA
X-Gm-Gg: AZFdTZeoKnMw6cV7QVn129xQ+JAzSoUxQ0mBdqkJsT1Dxs0FlX+mhtAAJCR1VJfRDbK
	6O1SbgHibzBRlK7h4NlRH2g9/Li6Pq+VpXuO1mxzOdGRBQ3oMGoNGlYnP0C3/rcx0x+883Z9cAQ
	S+l+o+R99G5Eux++K7tuQHk171I1yznG9bNnWwQQvv1zJfJnxjsl2POF+TGjM5H1jWHro68/O3m
	Uh5IM19iuG4RkWnRRACP7EW91uJBSLZyEayuNROiic/J6SX3XOrWCFP8XtT520Tob5JsOdewVni
	DUZcrrPelqJhED8YHDzwbn40lDD3OZ6b2tH0bg156AwRNyGwHQvZc7kP5eJeocXwyAVGy/821Mt
	f7Qs7y6gpjgGrlv2kF5nBTCpnEMm2VwBLqDzR1fNF9/CaYSKq+GMiWkKMj8JZNQYh4aLobrmo3/
	rwF+IQaJw+tkDo+ngAf9130jMYIxk5WitwtB84bsr1oyD3+w4rNNBxAS1KogfV/TqcUnwO1dtq0
	0x+E1xIkAMMTY0ea9mNw5/EVQayKeTPS4mE1A5RG8DufzI+YG/qLyNyuNEm1hKwUqHu83JOnSiM
	HnmaHmKcbay7DOjecj+YDQfh8txq30jYdGJQyheFDW/w+7ghE/bniKjyzvti/p02EuxSs9WtoIT
	+m6O4Hyu4H2g7NJSri7QxHFt3CFi9Q/JREv+I8fxdxuhGwhyeqS5dXNc8Lsks2YVR9hh5ZsAoCh
	1pbqL6kjU=
X-Received: by 2002:a17:90a:e7c1:b0:3b7:e592:979a with SMTP id 98e67ed59e1d1-3b93133181amr1324460a91.8.1797325928261;
        Tue, 15 Dec 2026 01:12:08 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934a153aasm2950514a91.1.2026.12.15.01.12.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:12:07 -0800 (PST)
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
Subject: Re: [PATCH] selftests/damon: skip drgn-dependent tests when drgn
 is missing
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 20:09:27 +1100
Message-Id: <179732576783.7.12781819739817932559.b4-reply@b4>
To: Enze Li <lienze@kylinos.cn>
Cc: damon@lists.linux.dev, linux-kselftest@vger.kernel.org, 
 linux-mm@kvack.org, shuah@kernel.org, sj@kernel.org, 
 Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261215090246.686895-1-lienze@kylinos.cn>
References: <20261215090246.686895-1-lienze@kylinos.cn>
X-Mailer: b4 0.16.0

Hi Enze,

On Tue, 15 Dec 2026 17:02:46 +0800 Enze Li wrote:

> An unready test environment does not mean DAMON is broken, so these
> tests should skip rather than fail.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
