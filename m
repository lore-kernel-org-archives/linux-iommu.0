Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057248;
	b=FJg2CPa5BAkVFkOLh+u10+rn+MqJWQVKqHcmNLrtIbHbqzNf6A3JIlRk/b3prObEqbtb
	 qhqgtSgrQ5uS99ELZ3WmbVutV1GNKXCiPiIJidNPXNPPWdPCmboPfIyjYZvRnZZkZpIld
	 DESQJ8sd4fgBInqqvP1nScAdiStvjoouuG+vsAw4KXgYY4kmeDnVwh9NgnVSUAOSLp1hm
	 iYqth2w9jhL6YBrnCPcRn4Wzh8YcjObl9IE0TQXdTBIF/ujcq3uFTr57/lFL8oVrrPrtq
	 s5l8REqBjRzzc+tFd19r2DXAA8ul2D6NldykkyNU+YDvWNbbZmhmxZOP+SPlK0033PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=UNS1fVoP5EU0UfOsDBhJJF5yBNG4cfuTy6qCOdwzv3g=;
	b=14R6g4kIlLlv12/5Q9JnSMn4DDO7cR14dR5LM/GgUAq42Kz/SF/ZdirzLd02UDmKfFZ3
	 WSlpep/dgSv/AwoGkigF1lq7SMk7U5U3LzdJ1h5jjHlTA4fNzYX1BWAdaPeGG1T24jiDF
	 JPHuPzQSFEaCB+4jJCAzTNyU3MtGuxrLtXalwBqLW4JFwa+7ha3Q/vPYMoL2r89/a+9B7
	 YjNUoenGQIt191cIRlibHWgqgFw3QQwvnMUsa+24tbV0ypIFOyeviMaJ/iU3Sgid3gsxl
	 yW+qrv2YAqGXmbIxyt8zCjDyg/Wz2J/UW53AZHKHyJqd3LL2hWn7yk41Yn+qXBAaYoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Cab5YYBA;
	arc=none smtp.remote-ip=209.85.128.69
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADAEA606A325
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 16:47:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADAEA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Cab5YYBA
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a1fdde384cso77844575e9.3
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 08:47:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796057246; x=1796662046; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UNS1fVoP5EU0UfOsDBhJJF5yBNG4cfuTy6qCOdwzv3g=;
        b=Cab5YYBAV4kYvee9V9nNmCaHrY9VPMCgA0CNr4z7TyCroKhTjHZS0To/2Jd/JXEZsF
         bouWih/rQtd1/mWkNhQQKy4EDIwFWz0AVALTr7u4BwvlGwrhIXZ2gV6oXTImEV+QoPqA
         QuSY71yTP4p6CyjMpPFZsfds4C64HZQIc0s2PUc1P6oZCTTZW558BH75Lp3PQ0qQf3ol
         QLtb9bfcZNDOdagnXU7ZZQ6edS+mf/bFxFuewGyL0lvFtC4lAxE3NMxkSQAyfDpbyuUL
         uR3KFY+MI169gA3F9PtsNjovmM0XiMEzbP3H1ZhDV+Cr48Vu0wY2LfgnLtAqIQ3pee+v
         c7MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057246; x=1796662046;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UNS1fVoP5EU0UfOsDBhJJF5yBNG4cfuTy6qCOdwzv3g=;
        b=Z/eYj+qQieUcVpPdMfMDjDTHt/c3+br3ua4k1mtwhQXXAGgmkYj/wjmwutaQbT1oN7
         d+4oQp5Bcxt4xdPUMy9fNfaqG6CejGkHMqto7BGR+3lpTo6bMpnPPon0/Go+XwVV42dR
         GehvlYLIKj84+ohmO+YGe67auzgiNG1XgbRroEs2TvMtu9QYyanp8p3DNmX1s//IOiCu
         iGl06PJOuRetGtT2gyviooq4KLHS34p4k/A2AmKmuEOa7e9ogdEVGLxZMRz7Rv+lbb8q
         wS7FzFacdCzX9xilUcYo1pCid531kOOXOA03b9uc/Sl1ASH4ZD6HhTyJ3PNi2OeeM82k
         4VRA==
X-Gm-Message-State: APuU4Z8VESt9/quMvZlqG2rOahzizN3+llNQMengh0TYSPjumSVuHZq1
	J93UWgkq8xjupqeA1/R3nT8gkVn4DWXfy4fSa0K+lksSXya9//Xv9GVgIaIjsu4c9qxGhwF+asU
	pB6dSu+ssAujtgj6gqtTEqtdTsouWSMg9oUZKmx0MS/TdYu3R7eB4eWpYDXjTeZTIqcPx/+2V+b
	yvuKaXxkAoijr2mfCGYg8Dteh1g2lx45FkWV5RvafdrjxFMQ==
X-Received: from wrnx9.prod.google.com ([2002:adf:ec09:0:b0:4a1:10fa:87ba])
 (user=smostafa job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:3ba5:b0:4b0:a307:46f8 with SMTP id 5b1f17b1804b1-4bb8880f29bmr751333915e9.10.1796057245490;
 Mon, 30 Nov 2026 08:47:25 -0800 (PST)
Date: Mon, 30 Nov 2026 16:46:26 +0000
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130164628.3170884-1-smostafa@google.com>
Subject: [PATCH 0/2] iommu: debug-pagealloc: Small fixes for corner cases
From: Mostafa Saleh <smostafa@google.com>
To: iommu@lists.linux.dev, linux-kernel@vger.kernel.org
Cc: joro@8bytes.org, will@kernel.org, robin.murphy@arm.com, 
	Mostafa Saleh <smostafa@google.com>
Content-Type: text/plain; charset="UTF-8"

Two small fixes for iommu-debug-pagealloc, one for 32 bit kernels with
64 bit addresses and the other for a corner case with physical address
of 0.
The first one flagged by Sashiko in
https://sashiko.dev/#/patchset/20261111185931.94882-1-griffoul%40gmail.com
The second one was found by AI while reviewing the first change.

Mostafa Saleh (2):
  iommu: debug-pagealloc: Check map overflow in a phys_addr_t
  iommu: debug-pagealloc: Fix mappings starting at phys 0

 drivers/iommu/iommu-debug-pagealloc.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

-- 
2.56.1.839.g22a8290db9-goog

