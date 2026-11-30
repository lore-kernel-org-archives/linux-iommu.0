Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038363;
	b=HKDm3ctiPgjGDHg4W+T0qGNx+72Au0ckU55CUQFIL7o4eExhorcYH0pkHGp6p52WuFNd
	 WRJ83L3VceAvtHGrJYguQw/RWHNz9hXiEf4qLKGUtovjMWjaTGyrKyaZKVIeQ7uDpRxCU
	 x9dEYDrc0i64zc1U86267eou30AItsGDmawzlXws2iKnsY2mJcXoJ8kQYyT+VGoJ3AE/5
	 0a7ssB64vtzYWEhJMFyXtATTWQYS0kT8zlnJcQ+aFQTppdS3DiG1U8xs9s+Z47X39TSNy
	 9UG+7OtIZZkCEAq5R69bK3A2eTIZbHZIZW/slJ3kYftLvDoANFD+84DX11a74maulCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KwkXBOUCrVsDRlFstw5YtQ8jQhyGOoU7x/a/J4wWLIw=;
	b=GRyktfoRa7o0+sPryjp3KB4ElB7PLGztNhUV4jMtJXe7TaKsJABp7EAxvlk1lYHdpAbB
	 0qSXOX7wSfCTECAWkZQjzOdcMF0J617cdjPpS3cgUJH5R0VlXV8GKXQyJ6gSIyFG5v6am
	 iV2RSG47eFkDXy/p4P1xR0SXgZ3cpyJvsZI9cfae4EOMhFNnqc9I/v6Q+QrVTF9FXhjks
	 T+tWjYytEVL0zsEPM9B9upIGCuSMs2TRUjgp2DOTXG77pSzryQAfyxhHqa1j7zDXTJwLO
	 gPTPLdhL3Pmc39hx27R6OMPKA4QytBgUbYLjLMmGshxmNeKdoDWM8acr1QeKLbE99VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KLysEkg8;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 961FC606A33F
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 11:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 961FC606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KLysEkg8
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f0426a65e0so58999805ad.3
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 03:32:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796038361; x=1796643161; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KwkXBOUCrVsDRlFstw5YtQ8jQhyGOoU7x/a/J4wWLIw=;
        b=KLysEkg8pigQdEBPf1gigEMl4ZqoaYzuVR6BXjjiwXGaXP4NJ27yHDgfwjELLGLGVX
         Yl58T2mwXvHG1XLPXrWtdB9yX7DQWHo8BOdwQ8Qpk/AOAxn8TXNA1dRRA9EXp7FaOvGh
         0SD4SWivRmEw9v7fASy/oiRVRnPjcnDhpAICVVwUFbDE0iNpftfVcotaYZcWX+n2IHKx
         8Qbl7zHYjJb8G3t/RtPUXY8PWXvki7auqtsK8PavEkzhgPyv8JaykQJNntGgRCGOOmRM
         bTGJjO8lk9BAibV7oUOWfGqWd9Ltk44yDHC0rrBO8PaggK0JHcJbvqIETMsNbvvITnvT
         mIpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038361; x=1796643161;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KwkXBOUCrVsDRlFstw5YtQ8jQhyGOoU7x/a/J4wWLIw=;
        b=WpZbgqgMq2hctZcKwQAa5MsCNGF1T+2M/MLeBkOVeJKPqdXkxZFDjYKXPTkpRRzOwK
         pOCouOr4VXgqFlXCMamNqwRRdHqdOFvlEFBe4Jft1Xz9bT+IU9Mtn2rniBPKXzLMjPBX
         grB6UVFFIrHW0vZYBOYYnwENgSZHyR9Z23iWHNiGfuK3YVfoNQ6kDA9/dvPlZXye3lvx
         iGP8GELF29gQfvSAkEeKsywc1sJs/szUDbuoCS4IOU6H8c0APdvj9Z85pcMEC1gB1HKO
         b4H/pNKiU/lO2BCu+Hb9+8OT8yLjZ12qtRYfHmI9CNbwuBixoYcrvBsn4DrHzR5e3FHJ
         GBkQ==
X-Gm-Message-State: APuU4Z83kPa85wbkBeLzM+k6Cy9ppp+tvopzTmBiJws7yrMPjw+xDh5L
	RDfcTz4vsXqfaQLqKSa/i/VLZV+xIThCIY0u9q+dk3IM5IxEPn26zxQe
