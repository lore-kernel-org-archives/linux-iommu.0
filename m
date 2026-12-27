Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798374753;
	b=GZ+6BvClGncWtIBh8sFJN91P3/seSQj5Z0PAJrgxx+NdRIecHAkmWqvQqDt/sgoXxBIU
	 ppnfUVuxfSxtsNO4jfmr+uOEns2B9l4T1hLMDuwMs1JHks+3dm8Zf8X4/6F+cPPY3Xpwv
	 MClMZMJRQzlLy7IrLbI7M77OyT5Elp6soMlXdww0Tywt/t4Gta5dA7TAqIm/pzQ1No6Do
	 MivHTjJfTMpws6jg/A4p8WAGNzJkq5rxWTSEPo1Bp5FbBcyEy3vy3afFWfxT55zaM/yC2
	 IF0jRcYFCjBZTopVd2Ppq0DyWcD5QeeNqhdwOIqu0P2K2rXr+grF+fMlV5EIbW8fdmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798374753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=7AE6sRlh0TNZlPGrh/6apkU++uuRW+dWb4kcAMC/Zgo=;
	b=GWP3ubzWxHrNxP+wWDYrx8HyHB7qGWALSI8r2WdAH+FXgXrv+WG6KIbs9GYB+hM3NGhq
	 wNAkxQs2HZT62iahGKCERFgHSBtkyMh/RB4faeCvko2H+u9/uXo9ubwLrYSqMB4kRkRaW
	 Cr5VW9PWvmCpPcFo7ul29WQI/MmjOUOY1JyR6yGW75i3Vqygi9OgDzz6TXqxeDdrbcRwA
	 ckXyOs/gHzU9rqpqDBldQUl3KOEwiTTmnTpQhIyDR8blxG4Xa8qicvMo8WzP07xXr3uTA
	 GjQOEqOpPcc3ZwmbBgmzPfm1B/PUWZDEQSGYrRbxqVNq1sNtnTW19gGiisga/LeoVcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mRwTRAAi;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0459C606A31A
	for <iommu@lists.linux.dev>; Sun, 27 Dec 2026 12:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0459C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mRwTRAAi
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso2081234f8f.2
        for <iommu@lists.linux.dev>; Sun, 27 Dec 2026 04:32:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798374751; x=1798979551; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7AE6sRlh0TNZlPGrh/6apkU++uuRW+dWb4kcAMC/Zgo=;
        b=mRwTRAAiMAmGHIX2dA+1akDXZeK6aS5jpvoLa69XMSjGhD/5MRCJIlWIKs5W9lhrd1
         Fx9dAM6drcusLHD/etU24PythfGFfPHKinUYKbM6uwcZdJwh46bzGLOIl5HRkYWmXVXm
         aF8AUolf3vtptSLpHAkT+4a/GCeghJHNCsk9VWrK13/Wh6isDU6vLNM08U1zqlnPsNJI
         fumpiLs4S8LGuAOZf1hhl63Q3888+PZ8wGj3gpTKdjWgEEboj29hWOHVm3SNeWHueCOy
         X9k7uEjCSpzF1rms0VWluAQ61caoG9wreTAcQUO/7t2kN7fJol13nsLNM3mVG0NJRfAo
         kyzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798374751; x=1798979551;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7AE6sRlh0TNZlPGrh/6apkU++uuRW+dWb4kcAMC/Zgo=;
        b=qyQoLNo74jXVvLyCeSGfnwqjeVA8QfAshDr6eBbhWWYUBpTBMQ73I9SqrJ5zMJO+ES
         BX8oZJEjdrEUmoRoaRywnmbimURCYDVvRV/PHAJHPJM5ORQXo/w8yThCh50Lkk3FRbif
         MYbXXwXIdb2dFHqhIwRQVCk+Nwf9aBmIDaooQ4SHrdP3wPcc8B2HswrrEnNvpjRWfjJO
         TcZeAGDLai4GQbN+VfErkBbmnHbA6gTLZMdbbm325N+dQIdSXCIdPJ2sy+Bcp7iKJ5jO
         S3mD14tUD4drpdcp7qI9tEPHYsTBR77syJNdVzTT6YrUGDlSy57dF0fQ6GqCx/a0+NCi
         mx7w==
X-Forwarded-Encrypted: i=1; AL+hErFNvClZw8x4eWUw6dWevZnfk/NS8cSbxzOHsy2AjuPLqF/n8FaiEQbJS4miw8VUBcvz2BdYpw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHNASEiHp/zMmmvJ039x3aVFrpxxrdjGfX0K6mOxkEPbhG7EuFz
	G3OYpAsFDEHf4fAjQMeAQprICPbtfuxXNEBsMRskLa5cpEZuyQZp4P2Y
