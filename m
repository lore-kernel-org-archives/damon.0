Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272944;
	b=QVFrz1DabKMT3zdWq4LegmFvpDYS+8VPfC2EE+uWh/dmxkA9b//o6KYAHmnuAOpIPpMM
	 8oIJzoVsuom1+jwfhogWJZxdMmRHBKPxDNgHn4ZBWaY/gtgO2FL3VNFs30DnHULJ+n4/J
	 8kXBiQ/4F60EW12WH9hMx3kkovIkWIhQv8sTbS7YRTMHySUa75D/WpY7jId7B9GICgVA9
	 VbufffV3CDigkS3Gg5WExJmMQXoM77ii0hD7S8ArSbXHhj8lOarMuYqTTdF+q4IDq4rr1
	 IqVK82S+DiLebSCxDVttfU+UVO2dhLILAOJoyPS42dQXf1qa6AsXEhuw6rpc8cfb3Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=ZJlM+1CfsIQDXWbvef55xRB8JTYeXSs4CBzxHYYfVF0=;
	b=TxzWli6JOxGz/NaQeMPxPTrtLuE/UQ57IY3d/rug1eF+LJzvqEass9UwDh5qmD+9yeTm
	 OtolR/+PEdOvkw9XW0CHqqGS7BDNgTIkrlhUdw9oJWaLu+zjGLR1NEtzeyihswayMp5D4
	 bj4taf2sEdp3Cj5pBNkFkpcabnMTRugZ0K7tU2P3zV9CQJzBEEZKf1uOb9V1Tt/57GPB9
	 DZ4+vt+loxc5bDLiXOU7ZaTnCXH1cZsiGTeSUHWRBMA34tMEd0aysJ5RRmx10a8jgTG1O
	 wKow7BmnzJGV1KU5eEFzLu4dHJzRQFPAf+wHU3Y49+MO6oOFSNmMFkBEytU0Ig4unrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R00Ohf0R;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9787606A321
	for <damon@lists.linux.dev>; Mon, 14 Dec 2026 18:29:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9787606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R00Ohf0R
Received: by mail-pj2-f7.google.com with SMTP id d9443c01a7336-2f1900fdf04so18591955ad.0
        for <damon@lists.linux.dev>; Mon, 14 Dec 2026 10:29:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272943; x=1797877743; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZJlM+1CfsIQDXWbvef55xRB8JTYeXSs4CBzxHYYfVF0=;
        b=R00Ohf0RprCvvrDTKh3BHQ7WInL0iRLJBP7DsVt1vE4yO4VwoDTtIASYxsJLw0N6Wh
         o2C7ek2Uk9VHWc/lzvyMzTKSUzxdvNs+EyNaCs/u+simYQCLy3DpH+ZjfOwaiCk96zEu
         /jT2DUvAcFjQ/QDIeTNILA6R0giVGtbQ8I/w6cGifh/gzoYz71IcusGQi0pvppX6pOho
         YvIGoxzr6uW0P6U1bJRbPUMzpE3jCEgwBBB+D8jBdBhgVEXwOaqvc5k1WzCxwIwqvIzL
         URoZJjCmGfq+8XMFtWdGwprnz7DC6Zwuo4X8VUsNzYcLlVHVx7pYLwyhbGv2tSnRmCl8
         jA5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272943; x=1797877743;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZJlM+1CfsIQDXWbvef55xRB8JTYeXSs4CBzxHYYfVF0=;
        b=WXSC14+Mq0C4GmBHTEXqWD0gyYXqLBnB/LgBQJpExnF4qwafn1P5BTrkwGguOygSUp
         f3wRobTZQCm/VRr+5taQBHf4P1KmdRsJ/IcFxVJg3vtLg/MYMg652Vt9Wdv5vV/Ubtcl
         qdxp6iFfAuWhwowXWo7exDgpu491gQbVdZxtv32OZHP9n8dELr+bLrc2ljZKsv7w4XFT
         OMFnxa/i87hO6yFRF+dUcD2KWiQv99D6NkBdRK7djOlUpc865gLFCXum/DSOFXlSCwZk
         Qzu5cYCj+ufxjNBe25hH2uqXulZJZlRWfmGpTWqoGtNx+eMqAkb0wZ2ThnVxOKhde9R5
         piLg==