X-Gm-Gg: AZFdTZdx2Kc6AtaEOhGbnYV9OLevZW4LWO3sQzMAalA3XYNpDyts8ikn3WPMO3TpICw
	7doD4c0C5TN1zno5jVJVeKanVxn1z0QCvHDZNOYjYSRocGpvodFeJs9SuVg9w10sxblAoC1lsS7
	cbzL4CzyYhAPwaYAzqsWv6+srQgtALfPkpyiSC5DNPUXwpFGbdyQ4j4GyDp2jr+2/xKLpZnega3
	N/q8TAlnGGfbMhPDOBjmxyTEbwIqUX7NaA2DuW7vb8PB8RMFW1zYx8fhNy1i6HLh7uiplVWOaUT
	5CGBmxb5F9GQzTgN4ih+rXLoS40Fw0sn+EJGevHDWCfL4CwntFQkHhbZBSTIpLx9BuPDL6ieIaV
	VAvZ0pJ3ak3rH8AGBcVjxsTHdQ31wfAy9FR0R/5ayby0ZeGa3iPNXztBvXFlIclkGK35LfmJle6
	Yu+5WQ4TAVs6U4ybCcL1t9yx6KEmcigYrcX/l5vOw8C9VI63MGVgJIj/NdKSteslHmqwpltQ9g6
	8ifE9t6KfvOyne4rs1taW0tojYmi5q1NVvwl3f+V1kH7Y2dqLkAQVdYKNrHAYtFpbCYbAtWj27l
	vWxUlZRQWZlkHNa760xlx1aQiR0eNsh4CYZ4dnqBVC8DINZ/jTVwkC8fOYeyifA5VOLD7D+1ng=
	=
X-Received: by 2002:a17:903:1a24:b0:2f0:8d8b:655d with SMTP id d9443c01a7336-2f08d8b68aemr244983345ad.58.1796038360734;
        Mon, 30 Nov 2026 03:32:40 -0800 (PST)
Received: from FLYINGPENG-MC2.tencent.com ([43.132.141.20])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c1f2csm165018705ad.22.2026.11.30.03.32.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 03:32:40 -0800 (PST)
From: Peng Hao <flyingpenghao@gmail.com>
X-Google-Original-From: Peng Hao <flyingpeng@tencent.com>
To: jgg@ziepe.ca,
	kevin.tian@intel.com
Cc: iommu@lists.linux.dev
Subject: [PATCH 2/2] iommufd/selftest: Select IOMMU_IOPF
Date: Mon, 30 Nov 2026 19:32:32 +0800
Message-ID: <20261130113232.10091-2-flyingpeng@tencent.com>
X-Mailer: git-send-email 2.47.0
In-Reply-To: <20261130113232.10091-1-flyingpeng@tencent.com>
References: <20261130113232.10091-1-flyingpeng@tencent.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The mock device supports I/O page faults, and the selftests attach it
to hw_pagetables allocated with IOMMU_HWPT_FAULT_ID_VALID. That needs a
mock iopf queue, which iommufd_test_init() gets from iopf_queue_alloc().

IOMMU_IOPF is a hidden symbol that only real IOMMU drivers select, so
IOMMUFD_TEST can be enabled without it, e.g. on arm64 without
ARM_SMMU_V3_SVA. Then iopf_queue_alloc() is the stub that returns NULL,
mock_dev_enable_iopf() fails with -ENODEV, and every test that attaches
the mock device to a fault-capable hwpt fails:

  iommufd.c:697:alloc_hwpt_nested:Expected 0 (0) == _test_cmd_mock_domain_replace(self->fd, self->stdev_id, iopf_hwpt_id, NULL) (-1)
  iommufd.c:2946:viommu_alloc_nested_iopf:Expected 0 (0) == _test_cmd_mock_domain_replace(self->fd, self->stdev_id, iopf_hwpt_id, NULL) (-1)
  iommufd.c:3589:pasid_attach:Expected 0 (0) == _test_cmd_pasid_attach(self->fd, self->stdev_id, pasid, iopf_hwpt_id) (-1)

Select IOMMU_IOPF, like DMA_SHARED_BUFFER is selected for the dmabuf
tests.

Fixes: ddee19971081 ("iommufd/selftest: Add IOPF support for mock device")
Signed-off-by: Peng Hao <flyingpeng@tencent.com>
---
 drivers/iommu/iommufd/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/iommu/iommufd/Kconfig b/drivers/iommu/iommufd/Kconfig
index 6c3bea83631b..29273d696dbb 100644
--- a/drivers/iommu/iommufd/Kconfig
+++ b/drivers/iommu/iommufd/Kconfig
@@ -56,6 +56,7 @@ config IOMMUFD_TEST
 	depends on IOMMU_PT_AMDV1=y || IOMMUFD=IOMMU_PT_AMDV1
 	select DMA_SHARED_BUFFER
 	select IOMMUFD_DRIVER
+	select IOMMU_IOPF
 	default n
 	help
 	  This is dangerous, do not enable unless running
-- 
2.43.7

