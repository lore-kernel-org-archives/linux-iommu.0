Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795945115;
	b=aQIondysuKC+bmzQRVeTWWOGaOldp9Y4/ZAWsDSfhu2DXYBFYECHNoBjtWLSI1L/WTl4
	 y2ocAoTB3EynfGEoYkX4udLWS/aPROoScDN0JsRiITkjkbwiSq4usKLYtBMuMW1pZK7g4
	 bXMNE9ecf+ex8ZAO4d8u8II/U+yFnQsa/lgmmgHZ0dvycvHHhl8H90j5JLVQPLV47DzY9
	 ifRNWDRDtTyAjIlcYuVRtC7NPGreAkoRLJN+JC2umqNl2rxWg2bSIoDTd24zbImBAsJzB
	 0C09EAHMK04L6+zrXCLZaP/1PSMdjsC+zwF7hB7HMNSLaOVGza3shadGx9cJmYRC5+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795945115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Content-Type:Content-Transfer-Encoding:Mime-Version:Subject:
	 Message-Id:Date:Cc:To:X-Mailer;
	bh=RHw9mRGDQ8OihYPBsAutX8aFwDq+KGLyaDqzyUHqSpU=;
	b=PLLCGLwlv76TE6JMXrI10K4GrfWuhgTngIzBXDfcT9mq8VqTqTYPwAoGPteEGHTadfum
	 1toiWqrcbMbke1c+TgaVRHm56bTXpFAIpetTaO6d6m7U76mHz+AStxgcRyJgRF4++dZu9
	 t2pg1R83gf/PGxGUkmwLUAmvJPsT28cXaGfcAfWuS/MGyF4y+q3X/NPFbmW1bD+EYqJrS
	 NTJ2We8PKKiedwyy3CFSI4zyHIJ3HSg7AGGaAc0cUThiuYmzvND4/dNmJx/8AMaL7FDrT
	 9tIdd9UGZOI97w1NfXVs/AYb26y2XuR0EUwPO5LYW2y6G2qWmgu2QVSkmQal+f2Ulgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Npce54bV;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1969606A31C
	for <iommu@lists.linux.dev>; Sun, 29 Nov 2026 09:38:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1969606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Npce54bV
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so8590138f8f.0
        for <iommu@lists.linux.dev>; Sun, 29 Nov 2026 01:38:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795945113; x=1796549913; darn=lists.linux.dev;
        h=to:cc:date:message-id:subject:mime-version
         :content-transfer-encoding:content-type:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RHw9mRGDQ8OihYPBsAutX8aFwDq+KGLyaDqzyUHqSpU=;
        b=Npce54bVtGjrytcrhbWwolQpQgGm/1k2R1CiDrs3xTslX42uX87+F/JsWvXCL9NTCX
         pXn61ihpzbwujljp/hkOfR5AwsSGVEOJ3flDnVGVIjenZfbZBc/tqD2k19pBwPiYguI+
         88AQJB3AJzmKvGdXnI9uxOPFW4nRblUw38UAnjlBOPNVJpNtHODziRygEhtuJBHq1jEi
         DIe+Y97RLslFZqM2WvbXTkCFshPPqDoFmzi8XCl6B8P9BTy5DJAdeOOModR/5cIJX1pM
         PAQlx43jEaRNs7AaieZ1MHAPW1OwZG36go9HCQXLv3nDqNZ1DgoPF8k6c///ReI+xDhh
         ck6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795945113; x=1796549913;
        h=to:cc:date:message-id:subject:mime-version
         :content-transfer-encoding:content-type:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RHw9mRGDQ8OihYPBsAutX8aFwDq+KGLyaDqzyUHqSpU=;
        b=DDuURp1L9QUy6QYs6LfmiXWikiJsMxI5TTVx7gT/iFqrL/FJxv/cEeF2xEOPfePrrj
         uq80qDD2PUpbcCD9TYa+tTFN1afoApWY7SwThHXhyJMzQ28bHYvYlSSNic3KaoT71Uoc
         kYfiEgow74fe+fUdj5m+8RwiuJzdEtgovjwikULqvo0di4xbcB0aiqd1CGN2c3UTMTt7
         PCPf6I5ohhyocw/3w8BGxCRw9d8RTmUqUiMvnf/Rx37jsoKl/fvaOjI9t22JO8vmy8J5
         NnH+e3A8M/xfvdxSZ5dDc6qCDtT/hMO7odiGfvsATzGgswsKNmRP2kj7Io3VXyXeCvr1
         z90w==
X-Forwarded-Encrypted: i=1; AL+hErEzyaMLj0+4jCMCfK3ANW5iVQtTx0PwiFnPzdNP+oPslmLuT9mGFri/2iVMJUaC0Rpu6HOdhw==@lists.linux.dev
X-Gm-Message-State: APuU4Z8ZfFVRhVxFVqi8x4zjzCkhugF7urjeOY9VKvI+pVFrThTri8gn
	ii07FoVHKy+QZPzFfAA46WDcLiZZhfmAHUSWZR/DgVTB3f9ZFVUgqLs=
