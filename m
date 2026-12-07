Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665228;
	b=ecHohRwKHBOK+A/G3SG17O+CsGSjRJgO0lUX1a0K7pQN71KWmvCLvcx7mpJLy9N0S2la
	 huOcppzxQrKlajD9/j390t2VNzv+HSC9KzN5g6uWTbUBNd+pAZwPczYPxP1E/vwd4Bj2W
	 cXy9iUOStPriw5GD5U3RJznkR/oRYTMJn6ewQQgXLKvors8uNCoUfKYGvIuchEao9Be9w
	 DL7/nHW0BDtkuL5XJx7blWjsG3RS0Zm84iE9dFAdOZI4nTpAwbcrAqjFjD+LLScCrMG+U
	 eNVfPFkPyNxHoXv2t3k+lVi0kWb++n7a5pnwYypFyINrxN36WjUhVsgi3Adk5j20lQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=YtDjNoXl8Y1/0dbJKqzyyotjlo9g8/VOsSIcYqBUDU4=;
	b=sr20S5aRVCXFQjFIWolkmIfvY9yZv3TmLo/3rfW+IjjcUf1FzjbAv1v0xmUoHOjPbbP4
	 m17NJZc0/jBxt2/7CFNTqEW0lekHGGBxdcbaWCKdmLXtn5NsNAM0QLvf8qfi7DWXSTh5+
	 HjLVc8eg6vgkFOMsgbU5JmiOtGGrfZXCdGSTk6RCVWSFCw9RfwyGkjKCPEVyeFm4Ys2YS
	 0NzBzU4sMqBhOerqVioM56vyOIeft7YIlHFuDsLk/PKtL8mpVtBWEfLuIoSG/hZB0YwB7
	 2Wnw1KBSoWwwh2rZgzySELGrdsttZ7o7crwPLv1FUdrqioaClIHQBjG5mxjxRJFrHUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tQoa3BKK;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3E03606A32D
	for <linux-btrace@vger.kernel.org>; Mon,  7 Dec 2026 17:40:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3E03606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tQoa3BKK
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1aefd1bf74aso57040c88.1
        for <linux-btrace@vger.kernel.org>; Mon, 07 Dec 2026 09:40:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796665227; x=1797270027; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YtDjNoXl8Y1/0dbJKqzyyotjlo9g8/VOsSIcYqBUDU4=;
        b=tQoa3BKKYeZ+lEarRfr9zonNWUrMr2cQD9nfFYpkW+u2GPVdR7yoN+xHX0rgkv4KCu
         NRpO2f5WSI5Pd8yuwyRBgoyviOfLYUGG8y8b0058I8eHvy//Jn2+5RVutximvsohChbu
         orWRJl1ZphC6i459VbxWSHixzl+r7Ng3goes3q81VjEkiMCg2qVvXM9D9LVI78FkE1wc
         y0uSbQe9XM85Lh6NJvPlQnaNKJDrZIloDPZOG/iZV6tq604ExMWq+C/ihfAREuAV4+Vm
         q4KAQcQsxJhwtYrzAG7vQ2HsI8EAyJrhhQ5+y4RwZVIVps9fOZQCmeo78cBx9dw3bMNy
         yHOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665227; x=1797270027;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YtDjNoXl8Y1/0dbJKqzyyotjlo9g8/VOsSIcYqBUDU4=;
        b=gBQhG9h4drV7nvI6H3ypWPipP4DJXUBLObMJ6S1G0MCpOUxnJOZDgrV5mXdBPPWBym
         NSWQoMrVfLN0w02pH3eLrfDO1aD0ZeL5WLedNBPkyrYq3daf+UbU3mAQEO+EP8hY6OCv
         c8k39Hrd1Y5hxcF/qELjceWQF0IDYYihQhR5o5oGbOCBKt3E+zkBNWuhJl++tuK5Gh2P
         d/71OcnKxLl3w7qrT2ItrW4B2NNCYBUBH5K8rFWWVg1motp0Q6to3uinrjo4mpnudXrN
         N0MnRyMz7hMiw299YtOQ24QvoFNKDAUHdT6L/cDBYAIjlnJpNmpnFA1nvh0ieIBlYtgW
         uFcQ==
X-Forwarded-Encrypted: i=1; AL+hErGH5VCQHST3tdwfLbuHjf0tmjdoZNMcXT2ytSC0FG3spFI7udC/XhJ2DRdyrWI8xMUKBKpwy/Yq8Ab6IFs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/0EU/CaBC/eR3u2VxvNYJehEGIBjjc4/EV4sKbgiwrnu4XWfJw
	jpJgGNEiqW4ByxFw9JNxU7EDdE3AQezR+g1I8Z1d+mMFfbt2fwFjlRiWrN9caw4ItEM=
