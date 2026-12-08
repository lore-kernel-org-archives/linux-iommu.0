Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751177;
	b=ehoAMHYN+xyt8Cs4wa28KbVU0Y6T3VNPWsVGZ/CgxmjHLdqt9QGOl4h1StRZYnUymwY0
	 6LGWH56T2cZDHYGhNVdrNcl6Tyfzu0OOWRLJX6fzfIqQzsDU0CjLj+cCDI5piJ3V7jgnk
	 /9M2/Xg1ueMJFvdXC3VvqHKlj1p4StaPmD9S2TdXwFezV/oUzJFrX9Jxdzv09DeOPH4++
	 /De30VL/oDygKAdcxMUB8iS2jMeBdmjflYlx0VLGy4zEdcgNEN8G0u4eOTCFm8XWoSUI4
	 rfnrGTsBxygHZQkxJdNd2nuGafS+sCpPf0raW+AK4ZKySGVZY/fEWhcbzoHScZfM9Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=RLQP6Vmom1ecBDGcThHmXXmnAr5JmZ77KyLNr7ONNdw=;
	b=HkZiWx7T8zAD27Nmd2aFuU95k1kFGT7ZsIurjGyOj+4dq3kxYFeV5JyHGzkflFJ8L8hI
	 nDrQ3s7iOVU7FzgXxvu/Y8NDQiPMrwg5LxTOSG3GoDVE2dNnJEWe/1oFFhddbgzxAfZtw
	 +1N/snr6e878XHRUn2YlmWQfXYnkpgH4I5olyKl0uTIPdQRXT8IToJW2E96FsLfBSIb1W
	 DUfRUaUMFeLciO7ZsmNLFhPCTLqwrEwm7f5NeIDiqZQnNISEnt7I5EvEzd+ei+B16M0Em
	 wAZINlnPhjBLRTjUS6oF3+YdoA2ayo1YhKVe81mhwBP79JD2SY7gqtaNt7qupXBmQHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZRnVq+of;
	arc=none smtp.remote-ip=209.85.208.70
