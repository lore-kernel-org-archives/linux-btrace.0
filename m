Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658023;
	b=O3KYiKfsdeGisHLLwtENsv2PG6Jz5li44J5eIxAs2wH3crisLuY7AROKHxnxAbDwaDG9
	 5An34t27X8BQWW9JY0kMyYbctVdS7cs6C8H3tZ86eixJDAAsGWks+hYG1JG18d/K5gsn3
	 we0o+hlJfRtLs7IkuZMSE4C/wZR5FoFdkwPBWV39GPl8095vu73LbIyU8THdIItHuv0Yx
	 1kA5VO6doz9HZjEuEGYp+LI5hNB7JWZPo3ApeSuYqLxkzSKsbY9w38sbCPN48knjYk5HV
	 lpDgcnFoLZvLUPVbeWIt0zigDXsbvwg0B9XdNNnZmhkC678uEAJm3kudAI760S4Pvcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=GCB2xQ1oIVrv2mck2llA4c/861IGP2qiqsez90UdrC0=;
	b=f0eiUGiN+TQsY5JWEdisalc44WRLmMchS2WM2kuR7HtTnutNGyYGecPzVy7T1oeUrrgP
	 ies0KvFh6zwOAB+AmeQ9D7sg87qhwBoD/EMzM2eaFHI7T7oxlhaTWOvVyG50rprsx6Esh
	 X9fIgKreXvmLClu3TCRiY1mXKvbwxLcCJ/sOCqTocaRlRh3Uo3EZJ7NOzwJvCtD460Q2y
	 O05nag1mNlCI1oReQrJC3uDshnFU1/RklbRNl8Di/zfCM+Cmjf77EE92wRt/Wt5wKJJCE
	 rajyTwZIPh3dMOlbObhJHZstIDt1NKkokdSv068Ceiat07wriKaEX6gbH3w3YBzVMBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=uY7d6CcB;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B11606A31D
	for <linux-btrace@vger.kernel.org>; Mon,  7 Dec 2026 15:40:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87B11606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=uY7d6CcB
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38692f62b22so7220755eec.0
        for <linux-btrace@vger.kernel.org>; Mon, 07 Dec 2026 07:40:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796658023; x=1797262823; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GCB2xQ1oIVrv2mck2llA4c/861IGP2qiqsez90UdrC0=;
        b=uY7d6CcBzjMaALooEAHbB0PJfAEkTwvcSRti9LnRiAJg++ayqhFTxaGuDSu4bE43wO
         mPwviI7Ym21rWKkeYRemEgI/soVU/c1mDMpCZZHWe9bQVfg/awANdErOcRcDBrStJmeF
         KsWvWHQGW9zd9LBVZ21S7iN7v6FaR9DdOgPj8Ek28KhmrHdLuPZKl9FKfP430FeyExEg
         s9dGacMjcQOURj3u4PIdU1t+bjsk4LKyytoXr5lIXGDtDeOJ6BIbsfFVWc7vSQHzrbJL
         afIzPD6ovE9L4O/Hlh7NCJFQK0Q8urX5FzG7tw84PlqS1XxY9U/xlIUQMFQn7Xwc+vgY
         /Ebg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658023; x=1797262823;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GCB2xQ1oIVrv2mck2llA4c/861IGP2qiqsez90UdrC0=;
        b=veR3BaN2BgNYyzYBcz9GmnQNDxcnGtiEzCqsotbWIePFTIkOtLNm5At3BFTXA3yBQ/
         jRjT4RTsQMlZ7MViqitzfyzeT6Xf1smC1yhCKRNcEQHDx7+GQjd0adUap7LbcdPYplwG
         /rs0CbUgo8VccXmrznmzrsJYgmusp/F6Vdk6tuUqdqfAMUrF8F/XJ/tMRKyexBhzQuAY
         LPtjz1/lr+68AQvlzwFXrFC7GmIWHE+rYoIFSZoYyRDL9EP431pFFL0Vyfd7mVntZtN7
         opbGi+e89Vk2lNEWl1o4RqRcDF2KZ2T8RkLO3s/Il7WHRilspeCqkGq0D1E+WMQYm92I
         SjPQ==
X-Forwarded-Encrypted: i=1; AL+hErGfi2sJIMrkgBqzVh6uYmgggF2QEOr6X2fWzQgKfXfLFc7/+MA7Jjv5ysB7ZR84D6ywqEr2aGnDAfosUeM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfSPIDUn2o5ECqRTPoowxj91T+xgZiRJafCTJvzV78uTPasbP6
	g7XbUrUNrBIhpHUVf09PJo03qmAjYIjitS82a8ArK/X8PLeozluYUTzrFsH5njxdX5s=
