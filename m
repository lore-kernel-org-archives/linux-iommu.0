Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798425955;
	b=tCflR6g86qDn+7sZptHLRZO30VqzQB7mKHzaeqG6+acHyP0ciFEgvnvMsyIebgbPGSHm
	 mBZgp/VUTXPXXxGHVzHqq+2RdztywMS9mH9qWbB3NJNT7KGl+7DI1B74YZSIt4QBiW7bl
	 2odrqDbH4tAUd5Ly3S06eEMchbSrHH4ejkxBOweAchFzIOnB9qtuX+2BjU+VcJ9McTxlt
	 S4wQDC+iq4WTT8yrvfZgXh/EnT3Wqri96apl+CKHwghqkq8kjzNYXvrRpNL3mPpIPvWn7
	 oEJzgQrJRxPvvQ7mi4X5CTMIMJxtcIugS5DHlFDqcCh9c/9pWg/Tsw3drlx7DkQKuIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798425955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:User-Agent:X-Original-From:References:From:In-Reply-To:
	 Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=+dZuhlSPdMRXcFQQlNozm6a5B+dZD0NvJKlyBabN4rk=;
	b=ALmHHB4tT9IB4e2qQjUua6GJDmxyc2tuHaomY5aNf5sRlXRSKpt76KBEwGWIpeOFj2oS
	 +RXKd33sccCfkvwL1G/WRiQ9btF2hvu+0peQklawlfVAwbKdd259kh5U0r1Ys/pNrUtV4
	 Jh6XrnK1EcXjyOylpNFEKRkKUT5QiAA6uOW6ekJ7DaFxccsmk3wn25yY8qHLfnJ6mtZKS
	 q53VBprnVRdm5za7JezMcqxLEmrwXJFALRkpXVYrJgbh9jfJue2duNc78ZC2Yq5ZesuMF
	 HaN1WsV7JqV04CpG8CdD3eoRWlIxXue95NFwUMuRnCyJssv+LyV5rtWlmQOdCWjcd4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=QdpeM10+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 065E2606A682
	for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 02:45:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 065E2606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=QdpeM10+
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b7a47e4595so44618707b3.0
        for <iommu@lists.linux.dev>; Sun, 27 Dec 2026 18:45:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798425954; cv=none;
        d=google.com; s=arc-20260327;
        b=D/Gv0dMyRC5tb6WSKQsAFFcxfYVO9bs2qyc9LGh0gGfrjWJpOlFVnyDXFFWDfosR3v
         tMz7jnrNZQacB2gY75Yot7hCwnlMwl16E6ldbgTtYESyPXrKrUeUSiBnzfTEoiYafkSK
         tbQWQwePa+16hoiIx6UIprDUJKBMD6ugORTH1xxrHy4uyuWfExZC9KtPKk8aBeH0pBNw
         wuKoq/PDEa3MJ8QHZWlUhtvdauOdyivEueyKM7MeRb90sZOc/joRV+ALf3ZHY3ae2MlP
         a/oAATGJKrbtaOzjWOSp0ic9a0CAvH00ap6aOaIL4n1JLyTk2Y3AUAXMY9tPRWNjzZgv
         VFdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:in-reply-to:from:references
         :user-agent:mime-version:dkim-signature;
        bh=+dZuhlSPdMRXcFQQlNozm6a5B+dZD0NvJKlyBabN4rk=;
        fh=/K36rMKaMM5Wi+Y5QfVpn9i+pWwBVVCWV/RsHO79DE4=;
        b=HHi9BuHHrsKrgrN6y1NskFk7B7/q2M1g5+szWV9n7EfsraCDcAlRxoBlXYP32F6QdW
         8EnoAExRTVhsoYbfWCgBiKmrloFP8HASIj18XGf62JWWvDV40D7yV+RO3OXLbAUwep/j
         FNGIgZn+Grj569ixYY4dMyeRLNdmY+Tyypa+Phy4qOqUVL+8VlVjSsSUiBIaFE5PNB/n
         hXHoSYJsbr3AKzCwGZDoBvZZvwgpGWK4iNCZ1GYF4Xc9nLPLGVlGsIcA9DMwhBOgrRLb
         WxN3V8GvsUa4nNCgKDpdAg5Ysi1N1Y4cVuApEgeKFIEEAlZdzrlL+b01VR6FKYyGtJXm
         xa2g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798425954; x=1799030754; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:in-reply-to:from
         :references:user-agent:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+dZuhlSPdMRXcFQQlNozm6a5B+dZD0NvJKlyBabN4rk=;
        b=QdpeM10+O2KtWdkWGgAV2+7B30kCzi631xLgBUaJW3gpqo7ir9mSqleFU04rUxPHj+
         DbmvodkedFrzVtsTn2D3ciduo5FesOJL8D5Mtv0lhjLZQ//RiFTPJqHe6HYng67vG7AP
         rJO/hy20FTz3TUOwfUxkM7d7EmkCU/opApgYrx/GPYzJiD3X1VDrjOA0dXeRDYtdvNGB
         JPYH1vDzvnW/ZCexuh+DothdE09li+w6e+XhEWdLjZovYn/XsCVkPh322+4v5/9mL1vw
         2pSJuOLmH4R5JrgJvl/oAyEtZVUq/9kP+hMabotvxgyWnjOruY1R1NSSLn06Yyqv3x+M
         +UjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798425954; x=1799030754;
        h=content-type:cc:to:subject:message-id:date:in-reply-to:from
         :references:user-agent:mime-version:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+dZuhlSPdMRXcFQQlNozm6a5B+dZD0NvJKlyBabN4rk=;
        b=u8V9+OSINGiAwm9JaYWiklpkL/oJqmU8pJ2yAOFlU+8R4geHzNqA2Yr0jEPpVeGYE6
         3KjkK0gHDNByUBp0jYLV/drVDwa2yTf5eHAFAm4GKSpptYlYE35+h8dDGnmtnHQucumi
         WMTwV09U07DmKFEoSegUVwjUfvVgqS63cbW0Y8NsKMac89M0e/sYEeuU+YQh9MDR8OeR
         1kG0Y+GnHqWpC/5rO78O6Oory0Rkj62LfS0OYZY9EATBngj+nNlYX3ut0w9vwJsz9ZPo
         MIS9SjzucHN3xi7YDsXO1MQ8uTtfSLXa8HSSR3nyJpe+wYYx72MJ7xwciNlC52lpolRS
         WSIA==
