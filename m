Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272916;
	b=why7+m1pQDih5uEFeUrxn5MJnaDdLr9GkDyxnfrdhveqOz6JJwlQMdhoymrVo+lxl99w
	 fybNmtN5G38w+bbHI6cMeAhre6/p/BihrT8jCAbotGec45TT6t5Y8h4iYfRYIEu4af1Zj
	 X20Y4LXVQiZBiyWJrt6a2MdJn8MlW+mmtqee7LMHcWVjz9D46wPDkFM44ElFelJGt4IoD
	 wRY3sWvmywfACh8v96pyEjnWGbHqNFl8mIr8wjZVbp/r7pVR19WY1G275lKjY58rFWmlR
	 f2R8dXgWIuN/yS+4U803UJM+xYTt4vRm9xWeg91KR0lroEywcIK4cS6edTKSDV6aeZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=qgBuE0ZNlmHoGRVsm70Tezf4et0lRigdpNlQiNKauDc=;
	b=aIpHMETH5FAsTK9Endi26LU0cWMYKvFyUKknyGYP86+yJpt/KbVld7NrLG+vnYmFvhsT
	 QNMtzoKaH7UaQsXt5KgEccVduJJ3kuAbg6DDm+r2QVFlqm+eVZzm1HVyUMmiE86Zum/Gi
	 b/grFDyNeANKyMF4RVyyagDjUSMGEikZsMp5PdB5EA6nbWaOyklc9LQOnOT7/7AWMnO1C
	 3GjIRGNpcbo+mFvYhYToLGbBdFnWutDnLfqswibT8kB92MvqyUY16ZQm+T73S/o9f5S13
	 XLiTDV8oq2Z1DWCQICtKe2R12cXrgvzx+0LuRp0FWOT4fvPWCeck7YJlwhGT5RYRCNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pf/t4q0C";
	arc=none smtp.remote-ip=74.125.227.196
Received: from mail-pi2-f4.google.com (mail-pi2-f4.google.com [74.125.227.196])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 419BC606A324
	for <damon@lists.linux.dev>; Mon, 14 Dec 2026 18:28:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 419BC606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pf/t4q0C
Received: by mail-pi2-f4.google.com with SMTP id 41be03b00d2f7-ce3344567d6so371301a12.0
        for <damon@lists.linux.dev>; Mon, 14 Dec 2026 10:28:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272914; x=1797877714; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qgBuE0ZNlmHoGRVsm70Tezf4et0lRigdpNlQiNKauDc=;
        b=pf/t4q0CT/MdOojmK03C9uUp44CCxy5lTDpWUmJdtWdlSghJjQQoNJFmHcimrnpT6X
         ohac9kDXh1sZoLqx16QbfqMMruIk6f5LaWMIqD0RMypuI5ic+f8HXxLl8kdEkUtKpVfc
         NP/jXiF2kgej9T6pTz/KFr38yagbUCS3xJ1IPO0BaD2cB9zENHc1vUKnx+Uzzh8PBwbM
         mvic/WtOedXQLX+NSz91KocjXyA2n6N/FUlAU+dW+R2QxMB1lLSPXQGzXxsf4Qe1C+G+
         w45QQP2DdDzPHoa/UnU/p06TsAFfeuJNBAO294GrStOVjew509frZeQLF4reXaL7mf1R
         Q35w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272914; x=1797877714;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qgBuE0ZNlmHoGRVsm70Tezf4et0lRigdpNlQiNKauDc=;
        b=D8vvA77UZwqWgafWnL2Aq/r34HPGHE4FlPGIGPYe5dJOgZAJ/q+4HDXQyzKPDRhYFC
         q8Zza+b4eC7gPUWx4vho7fPKIa0ay+2xkCL2Dorh1HkNPVLXi0VkC4n92jw4OB8WL5oS
         WoOBMhbNT3SWb22JC2xKxiSkSAjjHDDxxVGd1LuqSo6h+9/KgKFNvOmoz7CbD/nZiL65
         RkfOlpp/U3dJUMCCo/JJW4Vi8whgIrR4BQMu+6SKfRLaZfOFHonkW3rFyhLs9sPqP3px
         FJ2yHfAtFnjHue1Uqfz4hvm0hy2F4c88Fzfgf2AYvIEkTuKyoFOJf8LeAafNtWsmNSRz
         YaUg==
