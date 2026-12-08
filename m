Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751174;
	b=ByKukvhqH2e3kTbXuokucOiboFcBTxg+/C6yFxy2PHTsa0SGzG4MFuxnC3rETeH4K8qd
	 qn0gShYsY3lN4I9BYu5L7n0g3h+XL4Qw+UEpHmrQkBILjIB6dBsgg4Gvf+0BQ5TCl1h54
	 4u6Y6GhxdvgTunCgdHIYtDPMxybIvXmoBLzTHfBEjIXhqAF5HGbiP/0wT9HXfAFAp/M7u
	 hkIyxacOBCl6ECXBLms6aEmh8GDJV1PgIqxoAshQyym40MOQhPDIBsfggPkOTvdGIIue1
	 DFVmSJbzRXeLJUYW2aQ17WyyfRV5+qJPcvNsiauIITEAACah0oBBQJ5YVmt0tKAvleQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wWX1C0Np4IJyM+YLHz5WJfHtxtIkM3F8xH0yKgsTCMI=;
	b=0xjcGNIxskOoNoBqktlNvXyDqnH2wFgxVWvBM2NWgEIVldRwWeRMBOewfesX+pnzrvLJ
	 p1s/PdQtwXyx3kItkcUMZzHzzeGJd7S+fn8sioxpHAiZlk+0zPNBPwTT10Nw/fRaAL+TI
	 8Z9BORU1p2oDBqEQU2OaVAGS+ZjFw+p8RvNO+5sNVqZMm71inOYTWTDtwOkyVMfDoIgbG
	 ZeJI03PUycOkhFrch8sFj48NBJu6TIR9QREMv4iWblfJqNxSkvZJkAYELIiUdezDnqp0N
	 HWoB8xN7h8XfCpGypJqEEG8jHUBvD1ff/2keoDslQDRU4B0/o6MqhJlxzkEkxPkLNsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pSxihHhd;
	arc=none smtp.remote-ip=209.85.208.70
Received: from mail-ed1-f70.google.com (mail-ed1-f70.google.com [209.85.208.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D662E606A334
	for <iommu@lists.linux.dev>; Tue,  8 Dec 2026 17:32:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D662E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pSxihHhd
Received: by mail-ed1-f70.google.com with SMTP id 4fb4d7f45d1cf-6b9095eeb5bso1199694a12.0
        for <iommu@lists.linux.dev>; Tue, 08 Dec 2026 09:32:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796751172; x=1797355972; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wWX1C0Np4IJyM+YLHz5WJfHtxtIkM3F8xH0yKgsTCMI=;
        b=pSxihHhdJERWpDIQXCFn41OEOyXwmHTheXDu32anBUOSLrHTdcpDPYlol0zaVrPMuE
         vXqo+nTAIqqk9sBN6g6ZP2vRLlMhl3srbJGSriIKQiNlc3lHUVFjMGCxvdK/RhVawEnp
         xbUyWgUHie+y/0mnRDYGC1pG7PKpvviKMBK9b1w8Rkq2m3A+AWsyYZxXGyvtk863bHxu
         hWrfjWiOkIohL7o/dsnhv8blYlgbF1VA2fH5EaEG5cQfslMq5EB8uP/JO6SQHcIAunlG
         uW65w05G/CjLysuQz7PPgC/rrmbIpNimXTelHoh1HN6M1vUl3mGg93zibAyr0VldDwfj
         N2qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751172; x=1797355972;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wWX1C0Np4IJyM+YLHz5WJfHtxtIkM3F8xH0yKgsTCMI=;
        b=oI2fjqve92oIDieLLftZdRp1f1JTDqGCKNbUDxrE8F0LZnA9DfyszODXmSYc5DAXPa
         4iYURzE3lnSYtcR7UWeqpoDOBgwIJ16cmk/eRSinRgdVzqdKmZqMN0GqGlp/YZlbahkD
         AsJRpFqFq5Z5schWMihNoKJ+sX3PrTgHPF4NIKhMICDHmXu1WDMbf6e1p9Lb5IjmfIJ5
         gjfnra0k2it1HXs6iXirhSFFIEDfa9m+kSg3JlUj+DIUk+8mQdF7g977FccV5qkc4jSq
         g2IDpWc4O+WPLiFfIuZlGKrNFZKfs2ccOl6PtdbNU7FbdrTqpTVu/3vcJvm7HYFLCgtN
         Xz9A==
X-Gm-Message-State: AB4q+uGsuvkZTt+KgKPvvKD5YMj7wttaza4YFC5se3RWEUUow0PYREcX
	RCI7SodEVKn2WouM1pN8QHLVy+KyrFg0SEJEyYjqmxWFQJpxn25B+suAE6iSLnlfg8wBuVZAyQ7
	OtvNaUnQI8mBPuwV9hGYT8wP/+G/ObZwyRHI9Kbvjtm9uSVpqnUid6phONy41hVzMr0aL2Wvkvb
	DngRhoW7IxkImlllpbkn2e9N9G0IFeeQmDT7hGn0/Ffq3mHg==
X-Received: from edl9-n2.prod.google.com ([2002:a05:6402:4249:20b0:6bc:5f82:9cf4])
 (user=smostafa job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:404f:20b0:6bb:1f5f:fe2b with SMTP id 4fb4d7f45d1cf-6bd699d92c6mr1988873a12.2.1796751172132;
 Tue, 08 Dec 2026 09:32:52 -0800 (PST)
Date: Tue,  8 Dec 2026 17:32:43 +0000
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208173247.2014377-1-smostafa@google.com>
Subject: [PATCH v3 0/3] iommu: debug-pagealloc: Small fixes for corner cases
From: Mostafa Saleh <smostafa@google.com>
To: iommu@lists.linux.dev, linux-kernel@vger.kernel.org
Cc: joro@8bytes.org, will@kernel.org, robin.murphy@arm.com, 
	Mostafa Saleh <smostafa@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Small fixes for iommu-debug-pagealloc, for overflow checks and
a corner case with physical address of 0.

The first one flagged by Sashiko in
https://sashiko.dev/#/patchset/20261111185931.94882-1-griffoul%40gmail.com
The second one was found by AI while reviewing the first change.

The third one is suggested by J=C3=B6rg on v2.

v1: https://lore.kernel.org/all/20261130164628.3170884-1-smostafa@google.co=
m/
v2: https://lore.kernel.org/all/20261202112047.509228-1-smostafa@google.com=
/

Mostafa Saleh (3):
  iommu: debug-pagealloc: Fix overflow checks
  iommu: debug-pagealloc: Fix mappings starting at phys 0
  iommu: debug-pagealloc: Reject unaligned ranges

 drivers/iommu/iommu-debug-pagealloc.c | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

--=20
2.56.1.987.g2ec0ab4260-goog