X-Gm-Gg: AZFdTZffFcxHryvQ2KIN4EPS5P6uaKod45yz9xSNUTCIsI7zdZvBqVf5BFOhCxGoCK9
	Y/5TGVTLhMr8uZaf7UoVs5FIYASXNfVAX2ZemTeHfgeHdd7Z3VfhDi0sWFm4e5IgPFyopDGtw4D
	UR44dUd42Dj43p8kY8QZ8YXOcQbwVXCYRFwlLtH4286ps1tTSI1BxG3ZotiZL88mNWGkDxBX7I7
	DMtfhD6QQHDnZeKcr/3JEMG2Y2eRInPVWSFH9Hh9VJkuUvcyh/v2EEwdK8l/RcMt0hQfDEgUzyu
	LQO8tfOCjIqYsMiF6eWtknqJ9SLosvDd+lRDgSS5Vtbo7Wd5rkltpWyJB+PktoJ5j1F26vvJ2cL
	cvUrSH/I36zK7PXxCSFW1pnEOGW5i5s1z2MS5XmGo6mhkhkdm++sxR4jOPJ1DZXt/msGBd+bh0C
	MKwyrc7cgQ5r3fqkvB0zoKi5ISyvuyGVcIJlOwfI7fYs9IkUrQvbDXrdHmwfAkElP8w4krt1P4c
	X7yXvFRb7MJ/6M3fPbtPa3EfyO6NnXcKvd7HvCKMltkDw4vwI3uhXYwYGSFu3yAFj03idIWi3c5
	kSNgkLF9CcQYiAYP8NmhfeLFqnL4HyYQLYAaLv0geTS1joM6IQ9mlJVEJFAmRL8D6iUXJRwCR+c
	WiiABQqrKmb9nwIHEo33gsRqa4ttM9kuT
X-Received: by 2002:a05:600c:3e0b:b0:4bd:d16d:70c0 with SMTP id 5b1f17b1804b1-4bdd16d74d2mr273750055e9.1.1798374751207;
        Sun, 27 Dec 2026 04:32:31 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm448082705e9.10.2026.12.27.04.32.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:32:30 -0800 (PST)
Date: Sun, 27 Dec 2026 12:32:28 +0000
From: David Laight <david.laight.linux@gmail.com>
To: tan.hu@zte.com.cn
Cc: guoren@kernel.org, alex@ghiti.fr, aou@eecs.berkeley.edu,
 cuiyunhui@bytedance.com, dai.hualiang@zte.com.cn, he.yilin@zte.com.cn,
 iommu@lists.linux.dev, jia.yunxiang@zte.com.cn, jin.qi@zte.com.cn,
 joro@8bytes.org, li.hao305@sanechips.com.cn, linux-kernel@vger.kernel.org,
 linux-riscv@lists.infradead.org, liu.qingtao2@zte.com.cn,
 liu.wenhong35@zte.com.cn, lv.yating@zte.com.cn, palmer@dabbelt.com,
 pjw@kernel.org, robin.murphy@arm.com, song.yuna@zte.com.cn,
 tomasz.jeznach@linux.dev, wangruikang@iscas.ac.cn, will@kernel.org,
 wu.yong11@sanechips.com.cn, xue.lei1@zte.com.cn, ye.zhihao1@zte.com.cn,
 yuanzhu@bytedance.com, zhang.cheng35@zte.com.cn,
 zhangzhanpeng.jasper@bytedance.com, zhu.chaomin@sanechips.com.cn,
 zong.li@sifive.com
Subject: Re: [PATCH v3] iommu/riscv: Use 32-bit MMIO accesses for 64-bit
 registers
Message-ID: <20261227123228.03335e23@pumpkin>
In-Reply-To: <20261226083806.1182153-1-tan.hu@zte.com.cn>
References: <CAJF2gTQmcdFODc2Z+6ehR7TEYeKSUX2f37aSqBN1TzPooy38RA@mail.gmail.com>
	<20261226083806.1182153-1-tan.hu@zte.com.cn>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Sat, 26 Dec 2026 16:37:21 +0800
tan.hu@zte.com.cn wrote:

> Therefore, from a compatibility perspective, I think that on a 64-bit har=
t, the driver should=20
> access registers using 8-byte accesses by default to avoid relying on the=
 correctness of the=20
> hardware=E2=80=99s semantics for two 4-byte accesses.

I don't think there will be very much difference between the hardware split=
ting
a 64-bit access into two 32-bit ones and the software generating such acces=
ses
in the first place.

But I don't remember anything in this thread that says that the hardware
doesn't have to support 64-bit accesses.
That doesn't mean there aren't broken implementations...
So always using 64-bit accesses is probably best.
They are likely to be considerably faster than doing two 32-bit accesses
in software for all sorts of reasons.
You also don't have to worry about the cpu changing the order of the two
32-bit accesses (which the cpu may be allowed to do).

I'd imagine that a most of the write accesses are actually done under a dri=
ver
lock and when code logic stops the value of the physical register mattering.

I'd guess the main issue is reading counters where there might be a carry
into the high 32-bits between the two reads.
There are all sorts of schemes for getting a value for the counter that
happened between when you started reading it and when you finish.
If the hardware splits the 64-bit cycle you can assume that if the low
32-bits are larger than some value (which might be 0) the value is correct.

David