X-Forwarded-Encrypted: i=1; AL+hErHI7hjigCkLaVLIH9sh9j6sJzXgmECdqnNdpsnEN+yUHZ9GdAO2zfoXRP23sTY+yURV1Z2xVw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEl/HCJ4swKWpW8YiADe9/EO+EaUhRT63nKq1BPZnyODZYHmKwP
	wKODkE9oTAlumJ1iCaabnz4nO2GY7/VWBW5V2rgqDriDh9GH4akR9HJSoIMsGUprWS3cTI6SuON
	0PLXteMqAB1JpLkPijYTlRJITAJvl1++iGRPbQmslRA==
X-Gm-Gg: AZFdTZdQmk5zkujR6UGbV3DwL/a22cwu5YmvuAol/YS/orOG1QeAE4TByVPaYQF//mW
	D+0TQjBbU9T9wOWayE+BxFPJqa33FUpaJBdwt+qgDAgHtrD7YFSz9SvRaPJol+BrRzShOpDIG0C
	YSPEMt4XFyUUHp2m8bO0X1+UX0Ozb3YCiDy41dvDmDI9ES+9JQ9yvkyPObnfcU/s0cizVmgAZga
	rdY9eNxC+vYV0fflsc/bObGr63oljM9nEhl5C00rMucZoIyp4lHR1xzAvSBdr4ux428nGqszZbj
	GCXZ5vJBSuFKiyGdgXy/yBkOzg0mRsckr6nYTlmoHiZoP3pG7pUxI+Az8Oz/9qFCTOeKWDinIyf
	f3Ao7ia+AkXLEikuV2Y65F7Tqs4wIScMXiafwZoEz3BNFdF+VtIbyP1sT