X-Forwarded-Encrypted: i=1; AL+hErHi4Swfx3VhUihdpRyRGmqW4l2MZQsvs647IYWcjFpwMQ3lsEI08MnrhL3J4bU/Mai+o7ssww==@lists.linux.dev
X-Gm-Message-State: APuU4Z+LkW7lOu3itpUVUNdDGXn6WXI8glN6+GwMOug13CG853fJXKXk
	C4bFgFDSgEycbJHtYFY6JIi8A+1Wak6ot092fxULzseOOtIloXg+3zYc
X-Gm-Gg: AZFdTZe0gEqK7weHjVV2xq8VzybyMh4Ysc/EA+7DLg1agugNN3H9M6WdQgE36BTFp67
	IiMcz8U8Fr7ZE7qHCUGdj60qb6rYsoWdKSC+31wl+GfMZUy6JieEU5m2dmhbG0QIztV4Q1i52N+
	3FP0BZOwWfMrCW4HHRqYS57ejAnemyVNu5gkK3GsPDoN1I3xklnX+A1p/lpknU16pr4/b2EiTcN
	2/vG4h1UX9c/L9IOP/EVmwM1Ibfc/djbQXVGMULXAUXiIZUSZL2VZwsP9grIfrBEl6wp2vLOvWX
	Hm4xe/nJ8kXUwt8UFyyZqA4yG+S4E8mPY5Yi9DmFH+RLRDu03Rn1kKLdP0xtrAPZ0zMLO5+CxlJ
	gC42M4r5AQs2mTbmrUSgugMnkCOEnDPFg0ne6FmsvacGJK5iYYNNDa8ctze/w+Wz2w4/r/l3RN5
	B60sLWBtQvNU00XwbvFxYROfVqKpp1B8jEaWUy+gGxOcVtp0NHIzAGRnY82QVgE6UwhWfYZnNrZ
	W77RI9NvXNWdyII+w5muufowA/u7Bd+yT5bDwGsG6ViqXncnSBiFq5MMkPrXdWqzNd58LxFn6iD
	SbQ5PJhdYR6WcyhgOt4X3O0vDJGwF0Bn9LENcnm1RXPTduMKBI7xGtrhby+qZeR7JTQMUSEcGs4
	9u3FHk+ctC1hSWZLfA8vE6mmIhR3aIoqj8AfnlWPxAHAhbD9/zxhBHgH+bcG7Xg==
X-Received: by 2002:a05:6a20:eeca:10b0:41c:291a:befb with SMTP id adf61e73a8af0-422f362da16mr3988361637.14.1797272914430;
        Mon, 14 Dec 2026 10:28:34 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.28.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:28:34 -0800 (PST)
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
Subject: Re: [PATCH v4 2/4] mm/damon/paddr: prevent address wrap in LRU
 action walks
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:10 +1100
Message-Id: <179727157082.121.15341682643867397930.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Honggyu Kim <honggyu.kim@sk.com>, Hyeongtak Ji <hyeongtak.ji@sk.com>, 
 Kyuwon Cho <kyuwon.cho@skku.edu>, linux-mm@kvack.org, 
 mm-commits@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, stable@vger.kernel.org, 
 Quanmin Yan <yanquanmin1@huawei.com>
In-Reply-To: <20261207151050.88453-3-sj@kernel.org>
References: <20261207151050.88453-1-sj@kernel.org>
 <20261207151050.88453-3-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ and Kyuwon,

On Mon, 07 Dec 2026 07:10:46 -0800 SJ Park wrote:

> Calculate the converted end once before the loop and saturate each advance
> at that end.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
