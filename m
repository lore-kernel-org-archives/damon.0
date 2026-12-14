Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272674;
	b=dXZfev9H4461caGFLMJ12rXQmlwfXqMRjRn9Ws6XqMlFCmqVKw4YFIPN/27AD12z++ek
	 YWpGvBDQXnSEbOcLauBNuMtoZtdEMQOvUZi19xDL6tJMQfcctCwa9AZYs5w+66scxI9Ys
	 w/8BWhypF54+N33MUcbjh9VR8shK4jlvs8fK727KUo0vdNezLMZ4YmCgmLh6+5NGKQvUb
	 ykRnBK1YoqPBMlBkU7XISpEmvGQzu2ELZT2VQ09wMzxVLXLe1JndZyU1wQjTJyQze8FEI
	 O34nQ0U5q0i5h4WwH4xBSCrpJH+aGzJTHs4tgQ7QvBxiu+ip8BIb2tYjzGVo+FkMV+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=WWJNl8NeD2SukKmU2BwmfNuczpSAdtJyrb8ds2PGZnk=;
	b=SbsPCiWXteJqJIlayhqJl5DejPzx/XyX5KVKvBtwCa6QMv4htBAM8yrne2f7FDxXFgPA
	 Jn3GM1ks61ni4y3Yncyq9fPvCc/L7cWQLEaKNsVIUQ51klQX6HKtbbuAU0j9tkESPLxNO
	 WC+E/URfsFiem8qgvsS3EWcPLSlBs+qZ8lWCoPTlhdCsM22Yd/WFzfApo+ZhQvNqzLImv
	 LF7LCNKN18lX3zmRcX1pQRLDMYs+OVjifvJ4jumMe89qYFabzugIqJ1x/yFdOU3Jd6pHE
	 b2oZ+odnzhVbpu8mXQlPG6jyCIpNUj11y8gvrqngGp0Hnpua4WHtFPXjCpTPCK3cwEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bMf09uHP;
	arc=none smtp.remote-ip=74.125.227.203
