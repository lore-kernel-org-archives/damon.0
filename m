Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797091288;
	b=VNh0TnbZVVtkOh3MBpXCtVXpFsmPifCDlHplahTTghoX9XOEyiwffvt4MbWd5h+WRxhm
	 80TRq07w2s7eZOILnoCj2AzH6/5iHXmBUsW32keCCjwv3vp03DOjnHku6KQ6ukp8E16q7
	 k+LnQwDwjB6sNHSWOqU++EiX0q72sRZgD+sBGXpuSHOTAWwk5I3Jun71APEv8f0VcDpac
	 84ehwXs61wQ64iWCxU8BEy5TRQmi92SA91HkAFJO0oW6YGaXcSZqnDqwybGkI5ieKsl3Z
	 3OgF3yQvhNZnYFQ/Tcm17rmr7MEjQbNcK9IBtVXK1HTBVB01EmgsS8XyK61DQ+gB9uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797091288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=ynnELAAzkDCTfvfcC9K8I2Pp46JMtaAO5AZkMdvmP6Q=;
	b=OwO8OQh9N8FOoXka2bH/aIwZO7BU5e5ljIA0tt7lcgAWMim7lhKWMCZVnjaSs71bmFbB
	 wz3EyDHqEpdzizCd52I0ychKnCWUocrCmZrQMApBM9IeU7ewbyycJ3jCdXDWyMEXepaoO
	 wmC3g9DjaewZJWtixjX/aXiTaMTZbTKhXILDKLRS2CybcSttZ7Box5ErurOKJjI14GK63
	 8bWqrf6Z546+LjxH91fUICQ0tcjOYdQF7eZpplsCaEgidcg9ec1UmRQX1YdHDIrUO1PQW
	 jVBNEgVUsm9iKfTEvfVEoqUpiUzYTdUERNRSRXx8MReDwGwaW6yR8WGOdLPFi+bMMZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oWjn0IzI;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD622606A334
	for <damon@lists.linux.dev>; Sat, 12 Dec 2026 16:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD622606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oWjn0IzI
Received: by mail-pj2-f4.google.com with SMTP id d9443c01a7336-2f0440f49f4so22563505ad.0
        for <damon@lists.linux.dev>; Sat, 12 Dec 2026 08:01:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797091287; x=1797696087; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ynnELAAzkDCTfvfcC9K8I2Pp46JMtaAO5AZkMdvmP6Q=;
        b=oWjn0IzI18ac21MHmNcfjZ17dEpy05JlGBKKRAIxgzRlfq7Vzw+pTpPES10pRXWr3Y
         lUdpVG6Yo4VEBhUbOfryHLUesmX7Wun/tvhSJaOTvwC5XMMoMSFgPBmdpXRlJuq3/e16
         f0c/SbCA8ARC3kE2qmPVnjaQvBt+I5AH0O1Pr6nX+4Ecy7v2PUzfBOxdFXKamLHBNAwb
         m55/UpYpOl6hq28hY2oeIebanWPg3HvpmArBRxB38vzIcq7SkvSHR2xGNUs2gKYuKhdt
         8TkVtP0jh4UHcqSvdjBssBnOvGPCMNRev/E+GIr2mNeX6OTKGwGt89K7nRGiBXXSB9pH
         C3Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797091287; x=1797696087;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ynnELAAzkDCTfvfcC9K8I2Pp46JMtaAO5AZkMdvmP6Q=;
        b=qTkoTkY0kHMyQI2aRMLvmKsfxLsUCbSI8O4tL41MZthW8EXlWJUpPbXNX81pqehPqJ
         3e5tXk/IeP7OCzW/5YhnW+tUtHBhNyH7l7AFU0OHvAq7z57j76TxC/h52TYuV0oC7g0P
         6lCKLlqmOSxrkty38pTWSlN3F2+LBCw/pcKcGwmeXaf/Ol9DGlbXic0+Rgu/dPzxxvVQ
         dJYWunSkAYE3zIcpvkGvAos5iyLFNS4zitFP2sk7wbcsmyWLdWfh41ICQoCTE4OYGxKU
         dWD9H6/l1DzN2Em5SVV1It7Uqy43b/J9RQUPbmpuPzPCJo5M04Qm5KzfQ+M5dNdyAqQp
         MWGw==