X-Gm-Gg: AZFdTZcIBGP9U1yq45fGpFAiFebyr67hR05xZloQ39TBvVnqWNZQmgE9RXh295jGXJA
	4LP/yk8eEZpZ+HLGIorVuasDuhGJsbidApmv8RyeCULO5qJ/uuYDjdF0lF+D9i5fYozLD/71v6g
	HJxf2CV97FTAifcHB6SFSnPbFU88Lq1Fg8bdCodnFwevfKOs3siOkxNPBeZo4LL7Fnuj47FmbKT
	h+N0csi+zRbH5JJbK1bpVEYcPnFI48nm2zELJL2RGalyybWb3T8Ip6vHOvUfhFZbfPESjQXCe6E
	l59G57oB+M7VE5LMRpOJqPDv7P5Zn/W5lRzHKpgFIcCPJTvUa1+9qEmAKhY3ALX/u9ImnMTuqE7
	FeTGaU0ljBcRcoqzPVI+Axm79LRPL97jJiob0WkIK1AHs/m3T7UjPJxWpr+367U6oY4snxRhsCt
	4uKDn/2Mc4yKsc+9uJkFtz0H8hLvajFl411/BOVLubhbWK1X6bYNLKNEU9JRIvtW+MXuB/+h4Yc
	sgJ/kgU8+b8DWMndL4XzuAbEo4S4fgMAbFpsZP/0cxvId8oP9ngq5yuPKAiC0IDftgBTJh/1c63
	RVicQW2pzs8BsVxicWotkV0yQeQC0GtgTbexSw34Q0OeiciAva1hDlRoJyXQ8UKyDXSxg5RNGoO
	lLDCMfNPYvXi9vpDcaNUnP36ElCmXIngHUIsbzLoYkkXAINFs1yJeCzMjPBFdCLmw34AStQ==
X-Received: by 2002:a05:701b:42d0:20b0:1b5:d170:653e with SMTP id a92af1059eb24-1b5f388981fmr142616c88.20.1796665226638;
        Mon, 07 Dec 2026 09:40:26 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6455949sm37345252c88.9.2026.12.07.09.40.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:40:26 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Cc: linux-block@vger.kernel.org, Damien Le Moal <dlemoal@kernel.org>, 
 Niklas Cassel <cassel@kernel.org>, 
 Shinichiro Kawasaki <shinichiro.kawasaki@wdc.com>, 
 Chaitanya Kulkarni <chaitanyak@nvidia.com>, Christoph Hellwig <hch@lst.de>, 
 linux-btrace@vger.kernel.org, Hannes Reinecke <hare@suse.de>, 
 "Martin K. Petersen" <martin.petersen@oracle.com>
In-Reply-To: <20261124134602.153239-1-johannes.thumshirn@wdc.com>
References: <20261124134602.153239-1-johannes.thumshirn@wdc.com>
Subject: Re: [PATCH blktrace 0/6] blktrace: add IO priorities
Message-Id: <179666522561.31598.12650301379168225051.b4-ty@b4>
Date: Mon, 07 Dec 2026 10:40:25 -0700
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


On Tue, 24 Nov 2026 14:45:55 +0100, Johannes Thumshirn wrote:
> This is the user space side of
> https://lore.kernel.org/linux-block/20261124133553.152463-1-johannes.thumshirn@wdc.com/
> 
> It requests a trace with ioprios from the kernel and blkparse parses and
> prints them.
> 
> Johannes Thumshirn (6):
>   blktrace: sync blktrace_api.h with kernel
>   blktrace: add RWBS for WRITE ZEROES
>   blktrace: add ioprio to blktrace
>   blktrace: mask __BLK_TA_IOPRIO when decoding actions
>   blktrace: add --ioprio option
>   blkparse: print I/O priorities
> 
> [...]

Applied, thanks!

[1/6] blktrace: sync blktrace_api.h with kernel
      commit: dadf04683db7d85a0e70cebc565224b61b899138
[2/6] blktrace: add RWBS for WRITE ZEROES
      commit: 907015fc71a13c14f5c71558dabea83ebe064d43
[3/6] blktrace: add ioprio to blktrace
      commit: 8c4ce1834302f60b99fe23f35bc485a2fa1586fc
[4/6] blktrace: mask __BLK_TA_IOPRIO when decoding actions
      commit: 92193b00970a249cf6ce68a2df3722774aee9e6f
[5/6] blktrace: add --ioprio option
      commit: aa6acc6a1babcd173f80180b2b7d0d5b272ba258
[6/6] blkparse: print I/O priorities
      commit: e11406e56810923666333902b90dbe0eb6f8352f

Best regards,
-- 
Jens Axboe