X-Forwarded-Encrypted: i=1; AL+hErHNBUm8PKDgm+LSO1xv8D2WOYml/lzAFYqBd+w/90WJ9o987ew6rUWJ15kKq1hhj0FKgpKeng==@lists.linux.dev
X-Gm-Message-State: APuU4Z9rMMGQf+WtdU+hLeZROVuPxUH8CMCgodM2QdiHJ9VVy/UEIqir
	LBQvtLB9nKYGocrMDUqlxcGsIJqz9eR9sYsHy/kB/ZW2xCi/+XtsESj4
X-Gm-Gg: AZFdTZfumFfOsTAVnbEyiFnMDnx/sIwp8f3zYSmlcRP3K185Fk5ppC/EmmFsZoFBk4E
	8u0w4Ir/F5MzywnGQg1hOl5uUb4MRZVNLMBQdY+jDWcOp8reSv8eudO8pqt07n2ZkGW3EvCHJPc
	WCgI2s1ITGvrBo7LbH8eLtHfFpkC0yR/itSsLNnfFNr9E0QriIrPxqzYSGYk5YNyFx+DpjALmK4
	fW8EZVvQ34TsSZh8wxcM6t4CjpJ2VIpgViuBVatosDv/aWGaYQWQ27TLVxejjLfE1ALyzmTbgVN
	ZNfrJ7bCKW+AhFddDiW1UfmUc8+sI/gf71nal6FKCz+Tf+x0dZpPY7LqBxlnlrRQDHXe4RamUsN
	p7m9753iP92qPSgq8lBMr36hV+vZ6jJ9jUuL4Sstu/7yLp8NY0hJPbglpSioQwwVObUAFrZmFbO
	RV7BGMAmHVls6wVl/xhvXA3pVrs4kYryaHI0VQTqKMqNlC77NolQ3WMKXGv1gwmCqcwxNy7s+Pz
	H8X1hWCru7QIUm9EBn2rEJb8WwmcknYfFN7oxYGnoFs7U8JoanEtvRQYiJS+2nZXya1cox3rJzh
	dpMM/bWkTSEmv39bJo9DQzqS+W9wIySMdzVzru2s91UVb2dH8HldolkKNZP4kaY2496AsJIFN+g
	/xgx5UnzT3Gi7jHgzjEy04ACj7uLCoF0iopJBo+EMiqBRrfCzxCauMMG19Snvqw==
X-Received: by 2002:a05:6a20:3d0e:b0:41c:945f:7083 with SMTP id adf61e73a8af0-42342219548mr6497547637.60.1797272943142;
        Mon, 14 Dec 2026 10:29:03 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.28.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:29:02 -0800 (PST)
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
Subject: Re: [PATCH v4 4/4] mm/damon/paddr: prevent address wrap in stat
 walks
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:11 +1100
Message-Id: <179727157154.129.11956166063088750168.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Honggyu Kim <honggyu.kim@sk.com>, Hyeongtak Ji <hyeongtak.ji@sk.com>, 
 Kyuwon Cho <kyuwon.cho@skku.edu>, linux-mm@kvack.org, 
 mm-commits@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, stable@vger.kernel.org, 
 Quanmin Yan <yanquanmin1@huawei.com>
In-Reply-To: <20261207151050.88453-5-sj@kernel.org>
References: <20261207151050.88453-1-sj@kernel.org>
 <20261207151050.88453-5-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ and Kyuwon,

On Mon, 07 Dec 2026 07:10:48 -0800 SJ Park wrote:

> Calculate the converted end once before the loop and saturate each advance
> at that end.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