X-Forwarded-Encrypted: i=1; AL+hErF/2HMfEg7YtecjATblJ2t8GNxBKG2yMsFmFzWP2T7rtfbDazvPombc1EWR6S2sUGVK6GC4ag==@lists.linux.dev
X-Gm-Message-State: APuU4Z+75EjKGHfDWVL2yyHyMrupEV5dfx6wCil7D7mA8kH74/T7j4R1
	NFU4+EwPMAqMsnMXTTAXaHRGfSK5sspax0QoqsPvnOdDSKPgOo83aYL54tAWb1LHzpLIgg==
X-Gm-Gg: AZFdTZdhB6ilNmfH4X/3JJf64h/v6mJDrVTBJLwYJBdE9rb7DNWWZcOyxLaN9hQEKpG
	cFrhhHFW0LUkjKYbOTQBom38RKmUfa75lApFDWpScRnBjzvjxaVTEJWpZlwnuA0Wi5fUAIYmyzp
	bWadeUSo7moVeQ/24tpnkwGDfiN1uaqoNnBS0sJLo/ugPz39+xWiFH31wIdkCuEC19LioHcL+j+
	WG2Ja7ORt5sI0s5OAeeXqHtkOJqKCc2rVuB4v8sf1/rUZeiiGRQvq5XyrQgegQSY1nypdrL5uQ2
	QC2ykG8SCk0XngHLI8YzShwdTG0bn5fOK/tlsaXl8VhAlG6h/lYcLJKVG/ADmlPM9D+rCd4Mory
	t35T+2Pjj6ptbLIvFZ7c7efjHj0TRfBVFY1ZpZthJoGKhJjnWBuwugGZIQkxarVgnNLyt6n6RIJ
	QWB5026I2NUhYndbrHoc4F73CIPDhFWnW6KZWy6YGqkHsBgGSUIZt9e/YH6rH5/pQdsnLQk5bW+
	v69tpwNt1QLavjNgSlR0rBpTgkvwRGdFrliegyHZPvlMz/vF+v3bSDIoKwcYkBFHUXeK7bJvhbs
	1dUXvdGtRD3RHpLkhp3fCZ8ECknwuRA7CjifcXDJmP5hNlAfZaMtuXPTWtcpvtBMVRXniFyfDbZ
	n0Y/JglNQoZ0EswbmaRwjG9KCO4stHArvHlXFqZEP6GyGADa/cFeE90Am7P+26g==
X-Received: by 2002:a17:902:d50b:b0:2e9:3dd0:c8d with SMTP id d9443c01a7336-2f4a93e8745mr11312985ad.14.1797091286949;
        Sat, 12 Dec 2026 08:01:26 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3079f6esm5119075ad.24.2026.12.12.08.01.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:01:26 -0800 (PST)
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
Subject: Re: [PATCH mm-hotfixes-unstable 2/2] mm/damon/paddr: return pfns
 covered address from damon_pa_phys_addr()
From: Aveline Noir <jm5905938@gmail.com>
Date: Sun, 13 Dec 2026 02:59:08 +1100
Message-Id: <179709114890.5.10327300832805629412.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 linux-mm@kvack.org, mm-commits@vger.kernel.org, 
 Ravi Jonnalagadda <ravis.opensrc@gmail.com>, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, stable@vger.kernel.org
In-Reply-To: <20261209142639.87202-3-sj@kernel.org>
References: <20261209142639.87202-1-sj@kernel.org>
 <20261209142639.87202-3-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ,

On Wed, 09 Dec 2026 06:26:38 -0800 SJ Park wrote:

> Fix the issue by setting an upper limit of the physical addresses.  The
> limit is set to the highest address that pfn-based conversion can be
> done without the information loss.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