Received: from mail-pi2-f11.google.com (mail-pi2-f11.google.com [74.125.227.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65BCB606A31F
	for <damon@lists.linux.dev>; Mon, 14 Dec 2026 18:24:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65BCB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bMf09uHP
Received: by mail-pi2-f11.google.com with SMTP id 41be03b00d2f7-ce17beaecd3so1116115a12.1
        for <damon@lists.linux.dev>; Mon, 14 Dec 2026 10:24:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272673; x=1797877473; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WWJNl8NeD2SukKmU2BwmfNuczpSAdtJyrb8ds2PGZnk=;
        b=bMf09uHPofMFc/WanGs9qtNtImXW2uoCXJLpUOO++4cnFLPUfikJFRpswJEFcyYy4f
         yVjapyQ4M5oX1NlkseNXz63n0FDth6c5ImOjOn1hmJmtATWBlrRmPE71zzSO3C/r6BYY
         FF3UjbIeiU9s3dKgSXRj2WzMySca4NEogrHmrzJ25eBEH2MzEEwi5ZAmg2SqHYuitSQu
         boDm+JG1DB3K7JOzR8anOiBUBhVo+0K2jM0+dBq56lATPAVBnCcuAexs8DPb5+mGFM1K
         avp37daVAKNEWc59oGZcd3WQdRgddKc1SlccR+LG3uLx4KWgo2+xXxMXhjswcZ2X/fn9
         AQlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272673; x=1797877473;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WWJNl8NeD2SukKmU2BwmfNuczpSAdtJyrb8ds2PGZnk=;
        b=i/H9vgi1Rv0JCWByJRR00DMwJjPxjeWTLQ//kzwUBk4QH/H/mD7qkpGzupjxIdfts+
         eIEZYl0JifWg1ut6woe5e471W7TXHS36lSoHW09lTFoDHm8mPFIMWMtd6nHvyp1uDaGs
         TwKlwPn5mewEOnwzS4T512pG2tK86DDoMdtJ5MkWsCCriZpE3Hu042s7OlmpMK0M7hBL
         EiiHqMiVDTi+ztdgK/QGFHNn3mYk6MHX+SinrathUbxMPf1eSBL1dvIbxCOOiY1tMAB4
         aKLm5v5qE0lRz3ktyupJRVMrFxWLIPjU7rq2xdDoSiRiLmRA8hD2wIlDU9UIwEUH4c7a
         jBaA==
X-Forwarded-Encrypted: i=1; AL+hErHiy9do1la2A1i/iYyuPdSkroU90V/B59WZa5pyd+w08UcWarkjaQZwz29aCwXHeYaURwcQhg==@lists.linux.dev
X-Gm-Message-State: APuU4Z/bLfRUi+WnyzcNzVXcVGyOsu02qZI6NBlKccsy6016o/dJy3ml
	imJoYxb/E3FwaekM7Ve9fVvbi+UGgEVbEHKpYvDqsyQ+Om1UnLhugZY6
X-Gm-Gg: AZFdTZcX0/gRWs5bTU4V6ybehw3Ej6tzUaax7iWizwku6r3E+tsKnkRMhP1Tk0Yo3i3
	XC03Y6R6+C0RzBzoDhOUh8702Pdrk02W1/sEHX2FF0ChdfWOXwe0DRlu/kPdCQLvvMJhxFL2H33
	FxDb/dsrhpiUdHZxUmuoexrqp71/JKwjhlBq/Z9QKSHWzyn8QaG5H6yFX+/jUHm1AtMGKJyCU6s
	I4EytvhBkay2E4JH7S6te7Q+wnxscUscYa/1tWsfddP1uH057NDC2tkUlkP0dqUEa76uKWSs+HO
	sovJk5onCIjPsn/sQ/lgy0abt5Oz1DcHbZTdvF9HoAsOvfwEq8Ar5+iVBPhkr+P5aeHQIjsAErd
	hM+NFXuKu8Vy/fen+2IyMjVTBQXoskRph25hPyAzf3hK8UFNvuz9fNt6gjkJ5jzC8TOPK/CpPv3
	C2TChNuAcFGzw52o+ni4bYw+IFumIOG/WLHAQwcO+CwUO8Q8j+q68ofObKhHSusdO+uh85Vvi6X
	aV0X4x4YnE1jBvj4Y/nEcN9fowg9zx/opVwg9HUgOS3NKK323yXKxysZ7WktJuXZLYQNOpBJ8Ta
	wKBbk84H3v76Q3lyrhEp4LSzM7W+LplfjqeOlVd3dop9p/scPINWoUO0v3mpY/2n9oxtPuaq8MA
	/kGNlSo8dIQxDRjtO+jxlJuVXh5hhYVb9p9e45rr3+2mLVQu5yI9O2GmiJsMdADeTGKZKQHcmyx
	E4CqSxqnY=
X-Received: by 2002:a05:6a20:10ca:b0:424:366f:d02a with SMTP id adf61e73a8af0-424367f1894mr4950218637.41.1797272672662;
        Mon, 14 Dec 2026 10:24:32 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.24.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:24:32 -0800 (PST)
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
Subject: Re: [PATCH v3 1/2] selftests/damon/wss_estimation: handle early
 access_memory exit
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:05 +1100
Message-Id: <179727156586.53.4795069381314079945.b4-reply@b4>
To: Enze Li <lienze@kylinos.cn>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, shuah@kernel.org, sj@kernel.org, 
 Shuah Khan <skhan@linuxfoundation.org>, stable@vger.kernel.org
In-Reply-To: <20261210021206.112209-2-lienze@kylinos.cn>
References: <20261210021206.112209-1-lienze@kylinos.cn>
 <20261210021206.112209-2-lienze@kylinos.cn>
X-Mailer: b4 0.16.0

Hi Enze,

On Thu, 10 Dec 2026 10:12:05 +0800 Enze Li wrote:

> Skip instead of fail when fewer than 40 snapshots were collected, since
> an early exit of access_memory in repeat mode is most likely an
> environment issue such as an OOM kill, not a DAMON failure.

Makes sense to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