X-Gm-Gg: AZFdTZfpt7sUsQJhLJsYfBsR7wTjqXfGR2OBYomXuJ+M87Vi6ekY78w8VfzviOdvvme
	yDbpqpsz/eziLT15BCH0GkRS81G1MKiuSpzzyyLfOGAYs8pPsOrJrd9Ux9wKXwW/Q3DyYntyFLA
	x0Tq0BOCszL49s2N5mkiac5g0V1hwOgKrgHHx8JgrSiNynyYeLN8llLC2KF2cqWqZiZ1yx2iPP0
	v1jMefbA9S+RJCTrdd407IFfg0wM/J5zp6zUMUOCVXwuetdTOjlP/t+4vuz0XhmvNamN3gGFXhG
	NjMixsLnGBYl4C+63NCEgSV2NXu9GxM/X5rWH9Tqk+x7aMu64YfA7+gRLl0OnBK2iDb6QSiiK9x
	Tfssqme0QGsiazgifLOVZ/YVcA1R/xiYd+9Kc3O751WTT3RL/z6hQ/Iecf26okV0rT1W+JjwhJ8
	+3uXkZ2v31K545hCAHJBPnB4QgN0q/fAOVKoevMFqcB+t3yL8hRcu+xyrgHEW85SjULPaDNI8IG
	LcFs2K9aGt2Ze9w+TwTDq2QtlHWkuiOVKWptZKZjtSkZcX0nsjn0LR0iTmvDEmSN19UvADnN1fY
	EndDKYNHbMh/R+HoRucrfm+UtMHP47Y/LZ8/1xmhjxI3UkafEoKqTdgJqDRNI/7fR7BELqWAIyG
	E66J6
X-Received: by 2002:a5d:5d0e:0:b0:48d:f831:2681 with SMTP id ffacd0b85a97d-4abb7d465a9mr65540162f8f.38.1795945112814;
        Sun, 29 Nov 2026 01:38:32 -0800 (PST)
Received: from smtpclient.apple ([151.35.243.10])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b9add26sm58407009f8f.44.2026.11.29.01.38.29
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 29 Nov 2026 01:38:31 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: rk3588: VOP IOMMU faults at boot while the firmware window is on
Message-Id: <16FDB47B-9986-417E-B081-89A381BE9411@gmail.com>
Date: Sun, 29 Nov 2026 10:38:19 +0100
Cc: Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 Damon Ding <damon.ding@rock-chips.com>,
 Jagan Teki <jagan@amarulasolutions.com>,
 Lucas Tanure <tanure@linux.com>,
 Jiaxing Hu <gahing@gahingwoo.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
 iommu@lists.linux.dev,
 dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org
To: Joerg Roedel <joro@8bytes.org>,
 Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>,
 Heiko Stuebner <heiko@sntech.de>,
 Sandy Huang <hjc@rock-chips.com>,
 Andy Yan <andyshrk@163.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)

Hi,

On a ROCK 5B+ (RK3588) booted from EDK2 with the display on, plain
v7.4-rc4 logs this around the VOP bind:

 platform fdd90000.vop: Adding to iommu group 7
 ...
 rk_iommu fdd97e00.iommu: Enable stall request timed out, status: =
0x00001d
 rk_iommu fdd97e00.iommu: Enable stall request timed out, status: =
0x00030b
 rockchip-drm display-subsystem: bound fdd90000.vop (ops =
vop2_component_ops)
 rk_iommu fdd97e00.iommu: Page fault at 0x00000000e6810000 of type read

Bank 0 stalls. Bank 1 is paging with a page fault active, bus id 0xc,
and never stalls. The stall lines and a page fault come once more
about 13 s into the boot.

This looks like what Jagan Teki reported for RK3328 in 2023 [1], where
Robin pointed out that resetting the IOMMU while bootloader framebuffer
traffic is still going through is a problem of its own. Lucas Tanure's
PX30 patch from 14 Nov [2] deals with the same kind of master at reboot.

What I traced here: the firmware leaves one window enabled (Esmart2 on
VP2) and it keeps reading its framebuffer. Paging is first enabled from
the IOMMU's runtime resume, the read faults because that address is not
mapped, and the stall times out. b10d5920cafa acks the stale fault, but
the window is still running and faults again at once. A 7.2-rc5 tree
without that commit logs the same two lines. Jiaxing Hu's patch from
23 Nov [3] does not change them either: both banks report paging
enabled, so its check does not trigger.

As an experiment, on a tree with Collabora's rockchip-devel on top, I
disabled that window, put VP2 in standby and waited for it before
letting the IOMMU enable paging. That took 22 and 31 ms in two boots
and the two lines were gone in both. The hack does it from
rockchip-iommu.c by writing VOP registers, so it is not a patch. I can
post it for reference.

Where should this be handled? The driver has no get_resv_regions, so
iommu-addresses on a firmware framebuffer node would not help today.
The reset that Collabora's tree does in vop2_bind() comes after the
first paging enable: with it the page fault line is gone, the two stall
lines stay. Or is the firmware expected to turn the display
off?

One board, one firmware (EDK2 v1.1.1 for the ROCK 5B+). The plain
v7.4-rc4 log is from a single boot; the Collabora-based tree shows the
two stall lines on every boot.

LLM agents (OpenAI Codex and Hermes) wrote the instrumentation and ran
the boots on my board, and Claude helped write this mail. I went
through the traces quoted here.

Francesco

[1] =
https://lore.kernel.org/all/20230330131746.1475514-2-jagan@amarulasolution=
s.com/
[2] https://lore.kernel.org/all/20261114133738.52817-1-tanure@linux.com/
[3] =
https://lore.kernel.org/all/20261123235154.315460-1-gahing@gahingwoo.com/
