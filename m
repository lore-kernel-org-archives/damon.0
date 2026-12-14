Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272930;
	b=ePPqIvOWNTRzGGonXnoiW6W0lZNVX18YyZSjYVJSysBI1pSTjLlAqyIxQP73uKv2dbvt
	 1+X84CqX/xHJd+JuUvkIepEMXocYw6SNCw/25Hrv9Oa6wvDYRs7FBfT5gic5lI75SO3N0
	 WJqwg519isP/k4R7bpiNInM8J6T0OHhYWWKpgbf8zFQI4csfvB+k0yE5jmgiglVvQ1Ao0
	 4AZ2AD5b1V88NRMXv/Rfpv1tQO/4ZmH7G6ZRex3ppFZkd/GUMluTfY8FoZwZCfxdEIwv/
	 wykJC4K3DbAYIxP7x28xVH0/rdfqpLo3/sblJ+dOhoOF+OCq25Psa/MUJrwSC7OZeuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=qnIMKaXS+dWPgeyO4Y0EKNw580INVS+2bgqIM/wAMcM=;
	b=jekynk1VtT+gu2S/HUo0BhDta4bpqWHPAmctsqHLzEWi4Zcdjc6KwJtH0nbwNoVq/dfT
	 TTynOsy7wFKDAQhvuk2YlnwSSnh+YTi1LWfQ0nWsctAlFWhguO9Xc4gvssAzu7L326tcT
	 iFbIMvhRsYWyrB1N1YMsTi9Dohip9Pj1VOvQrkVVaGA0uZDF3inf8NhL5EsQWXcMVGDr1
	 sfgco+bHfZZssemlDp2KrpjiQEzPK7AQQLUR1+iRIwaGGkUb+cE/rzSu9AJHFygcjKYwJ
	 fd/4o1i0FEvygWiQKmjc6ouLzXKN5tfbyriYX+TscHAmoqZm1Gpghpx7ikriv2aqCXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="TuTV/e82";
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A16606A322
	for <damon@lists.linux.dev>; Mon, 14 Dec 2026 18:28:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6A16606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TuTV/e82
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b497279bf2so321128a91.1
        for <damon@lists.linux.dev>; Mon, 14 Dec 2026 10:28:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272929; x=1797877729; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qnIMKaXS+dWPgeyO4Y0EKNw580INVS+2bgqIM/wAMcM=;
        b=TuTV/e82RizQ04K/CfIkRbLgGaiZDl3GWOwcjjE8mn4/6wdq12OcnHPaZl6sBaXXJW
         SlrhAJdMiCKxN8nbUrxFiUHiOvGvgsKxgSsItfcUufPV3/7RVst9WEUN/WA9x7Vt2x2c
         CmMonVx+sJbEVTUeKO4CygJHsyB7CI82dD+cwl0hCPfmlN7EFN1Da+14FyCN8z+fW3bz
         xI0Hhma8eTOaTCv57C/zgV0vP2S6DXjwwO4Qo1g4f8dUNfE/SJqizujsBWaYS0K8187/
         gJrZB2TGBh4ubI3LLLPy2gnjR+AYvC/zjA5UVUsxXi1w3TrkpQnmZM4NRQc7kVN1JfQ+
         n9jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272929; x=1797877729;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qnIMKaXS+dWPgeyO4Y0EKNw580INVS+2bgqIM/wAMcM=;
        b=uqPaRrSDBCqmMsQVPxyT8/2ZeAyT6w/to2+OdMXbyemoIcGqLemEBdxF6wWg5DTcn9
         ZyXTOCqS2u3NgWUgquXpd/Jmwa5kZ5O4VtWXiNoRGWNcBWHi/kD/zfwyuQOtuvfvF4du
         tfq710syUh7YiNdpG1ujD/IIIEAm+quDGZrpYCYAwsswwtstg5sJxdkAxE5k480GZ5YV
         WuGglzsLrXvquGI0vK+3vep8HveYgk305vcEhV7h9NWVfl6DoFMfRqRm1WNEW222GBZm
         uTzUuBb8msrqrKmcsf6u90au88WW/LU3u0A0ig9eZTv3mT8QuC67MFPfdININL4TKyp5
         sljg==
X-Forwarded-Encrypted: i=1; AL+hErHmX0oMWfTGECP4FuGBRVJ/e5xXflPsOckASyMNNA1YEjvMjaPn2WajACNbUUJ1uXAPcE8dlA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/yrzFwMOhf/mdFE2+NUII73gx4aBpUXUwSrstfP3aoNI+yzWBq
	4mtEoXpF4i+kGyrchHXzpVG2pjrr48Db182ApkcpM/42t/J9pJQjIDrp
X-Gm-Gg: AZFdTZeXI8ASDeXAtwLI4qYzA+UNO4IBB2FnDH5hYviYNrF+UnM9Ue/e7T58zAta4fN
	Ycy9ypW7FCL/qiy5aYb47LNgbW5+OyB2KxBwTwE+Yj6EusjTh+GuImDj/L6Kc3crIR0Yv7LQYwH
	3+Kmo25R/2GajkGOtn+7fcmvh84SznmeEvHciOJPsMqdphdhaB3wK4VeQw9A4iNiCcwmZ0ERbi7
	X1U2cx9MyaqHt/Zr2il4s/csFOpAKzeXsxMtX79equB4D7pHi/rED1PpfVQHTryIE2LvmaI4jZM
	GUT14aVgyZx5dJWmKUn8ssZzuCnAV+TAhV+Q7FtT/HH3QGFvkvHCbNZrZxAFJekpNMmNktytxFa
	jmJqp5B+HAbGMbVfN8BCi1EerdQNUpEFu2RneJ5KVCy9Vj65TceBAoj/WVc4cUfBC61u3MorYtt
	J+fK4tB78gta2G1PWt+8s6YDrThbu8k0zTpbvu6TxkyUScR//gyT9U2Y65CT3g4qwwOZifbGEnt
	vfxWImZXTz9nl3Fts8XJnhd8DVEph4nIfOcuYRtlTSx9TTxCh6b7ZzqfTBJCyhdYg0yo/jrh6XG
	PNArIYBaKD2FOiwbuRzSWKyRlXF48slsI0UUfR+ZWJ5AfwSPDsF7fbYFUeS6C/Ejo9AedP4Yj2d
	5sPiMtqPr7p6xOLkUJyDHYAMjgqXl14vffGn+jWFChskx4F6PqmAvtClGtDS6knQ=
X-Received: by 2002:a05:6372:4587:b0:401:e4c3:7fbe with SMTP id adf61e73a8af0-4268b91b16cmr693543637.32.1797272928989;
        Mon, 14 Dec 2026 10:28:48 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.28.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:28:48 -0800 (PST)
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
Subject: Re: [PATCH v4 3/4] mm/damon/paddr: prevent address wrap in
 migration walks
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:11 +1100
Message-Id: <179727157118.125.16985240232662714689.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Honggyu Kim <honggyu.kim@sk.com>, Hyeongtak Ji <hyeongtak.ji@sk.com>, 
 Kyuwon Cho <kyuwon.cho@skku.edu>, linux-mm@kvack.org, 
 mm-commits@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, stable@vger.kernel.org, 
 Quanmin Yan <yanquanmin1@huawei.com>
In-Reply-To: <20261207151050.88453-4-sj@kernel.org>
References: <20261207151050.88453-1-sj@kernel.org>
 <20261207151050.88453-4-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ and Kyuwon,

On Mon, 07 Dec 2026 07:10:47 -0800 SJ Park wrote:

> Calculate the converted end once before the loop and saturate each advance
> at that end.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