X-Gm-Gg: AZFdTZdva9b0cIf3m30BJiKZwanPu8bG69g4Hmvr3IstYnbuXgqSMDUA3JwH72pBJWX
	iLTTEa7eAHSvd/V/bvD7BU3r9CZtLZ37LK8L7e7kU8Pk0HpqHnCIkw0MHfjtcEfQHPB0nV2dbYw
	1vX/Zg86bEVIdYFZ8WqhKIxZYwviN1DC4zI+Cr9VsILYOsJO5D1WeReOlmxQxnTDO+PVAiA/fZp
	2HVLaezZ+zr8mJYtIy3flw4+ae90fD757cVMEx8xeeq5HR8FOUYGl47R1tUu4vey/4x5nW57TOl
	4FT+VSbcUQjjwuFkR2245TjVno7kDEOGK9+4ELTSwvbAzR7DCdipPMzrBHeG3Zzs7FarbEFKs9L
	SN+8pJWErtndXWcFA74yxwU4KHebaEm3gy7lzBdV2gnChvrXgJyUXRlSqKPhCXUfu5Y+kFD1cFp
	wG0XzdxPjROa1PlI9uBFY00f6a4nATs5ULkDg4zSjHd0mpVOb0Kjr9obd6IpzYF84r3+Zc8FFsD
	FlCyV5T81I5Cku9zC2Y/fEnJG/qNXDXbe6ZftCiyByqfyHBqC/eWTg4A03BV7eOsmpPA4g+/D5p
	nRcfGwW0OEfxu4QO/tGdJcOKk3YxRtFEBIKQyM0rIkCIAcBKAYyLcE3S2bx2rtU4cR1+X8yt76e
	fAgNzAcAGLJ35G0eQV8IBiy6Mk8C+I42Al1/9z3WYNio6e1OE
X-Received: by 2002:a05:693c:8858:b0:386:8d2:929b with SMTP id 5a478bee46e88-387521b6515mr11009005eec.23.1796658022400;
        Mon, 07 Dec 2026 07:40:22 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm43188216eec.12.2026.12.07.07.40.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:40:21 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Cc: linux-block@vger.kernel.org, Damien Le Moal <dlemoal@kernel.org>, 
 Niklas Cassel <cassel@kernel.org>, 
 Shinichiro Kawasaki <shinichiro.kawasaki@wdc.com>, 
 Chaitanya Kulkarni <chaitanyak@nvidia.com>, Christoph Hellwig <hch@lst.de>, 
 linux-btrace@vger.kernel.org, Hannes Reinecke <hare@suse.de>, 
 "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261203092748.1960101-1-johannes.thumshirn@wdc.com>
References: <20261203092748.1960101-1-johannes.thumshirn@wdc.com>
Subject: Re: [PATCH v2 0/5] blktrace: add support for tracing I/O
 priorities
Message-Id: <179665802072.95235.989728072606730003.b4-ty@b4>
Date: Mon, 07 Dec 2026 08:40:20 -0700
X-Mailing-List: linux-btrace@vger.kernel.org
List-Id: <linux-btrace.vger.kernel.org>
List-Post: <mailto:linux-btrace@vger.kernel.org>
List-Help: <mailto:linux-btrace+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrace+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrace+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrace+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Thu, 03 Dec 2026 10:27:43 +0100, Johannes Thumshirn wrote:
> Now that we have a new format in blktrace, we finally also have a chance
> of tracing I/O priorities.
> 
> This series adds tracing of I/O priorities to both blktrace and the
> block layer's tracepoints.
> 
> Changes to v1:
> - Remove mentioning of SCSI Command Duration Limits
> 
> [...]

Applied, thanks!

[1/5] blktrace: add ioprio field to struct blk_io_trace2
      commit: ee86077f8968ad8828c4790041186fa8804f3109
[2/5] blktrace: pass ioprio to tracing data
      commit: 73a7d01ca8e11936307cd13e0179b1364bc57d10
[3/5] blktrace: record I/O priorities if requested
      commit: daee6e1cf5f311fd69ab80e1c469cbc6309f91ca
[4/5] blktrace: decode ioprio on ftrace block tracer
      commit: 9f40b914674384654457c0506a4de4d1809f87db
[5/5] block: add ioprio to the bio based tracepoints
      commit: 537338f3ca7edc90776bd6d48cb4b38dc3da7aee

Best regards,
-- 
Jens Axboe