X-Received: by 2002:a05:690c:39a:b0:895:8474:3c6f with SMTP id
 00721157ae682-8b918f754eamr64838627b3.0.1798425953874; Sun, 27 Dec 2026
 18:45:53 -0800 (PST)
Received: from 44278815321 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 27 Dec 2026 18:45:52 -0800
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
User-Agent: Mozilla Thunderbird
X-Original-From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
References: <CAJF2gTQmcdFODc2Z+6ehR7TEYeKSUX2f37aSqBN1TzPooy38RA@mail.gmail.com>
 <20261226083806.1182153-1-tan.hu@zte.com.cn>
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
In-Reply-To: <20261226083806.1182153-1-tan.hu@zte.com.cn>
Date: Sun, 27 Dec 2026 18:45:52 -0800
X-Gm-Features: Aa3M54r_H717rz3D2Dtue6ETX7Al_So8fTyjMSYp3e0wSf6cVP_Nb5k64GEpssQ
Message-ID: <CACnXVnfYK-pV9CJcUc-1-is7BFq1PeZV6KtM_7U5hfhx1ctG2Q@mail.gmail.com>
Subject: Re: [PATCH v3] iommu/riscv: Use 32-bit MMIO accesses for 64-bit registers
To: tan.hu@zte.com.cn, guoren@kernel.org
Cc: alex@ghiti.fr, aou@eecs.berkeley.edu, cuiyunhui@bytedance.com, 
	dai.hualiang@zte.com.cn, david.laight.linux@gmail.com, he.yilin@zte.com.cn, 
	iommu@lists.linux.dev, jia.yunxiang@zte.com.cn, jin.qi@zte.com.cn, 
	joro@8bytes.org, li.hao305@sanechips.com.cn, linux-kernel@vger.kernel.org, 
	linux-riscv@lists.infradead.org, liu.qingtao2@zte.com.cn, 
	liu.wenhong35@zte.com.cn, lv.yating@zte.com.cn, palmer@dabbelt.com, 
	pjw@kernel.org, robin.murphy@arm.com, song.yuna@zte.com.cn, 
	tomasz.jeznach@linux.dev, wangruikang@iscas.ac.cn, will@kernel.org, 
	wu.yong11@sanechips.com.cn, xue.lei1@zte.com.cn, ye.zhihao1@zte.com.cn, 
	yuanzhu@bytedance.com, zhang.cheng35@zte.com.cn, zhu.chaomin@sanechips.com.cn, 
	zong.li@sifive.com
Content-Type: text/plain; charset="UTF-8"

Hi Tan,

On 12/26/26 4:37 PM, tan.hu@zte.com.cn wrote:
> [...]
>
> 4. "Registers that are 64-bit wide may be accessed using either a 32-bit or a 64-bit access."
>
> According to the specification, 4-byte atomic access is mandatory for hardware, but hardware
> is not required to support accessing an 8-byte register through two 4-byte accesses which would
> require additional design to ensure correct semantics.
I disagree with this interpretation.

Section 7.1 of the ratified RISC-V IOMMU specification explicitly permits
software to access 64-bit registers using 32-bit accesses. Chapter 6
further describes how software can perform two individual 4-byte
accesses while respecting the register side-effect semantics.

Furthermore, since you referred to Ved's clarification, please also
consider his other comment in the very same issue [1]:

 > It also requires naturally aligned 32b accesses to a 64b register to
 > support RV32 implementations.

If you accept Ved's interpretation that hardware must support naturally
aligned 64-bit accesses, you should equally accept his clarification
regarding 32-bit accesses.

The specification makes no distinction between RV32 and RV64 regarding
the permission to perform 32-bit accesses to 64-bit registers.

Could you point out which specific register access sequence in this
patch violates the register semantics defined by the specification?

If there are hardware implementations that cannot correctly handle
architecturally permitted 32-bit access sequences, please share the
details, including any relevant hardware errata, so we can discuss
how best to support them.

[1]
https://github.com/riscv-non-isa/riscv-iommu/issues/765#issuecomment-4799890318

Regards,
Zhanpeng