Received: from mail-ed1-f70.google.com (mail-ed1-f70.google.com [209.85.208.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98B2E606A68A
	for <iommu@lists.linux.dev>; Tue,  8 Dec 2026 17:32:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98B2E606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZRnVq+of
Received: by mail-ed1-f70.google.com with SMTP id 4fb4d7f45d1cf-6b5654ad27fso7641a12.1
        for <iommu@lists.linux.dev>; Tue, 08 Dec 2026 09:32:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796751176; x=1797355976; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RLQP6Vmom1ecBDGcThHmXXmnAr5JmZ77KyLNr7ONNdw=;
        b=ZRnVq+ofZdZGoQ9D8jvsjXitet65/sWIHe0ELD+HGehHynYvYkNIzlwYdRbToZxMGl
         Xtiu7POjdARUvDEEfL8dczZpZT36ri7BpTnmQT8tNQk5sRZLC/uj2XND5IuP3rtx6kxE
         B0Rnz0CEf/F62UiHHgX4UeOkIirNnPeVk2fVtgZ/FGN88e8oRGon1KcGRw7mOFFGM8Og
         eEzGbH47jJy6p7xEpJvInaHiNt8oYPfaiNGPJNXV8CiEr8rT/2HJBzBbHcy7eNzgirxs
         G5vWtn21gl/42fiSPalhl7nGkNICg8uamYQNyj5oyFEM7L8lI1jdqrpDmMjJoT7bktzy
         vy8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751176; x=1797355976;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RLQP6Vmom1ecBDGcThHmXXmnAr5JmZ77KyLNr7ONNdw=;
        b=XHYtcv9FXYq/PdqSzdzjDqAPmuFRbyeUMjFhfpS2nDcEYB0VUuAx145qAtRzFG4274
         IZJ/xM7rxQYElcXmVTVbljpbEk50nQAOVPSZ7VgoBvic7OSKjGKtdk3coDiuv00Vw+9A
         VinHwHO1NB5VGyUTgw4zYvEkFWjp9UvRuOzxI4wNehKhCAj6kK3L0kPiReDYpr/ngMaM
         NUH1xojZVAn23e+kdMEeo3DacKG1hlpkPrL0MC248fqYL9USotiy9LOefbBf8AldAqQv
         LdVyyCnG+7nVj0XAz7RHaN6QaipmKT1e9OgkVNDmGz5Iki6l9p8LPknvT/sS+MAFW7ep
         f/YQ==
X-Gm-Message-State: AB4q+uER2DjxppFMg8O9Vef80C6c59IFOtmQYqzONw3zGJnDk9Ov4q0x
	jlxp0hT+TDa5urbnNgrnuasxbQOe0aOn/RhF0tHXZUfjRZpvSPE/QfTPht+zx8HFTiemxzgnMjo
	9GJyqd8Rf/2Tab4INUHmx/feLwMoqrD3MUJeet9jZeBsc0fNglHAFepYhWou5JdkjbUx1dJYD3U
	JhnDJF80wPnI3ScAKvy4Tonf+BwLyOFjXf5cENQDOx075fXg==
X-Received: from edl13-n1.prod.google.com ([2002:a05:6402:424d:10b0:6bc:9776:1b52])
 (user=smostafa job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:1d55:b0:6bb:7b37:2e66 with SMTP id 4fb4d7f45d1cf-6bcc1c0cf35mr8210409a12.28.1796751175426;
 Tue, 08 Dec 2026 09:32:55 -0800 (PST)
Date: Tue,  8 Dec 2026 17:32:46 +0000
In-Reply-To: <20261208173247.2014377-1-smostafa@google.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261208173247.2014377-1-smostafa@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208173247.2014377-4-smostafa@google.com>
Subject: [PATCH v3 3/3] iommu: debug-pagealloc: Reject unaligned ranges
From: Mostafa Saleh <smostafa@google.com>
To: iommu@lists.linux.dev, linux-kernel@vger.kernel.org
Cc: joro@8bytes.org, will@kernel.org, robin.murphy@arm.com, 
	Mostafa Saleh <smostafa@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

__iommu_unmap() calls the unmap hooks with the iova and size before
an alignment check which can lead to overflow.

Warn and skip unaligned ranges. __iommu_debug_map() only sees
mapped ranges, which should aligned, so the check there is for
consistency and hardening.

Suggested-by: J=C3=B6rg R=C3=B6del <joro@8bytes.org>
Signed-off-by: Mostafa Saleh <smostafa@google.com>
---
 drivers/iommu/iommu-debug-pagealloc.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/iommu/iommu-debug-pagealloc.c b/drivers/iommu/iommu-de=
bug-pagealloc.c
index 348fc4c57ed2..4b49f89811ee 100644
--- a/drivers/iommu/iommu-debug-pagealloc.c
+++ b/drivers/iommu/iommu-debug-pagealloc.c
@@ -105,6 +105,9 @@ void __iommu_debug_map(struct iommu_domain *domain, phy=
s_addr_t phys, size_t siz
 	if (!size || WARN_ON(check_add_overflow(phys, size - 1, &end)))
 		return;
=20
+	if (WARN_ON(!IS_ALIGNED(phys | size, page_size)))
+		return;
+
 	for (off =3D 0 ; off < size ; off +=3D page_size) {
 		/* Unmap cannot tell PA 0 from an unmapped IOVA */
 		if (!(phys + off))
@@ -124,6 +127,9 @@ static void __iommu_debug_update_iova(struct iommu_doma=
in *domain,
 	if (!size || WARN_ON(check_add_overflow(iova, size - 1, &end)))
 		return;
=20
+	if (WARN_ON(!IS_ALIGNED(iova | size, page_size)))
+		return;
+
 	for (off =3D 0 ; off < size ; off +=3D page_size) {
 		phys_addr_t phys =3D iommu_iova_to_phys(domain, iova + off);
=20
--=20
2.56.1.987.g2ec0ab4260-goog

